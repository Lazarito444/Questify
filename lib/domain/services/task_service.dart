import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/domain/repositories/task_repository.dart';
import 'package:uuid/uuid.dart';

/// Pure domain service for task operations.
///
/// Wraps [TaskRepository] with business logic for task lifecycle:
/// completion, streak tracking, and coin payout calculations.
class TaskService {
  final TaskRepository _taskRepo;

  /// Wires the repository that commits task updates and payouts together.
  TaskService(this._taskRepo);

  /// Returns all tasks.
  Future<List<Task>> getAll() => _taskRepo.getAll();

  /// Returns the task with [id], or null if not found.
  Future<Task?> getById(String id) => _taskRepo.getById(id);

  /// Returns all tasks matching the given [type].
  Future<List<Task>> getByType(TaskType type) => _taskRepo.getByType(type);

  /// Persists [task] (inserts or updates).
  Future<void> save(Task task) => _taskRepo.save(task);

  /// Deletes the task with [id].
  Future<void> delete(String id) => _taskRepo.delete(id);

  /// Completes [task] on [todayDate] (YYYY-MM-DD).
  ///
  /// Provide [settings] to enable freeze-charge logic on missed habit days.
  /// Returns [Result.failure] if the habit was already completed today.
  Future<Result<Task>> completeTask(
    Task task,
    String todayDate, {
    UserSettings? settings,
  }) async {
    if (task.type == TaskType.habit) {
      return _completeHabit(task, todayDate, settings: settings);
    }
    return _completeOneTime(task);
  }

  Future<Result<Task>> _completeHabit(
    Task task,
    String todayDate, {
    UserSettings? settings,
  }) async {
    final prevDateStr = _toDateString(task.lastCompletedLogicalDate);
    if (prevDateStr == todayDate) {
      return Result.failure(
        const AppError(
          code: ErrorCodes.habitAlreadyCompletedToday,
        ),
      );
    }

    final yesterday = _daysAgo(todayDate, 1);
    final int newStreak;
    UserSettings? updatedSettings;

    if (prevDateStr == yesterday) {
      newStreak = task.consecutiveCompletions + 1;
    } else if (prevDateStr.isNotEmpty && settings != null && settings.freezeCharges > 0) {
      newStreak = task.consecutiveCompletions;
      updatedSettings = UserSettings(
        id: settings.id,
        freezeCharges: settings.freezeCharges - 1,
      );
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
      lastCompletedLogicalDate: DateTime.parse(todayDate),
    );

    final payout = LedgerEntry(
      id: const Uuid().v7(),
      taskId: task.id,
      entryType: EntryType.taskCompletion,
      baseAmount: task.baseReward,
      finalAmount: finalAmount,
      appliedMultiplier: multiplier,
      createdAt: DateTime.now().toUtc(),
    );

    await _taskRepo.completeTaskWithPayout(
      updatedTask,
      payout,
      updatedSettings: updatedSettings,
    );
    return Result.success(updatedTask);
  }

  Future<Result<Task>> _completeOneTime(Task task) async {
    if (task.isCompleted) {
      return Result.failure(
        const AppError(
          code: ErrorCodes.taskAlreadyCompleted,
        ),
      );
    }

    final updatedTask = Task(
      id: task.id,
      title: task.title,
      type: task.type,
      baseReward: task.baseReward,
      consecutiveCompletions: task.consecutiveCompletions,
      maxStreakReached: task.maxStreakReached,
      lastCompletedLogicalDate: task.lastCompletedLogicalDate,
      isCompleted: true,
    );

    final payout = LedgerEntry(
      id: const Uuid().v7(),
      taskId: task.id,
      entryType: EntryType.taskCompletion,
      baseAmount: task.baseReward,
      finalAmount: task.baseReward,
      appliedMultiplier: 1.0,
      createdAt: DateTime.now().toUtc(),
    );

    await _taskRepo.completeTaskWithPayout(updatedTask, payout);
    return Result.success(updatedTask);
  }

  double _calculateMultiplier(int streak) {
    return (1.0 + (streak * (0.5 / 30))).clamp(1.0, 1.5);
  }

  int _calculatePayout(int baseReward, double multiplier) {
    return (baseReward * multiplier).round();
  }

  String _toDateString(DateTime dt) =>
      '${dt.year.toString().padLeft(4, '0')}-'
      '${dt.month.toString().padLeft(2, '0')}-'
      '${dt.day.toString().padLeft(2, '0')}';

  String _daysAgo(String date, int days) {
    final d = DateTime.parse(date).subtract(Duration(days: days));
    return _toDateString(d);
  }
}
