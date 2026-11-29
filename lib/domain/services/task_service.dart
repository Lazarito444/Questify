import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/completion.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/domain/ports/id_generator.dart';
import 'package:questify/domain/repositories/task_repository.dart';
import 'package:questify/domain/services/freeze_service.dart';

/// Pure domain service for task operations.
///
/// Wraps [TaskRepository] with business logic for task lifecycle:
/// reward validation, completion, streak tracking, and coin payouts.
class TaskService {
  final TaskRepository _taskRepo;
  final FreezeService _freezeService;
  final IdGenerator _ids;

  /// Wires the repositories and identifier port used by task operations.
  TaskService(this._taskRepo, this._freezeService, this._ids);

  /// Returns a page of all tasks.
  Future<List<Task>> getAll({int? limit, int? offset}) => _taskRepo.getAll(limit: limit, offset: offset);

  /// Returns the task with [id], or null if not found.
  Future<Task?> getById(String id) => _taskRepo.getById(id);

  /// Returns a page of tasks matching the given [type].
  Future<List<Task>> getByType(TaskType type, {int? limit, int? offset}) => _taskRepo.getByType(type, limit: limit, offset: offset);

  /// Reports whether [task] is already done on [logicalDate] (`YYYY-MM-DD`).
  ///
  /// Habits are keyed by their last completion date; one-time tasks stay done
  /// permanently once completed.
  bool isCompletedOn(Task task, String logicalDate) {
    return task.type == TaskType.habit ? task.lastCompletedLogicalDate == logicalDate : task.isCompleted;
  }

  /// Persists [task] after enforcing the `1..100` base-reward rule.
  Future<Result<Task>> save(Task task) async {
    if (task.baseReward < 1 || task.baseReward > 100) {
      return Result.failure(
        const AppError(
          code: ErrorCodes.invalidBaseReward,
          params: {'min': 1, 'max': 100},
        ),
      );
    }
    await _taskRepo.save(task);
    return Result.success(task);
  }

  /// Deletes the task with [id].
  Future<void> delete(String id) => _taskRepo.delete(id);

  /// Completes [task] on [todayDate] (`YYYY-MM-DD`).
  ///
  /// Provide [settings] to enable freeze-charge logic on missed habit days.
  /// Returns [Result.failure] if a habit was already completed today or a
  /// one-time task was already completed.
  Future<Result<Task>> completeTask(
    Task task,
    String todayDate, {
    UserSettings? settings,
  }) async {
    if (task.type == TaskType.habit) {
      return _completeHabit(task, todayDate, settings: settings);
    }
    return _completeOneTime(task, todayDate);
  }

  Future<Result<Task>> _completeHabit(
    Task task,
    String todayDate, {
    UserSettings? settings,
  }) async {
    final previousDate = task.lastCompletedLogicalDate;
    if (previousDate == todayDate) {
      return Result.failure(const AppError(code: ErrorCodes.habitAlreadyCompletedToday));
    }

    final yesterday = _daysAgo(todayDate, 1);
    final int newStreak;
    UserSettings? updatedSettings;

    if (previousDate == yesterday) {
      newStreak = task.consecutiveCompletions + 1;
    } else if (previousDate.isNotEmpty && settings != null) {
      final freeze = await _freezeService.consumeCharge();
      if (freeze.isSuccess) {
        newStreak = task.consecutiveCompletions;
        updatedSettings = freeze.value;
      } else {
        newStreak = 1;
      }
    } else {
      newStreak = 1;
    }

    final newMaxStreak = newStreak > task.maxStreakReached ? newStreak : task.maxStreakReached;
    final multiplier = _calculateMultiplier(newStreak);
    final finalAmount = _calculatePayout(task.baseReward, multiplier);

    final updatedTask = Task(
      id: task.id,
      title: task.title,
      type: task.type,
      baseReward: task.baseReward,
      consecutiveCompletions: newStreak,
      maxStreakReached: newMaxStreak,
      lastCompletedLogicalDate: todayDate,
    );

    await _commitCompletion(
      updatedTask,
      todayDate,
      task.baseReward,
      finalAmount,
      multiplier,
      updatedSettings: updatedSettings,
    );
    return Result.success(updatedTask);
  }

  Future<Result<Task>> _completeOneTime(Task task, String todayDate) async {
    if (task.isCompleted) {
      return Result.failure(const AppError(code: ErrorCodes.taskAlreadyCompleted));
    }

    final updatedTask = Task(
      id: task.id,
      title: task.title,
      type: task.type,
      baseReward: task.baseReward,
      consecutiveCompletions: task.consecutiveCompletions,
      maxStreakReached: task.maxStreakReached,
      lastCompletedLogicalDate: todayDate,
      isCompleted: true,
    );

    await _commitCompletion(updatedTask, todayDate, task.baseReward, task.baseReward, 1.0);
    return Result.success(updatedTask);
  }

  Future<void> _commitCompletion(
    Task task,
    String todayDate,
    int baseAmount,
    int finalAmount,
    double multiplier, {
    UserSettings? updatedSettings,
  }) async {
    final now = DateTime.now().toUtc();
    final payout = LedgerEntry(
      id: _ids.generate(),
      taskId: task.id,
      entryType: EntryType.taskCompletion,
      baseAmount: baseAmount,
      finalAmount: finalAmount,
      appliedMultiplier: multiplier,
      createdAt: now,
    );
    final completion = Completion(
      id: _ids.generate(),
      taskId: task.id,
      logicalDate: todayDate,
      completedAt: now,
    );

    await _taskRepo.completeTaskWithPayout(
      task,
      payout,
      completion,
      updatedSettings: updatedSettings,
    );
  }

  double _calculateMultiplier(int streak) => (1.0 + (streak * (0.5 / 30))).clamp(1.0, 1.5);

  int _calculatePayout(int baseReward, double multiplier) => (baseReward * multiplier).round();

  /// UTC arithmetic avoids the DST drift of local `DateTime.duration` math.
  String _daysAgo(String date, int days) {
    final parsed = DateTime.tryParse('${date}T00:00:00Z');
    if (parsed == null) return '';
    return parsed.subtract(Duration(days: days)).toIso8601String().substring(0, 10);
  }
}
