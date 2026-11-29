import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/domain/services/task_service.dart';
import 'package:questify/presentation/providers/calendar_controller.dart';
import 'package:questify/presentation/providers/providers.dart';

/// Which slice of the quest list the user is looking at.
enum QuestFilter {
  /// Every quest and habit.
  all,

  /// Daily habits only.
  habits,

  /// One-time quests only.
  oneTime,
}

/// Immutable view state for the quests screen.
class QuestViewState {
  /// Quests in the selected slice.
  final List<Task> tasks;

  /// Currently selected slice.
  final QuestFilter filter;

  /// Ids already logged for the selected logical day.
  final Set<String> completedTaskIds;

  /// Last failed action, if any.
  final AppError? error;

  /// Creates a quest view state.
  const QuestViewState({
    this.tasks = const [],
    this.filter = QuestFilter.all,
    this.completedTaskIds = const <String>{},
    this.error,
  });

  /// Returns a copy with the supplied fields replaced.
  QuestViewState copyWith({
    List<Task>? tasks,
    QuestFilter? filter,
    Set<String>? completedTaskIds,
    AppError? error,
    bool clearError = false,
  }) {
    return QuestViewState(
      tasks: tasks ?? this.tasks,
      filter: filter ?? this.filter,
      completedTaskIds: completedTaskIds ?? this.completedTaskIds,
      error: clearError ? null : error ?? this.error,
    );
  }
}

/// Loads quests and delegates every mutation to [TaskService].
///
/// No reward, streak or cooldown rule lives here; the service owns all of them.
final AsyncNotifierProvider<QuestController, QuestViewState> questControllerProvider = AsyncNotifierProvider<QuestController, QuestViewState>(QuestController.new);

/// Presentation state holder for the quests screen.
class QuestController extends AsyncNotifier<QuestViewState> {
  TaskService get _tasks => ref.read(taskServiceProvider);

  @override
  Future<QuestViewState> build() => _viewState(QuestFilter.all);

  /// Switches the list slice and reloads it.
  Future<void> setFilter(QuestFilter filter) async {
    state = AsyncData(await _viewState(filter));
  }

  /// Logs [task] as completed on today's logical date.
  Future<void> complete(Task task) async {
    final settings = await ref.read(settingsProvider.future);
    final result = await _tasks.completeTask(
      task,
      ref.read(todayProvider),
      settings: settings,
    );
    if (result.isFailure) {
      _fail(result.error!);
      return;
    }
    await _refresh();
  }

  /// Creates or updates a quest from form values.
  Future<void> save({
    required String title,
    required TaskType type,
    required int baseReward,
    Task? existing,
  }) async {
    final task = Task(
      id: existing?.id ?? ref.read(idGeneratorProvider).generate(),
      title: title.trim(),
      type: type,
      baseReward: baseReward,
      consecutiveCompletions: existing?.consecutiveCompletions ?? 0,
      maxStreakReached: existing?.maxStreakReached ?? 0,
      lastCompletedLogicalDate: existing?.lastCompletedLogicalDate ?? '',
      isCompleted: existing?.isCompleted ?? false,
    );
    final result = await _tasks.save(task);
    if (result.isFailure) {
      _fail(result.error!);
      return;
    }
    await _refresh();
  }

  /// Removes a quest.
  Future<void> delete(String id) async {
    await _tasks.delete(id);
    await _refresh();
  }

  /// Dismisses the current error banner.
  void clearError() {
    final value = state.value;
    if (value != null) state = AsyncData(value.copyWith(clearError: true));
  }

  Future<List<Task>> _load(QuestFilter filter) {
    switch (filter) {
      case QuestFilter.all:
        return _tasks.getAll();
      case QuestFilter.habits:
        return _tasks.getByType(TaskType.habit);
      case QuestFilter.oneTime:
        return _tasks.getByType(TaskType.oneTime);
    }
  }

  Future<QuestViewState> _viewState(QuestFilter filter) async {
    final tasks = await _load(filter);
    final today = ref.read(todayProvider);
    return QuestViewState(
      tasks: tasks,
      filter: filter,
      completedTaskIds: {
        for (final task in tasks)
          if (_tasks.isCompletedOn(task, today)) task.id,
      },
    );
  }

  Future<void> _refresh() async {
    final value = state.value;
    final filter = value?.filter ?? QuestFilter.all;
    state = AsyncData(await _viewState(filter));
    ref.invalidate(balanceProvider);
    ref.invalidate(settingsProvider);
    ref.invalidate(lastSevenDaysProvider);
    ref.invalidate(calendarControllerProvider);
  }

  void _fail(AppError error) {
    final value = state.value ?? const QuestViewState();
    state = AsyncData(value.copyWith(error: error));
  }
}
