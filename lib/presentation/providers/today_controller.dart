import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/domain/common/logical_date.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/presentation/providers/icon_mapper.dart';
import 'package:questify/presentation/providers/services_provider.dart';
import 'package:questify/presentation/questify_ui.dart';

/// One habit row on Today: the task plus its resolved icon and tone.
typedef HabitRow = ({Task task, String iconPath, QuestifyTone tone, bool doneToday});

/// One one-time task row on Today, with today's completion state resolved.
typedef OneTimeRow = ({Task task, bool doneToday});

/// View state for the Today screen.
typedef TodayView = ({
  int balance,
  int bestStreak,
  List<HabitRow> habits,
  List<OneTimeRow> oneTimeTasks,
  int doneCount,
  int totalCount,
  int earnedToday,
});

/// Loads everything Today renders and completes tasks through the service.
final todayControllerProvider = AsyncNotifierProvider<TodayController, TodayView>(TodayController.new);

/// Today screen controller: due habits, one-time tasks, balance and progress.
class TodayController extends AsyncNotifier<TodayView> {
  bool _completing = false;

  @override
  Future<TodayView> build() => _load();

  /// Coins completing [task] today would pay, for the confirmation dialog.
  int previewPayout(Task task) => ref.read(taskServiceProvider).previewPayout(task, LogicalDate.today());

  /// Completes [task] for today (with freeze logic) and reloads the screen.
  ///
  /// Repeat calls while a completion is in flight are ignored, so a double
  /// tap cannot write twice.
  Future<Result<Task>> complete(Task task) async {
    if (_completing) return Result.success(task);
    _completing = true;
    try {
      return await _complete(task);
    } finally {
      _completing = false;
    }
  }

  Future<Result<Task>> _complete(Task task) async {
    final today = LogicalDate.today();
    final settings = await ref.read(userSettingsRepositoryProvider).getCurrent();
    final result = await ref.read(taskServiceProvider).completeTask(task, today, settings: settings);
    if (result.isSuccess) {
      state = AsyncData(await _load());
    }
    return result;
  }

  Future<TodayView> _load() async {
    final taskService = ref.read(taskServiceProvider);
    final scheduleService = ref.read(scheduleServiceProvider);
    final ledger = ref.read(ledgerRepositoryProvider);
    final today = LogicalDate.today();

    final habits = await taskService.getByType(TaskType.habit);
    final oneTime = await taskService.getByType(TaskType.oneTime);
    bool doneOn(Task task, String date) => taskService.isCompletedOn(task, date);

    final dueHabits = habits.where((t) => scheduleService.isDueOn(t.schedule, today) || doneOn(t, today)).toList();
    final visibleOneTime = oneTime.where((t) => !t.isCompleted || doneOn(t, today)).toList();

    final entries = await ledger.getHistory();
    final earnedToday = entries.where((e) => e.entryType == EntryType.taskCompletion && LogicalDate.of(e.createdAt.toLocal()) == today).fold<int>(0, (sum, e) => sum + e.finalAmount);

    return (
      balance: await ledger.getBalance(),
      bestStreak: habits.fold<int>(0, (best, t) => t.consecutiveCompletions > best ? t.consecutiveCompletions : best),
      habits: [
        for (final task in dueHabits) (task: task, iconPath: iconPathFor(task.iconId), tone: toneFor(task.colorValue, task.tintValue, QuestifyTone.violet), doneToday: doneOn(task, today)),
      ],
      oneTimeTasks: [for (final task in visibleOneTime) (task: task, doneToday: doneOn(task, today))],
      doneCount: dueHabits.where((t) => doneOn(t, today)).length + visibleOneTime.where((t) => doneOn(t, today)).length,
      totalCount: dueHabits.length + visibleOneTime.length,
      earnedToday: earnedToday,
    );
  }
}
