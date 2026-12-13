import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/logical_date.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/entities/task_schedule.dart';
import 'package:questify/domain/enums/repeat_frequency.dart';
import 'package:questify/domain/enums/schedule_end.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/presentation/providers/services_provider.dart';
import 'package:questify/presentation/providers/today_controller.dart';

/// Repeat presets offered on the New quest screen (PNG 09).
enum QuestRepeatPreset {
  /// Every day.
  daily,

  /// Monday to Friday.
  weekdays,

  /// Same weekday every week.
  weekly,

  /// Full editor on the Repeat screen (PNG 10).
  custom,
}

/// Immutable form state for the New/Edit quest screen.
@immutable
class QuestEditorState {
  /// Task being edited, or null when creating.
  final String? editingTaskId;

  /// Habit vs one-time task.
  final TaskType type;

  /// Title field contents.
  final String title;

  /// Base reward stepper value (1..100 enforced by the domain service).
  final int baseReward;

  /// Selected repeat preset (habits only).
  final QuestRepeatPreset preset;

  /// Schedule picked on the Repeat screen (custom preset only).
  final TaskSchedule customSchedule;

  /// Due logical date for one-time tasks; empty = no due date.
  final String dueLogicalDate;

  /// Preserved streak state when editing.
  final int consecutiveCompletions;

  /// Preserved best streak when editing.
  final int maxStreakReached;

  /// Preserved last completion date when editing.
  final String lastCompletedLogicalDate;

  /// Preserved completion flag when editing a one-time task.
  final bool isCompleted;

  /// Preserved icon id ('' = default icon for the type).
  final String iconId;

  /// Preserved ARGB icon colour (0 = default tone for the type).
  final int colorValue;

  /// Preserved ARGB icon-tile tint (0 = default).
  final int tintValue;

  /// Creates the form state; defaults describe a new daily habit.
  const QuestEditorState({
    this.editingTaskId,
    this.type = TaskType.habit,
    this.title = '',
    this.baseReward = 10,
    this.preset = QuestRepeatPreset.daily,
    this.customSchedule = const TaskSchedule(),
    this.dueLogicalDate = '',
    this.consecutiveCompletions = 0,
    this.maxStreakReached = 0,
    this.lastCompletedLogicalDate = '',
    this.isCompleted = false,
    this.iconId = '',
    this.colorValue = 0,
    this.tintValue = 0,
  });

  /// Whether the form may be submitted (a title is required).
  bool get canSubmit => title.trim().isNotEmpty;

  /// Whether this form edits an existing task.
  bool get isEditing => editingTaskId != null;

  /// Returns a copy with the given fields replaced.
  QuestEditorState copyWith({
    TaskType? type,
    String? title,
    int? baseReward,
    QuestRepeatPreset? preset,
    TaskSchedule? customSchedule,
    String? dueLogicalDate,
  }) => QuestEditorState(
    editingTaskId: editingTaskId,
    type: type ?? this.type,
    title: title ?? this.title,
    baseReward: baseReward ?? this.baseReward,
    preset: preset ?? this.preset,
    customSchedule: customSchedule ?? this.customSchedule,
    dueLogicalDate: dueLogicalDate ?? this.dueLogicalDate,
    consecutiveCompletions: consecutiveCompletions,
    maxStreakReached: maxStreakReached,
    lastCompletedLogicalDate: lastCompletedLogicalDate,
    isCompleted: isCompleted,
    iconId: iconId,
    colorValue: colorValue,
    tintValue: tintValue,
  );
}

/// Form controller for the New/Edit quest screen, seeded with the task being
/// edited (null when creating).
final questEditorControllerProvider = NotifierProvider.family.autoDispose(QuestEditorController.new);

/// Owns every New/Edit quest mutation; the screen only reads state and calls these.
class QuestEditorController extends Notifier<QuestEditorState> {
  /// Creates the controller seeded from [initialTask] (null = create mode).
  QuestEditorController(this._initialTask);

  final Task? _initialTask;

  @override
  QuestEditorState build() {
    final task = _initialTask;
    if (task == null) return const QuestEditorState();
    return QuestEditorState(
      editingTaskId: task.id,
      type: task.type,
      title: task.title,
      baseReward: task.baseReward,
      preset: _presetFor(task.schedule),
      customSchedule: task.schedule,
      dueLogicalDate: task.dueLogicalDate,
      consecutiveCompletions: task.consecutiveCompletions,
      maxStreakReached: task.maxStreakReached,
      lastCompletedLogicalDate: task.lastCompletedLogicalDate,
      isCompleted: task.isCompleted,
      iconId: task.iconId,
      colorValue: task.colorValue,
      tintValue: task.tintValue,
    );
  }

  /// The schedule the Repeat editor should start from right now.
  TaskSchedule effectiveSchedule() => _scheduleForPreset(LogicalDate.today());

