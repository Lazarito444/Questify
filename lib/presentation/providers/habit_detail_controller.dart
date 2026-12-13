import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/logical_date.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/presentation/providers/services_provider.dart';

/// View state for the habit detail screen (PNG 07).
typedef HabitDetailView = ({
  Task task,
  double multiplier,
  int payout,
  int nextPayout,
  bool doneToday,
  int bestStreak,
  List<bool> last28Days,
});

/// Loads one habit, its payout math and its last-28-days activity grid.
final habitDetailControllerProvider = AsyncNotifierProvider.family(HabitDetailController.new);

/// Habit detail controller keyed by task id.
class HabitDetailController extends AsyncNotifier<HabitDetailView> {
  /// Creates the controller for the habit with [taskId].
  HabitDetailController(this._taskId);

  final String _taskId;
  bool _completing = false;

  @override
  Future<HabitDetailView> build() => _load(_taskId);

  /// Completes the habit for today and reloads the detail view.
  ///
  /// Repeat calls while a completion is in flight are ignored.
  Future<Result<Task>> complete() async {
    if (_completing) return Result.success(state.value!.task);
    _completing = true;
    try {
      return await _complete();
    } finally {
      _completing = false;
    }
  }

  Future<Result<Task>> _complete() async {
    final current = state.value?.task;
    if (current == null) return Result.failure(const AppError(code: ErrorCodes.unknown));
    final settings = await ref.read(userSettingsRepositoryProvider).getCurrent();
    final result = await ref.read(taskServiceProvider).completeTask(current, LogicalDate.today(), settings: settings);
    if (result.isSuccess) {
      state = AsyncData(await _load(_taskId));
    }
    return result;
  }

  Future<HabitDetailView> _load(String taskId) async {
    final taskService = ref.read(taskServiceProvider);
    final completionService = ref.read(completionServiceProvider);
    final task = await taskService.getById(taskId);
    if (task == null) throw StateError('Habit not found.');

    final today = LogicalDate.today();
    // Grid is Monday-aligned: four full weeks ending this week's Sunday.
    final gridStart = LogicalDate.addDays(LogicalDate.mondayOf(today), -21);
    final active = await completionService.activeDates(gridStart, today);
    final streak = task.consecutiveCompletions;

    return (
      task: task,
      multiplier: taskService.multiplierForStreak(streak),
      payout: taskService.payoutForStreak(task, streak),
      nextPayout: taskService.previewPayout(task, today),
      doneToday: taskService.isCompletedOn(task, today),
      bestStreak: task.maxStreakReached,
      last28Days: [for (var i = 0; i < 28; i++) active.contains(LogicalDate.addDays(gridStart, i))],
    );
  }
}