  /// Selects habit vs one-time task.
  void setType(TaskType type) => state = state.copyWith(type: type);

  /// Updates the title field.
  void setTitle(String title) => state = state.copyWith(title: title);

  /// Raises the base reward by 1 (domain caps at 100 on save).
  void incrementReward() => state = state.copyWith(baseReward: state.baseReward + 1);

  /// Lowers the base reward by 1 (domain floors at 1 on save).
  void decrementReward() => state = state.copyWith(baseReward: state.baseReward - 1);

  /// Sets the base reward from keyboard entry, clamped to the domain range.
  void setBaseReward(int value) => state = state.copyWith(baseReward: value.clamp(1, 100));

  /// Selects a repeat preset.
  void setPreset(QuestRepeatPreset preset) => state = state.copyWith(preset: preset);

  /// Stores the schedule returned by the Repeat screen.
  void setCustomSchedule(TaskSchedule schedule) => state = state.copyWith(preset: QuestRepeatPreset.custom, customSchedule: schedule);

  /// Sets or clears ('') the one-time task due date.
  void setDueDate(String dueLogicalDate) => state = state.copyWith(dueLogicalDate: dueLogicalDate);

  /// Builds the [Task] this form describes, ready for [TaskService.save].
  Task buildTask() {
    final today = LogicalDate.today();
    const pink = (0xFFC42A5C, 0xFFFFE6EE);
    const blue = (0xFF0A6E9E, 0xFFE3F5FE);
    final (iconId, color, tint) = switch (state.type) {
      TaskType.habit => state.iconId.isNotEmpty ? (state.iconId, state.colorValue, state.tintValue) : ('run', pink.$1, pink.$2),
      TaskType.oneTime => state.iconId.isNotEmpty ? (state.iconId, state.colorValue, state.tintValue) : ('check', blue.$1, blue.$2),
    };
    return Task(
      id: state.editingTaskId ?? ref.read(idGeneratorProvider).generate(),
      title: state.title.trim(),
      type: state.type,
      baseReward: state.baseReward,
      consecutiveCompletions: state.consecutiveCompletions,
      maxStreakReached: state.maxStreakReached,
      lastCompletedLogicalDate: state.lastCompletedLogicalDate,
      isCompleted: state.type == TaskType.oneTime ? state.isCompleted : false,
      iconId: iconId,
      colorValue: color,
      tintValue: tint,
      dueLogicalDate: state.type == TaskType.oneTime ? state.dueLogicalDate : '',
      schedule: state.type == TaskType.habit ? _scheduleForPreset(today) : const TaskSchedule(),
    );
  }

  /// Persists the form through the task service and refreshes Today.
  Future<Result<Task>> submit() async {
    if (!state.canSubmit) return Result.failure(const AppError(code: ErrorCodes.invalidTaskTitle));
    final result = await ref.read(taskServiceProvider).save(buildTask());
    if (result.isSuccess) ref.invalidate(todayControllerProvider);
    return result;
  }

  /// Deletes the task being edited and refreshes Today.
  Future<void> delete() async {
    final id = state.editingTaskId;
    if (id == null) return;
    await ref.read(taskServiceProvider).delete(id);
    ref.invalidate(todayControllerProvider);
  }

  TaskSchedule _scheduleForPreset(String today) => switch (state.preset) {
    QuestRepeatPreset.daily => TaskSchedule(frequency: RepeatFrequency.daily, anchorDate: today),
    QuestRepeatPreset.weekdays => TaskSchedule(frequency: RepeatFrequency.weekly, weekdays: const {1, 2, 3, 4, 5}, anchorDate: today),
    QuestRepeatPreset.weekly => TaskSchedule(frequency: RepeatFrequency.weekly, weekdays: {LogicalDate.weekdayOf(today)}, anchorDate: today),
    QuestRepeatPreset.custom => state.customSchedule.anchorDate.isEmpty ? state.customSchedule.copyWith(anchorDate: today) : state.customSchedule,
  };

  QuestRepeatPreset _presetFor(TaskSchedule schedule) {
    final unbounded = schedule.end == ScheduleEnd.never && schedule.endCount == null && schedule.endDate.isEmpty && schedule.interval == 1;
    if (!unbounded) return QuestRepeatPreset.custom;
    if (schedule.frequency == RepeatFrequency.daily) return QuestRepeatPreset.daily;
    if (schedule.frequency == RepeatFrequency.weekly && schedule.weekdays.length == 5 && schedule.weekdays.containsAll(const {1, 2, 3, 4, 5})) {
      return QuestRepeatPreset.weekdays;
    }
    if (schedule.frequency == RepeatFrequency.weekly && schedule.weekdays.length == 1) return QuestRepeatPreset.weekly;
    return QuestRepeatPreset.custom;
  }
}
