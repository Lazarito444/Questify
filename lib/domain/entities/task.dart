import 'package:questify/domain/entities/task_schedule.dart';
import 'package:questify/domain/enums/task_type.dart';

/// A task that can be completed for a coin reward.
class Task {
  /// Unique identifier.
  final String id;

  /// Display title.
  final String title;

  /// Whether this is a one-time task or a daily habit.
  final TaskType type;

  /// Base coin reward before any streak multiplier is applied.
  final int baseReward;

  /// Current streak of consecutive habit completions.
  final int consecutiveCompletions;

  /// Highest streak count ever reached for this habit.
  final int maxStreakReached;

  /// Logical date (`YYYY-MM-DD`) of the most recent completion, empty if never.
  final String lastCompletedLogicalDate;

  /// Whether this task has been completed (one-time tasks only).
  final bool isCompleted;

  /// Icon library id shown on the tile ('run', 'water', a QfIconLibrary id...).
  final String iconId;

  /// ARGB icon colour; presentation turns it into a Color. 0 = unset.
  final int colorValue;

  /// ARGB icon-tile tint; presentation turns it into a Color. 0 = unset.
  final int tintValue;

  /// Due logical date (`YYYY-MM-DD`) for one-time tasks; empty = no due date.
  final String dueLogicalDate;

  /// When this habit occurs; ignored for one-time tasks.
  final TaskSchedule schedule;

  /// Creates a task; [isCompleted] only has meaning for one-time tasks.
  const Task({
    required this.id,
    required this.title,
    required this.type,
    required this.baseReward,
    required this.consecutiveCompletions,
    required this.maxStreakReached,
    required this.lastCompletedLogicalDate,
    this.isCompleted = false,
    this.iconId = '',
    this.colorValue = 0,
    this.tintValue = 0,
    this.dueLogicalDate = '',
    this.schedule = const TaskSchedule(),
  });

  /// Serializes the task for backups.
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'type': type.name,
    'baseReward': baseReward,
    'consecutiveCompletions': consecutiveCompletions,
    'maxStreakReached': maxStreakReached,
    'lastCompletedLogicalDate': lastCompletedLogicalDate,
    'isCompleted': isCompleted,
    'iconId': iconId,
    'colorValue': colorValue,
    'tintValue': tintValue,
    'dueLogicalDate': dueLogicalDate,
    'schedule': schedule.toJson(),
  };

  /// Restores a task written by [toJson].
  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['id'] as String,
    title: json['title'] as String? ?? '',
    type: TaskType.values.firstWhere((t) => t.name == json['type'], orElse: () => TaskType.oneTime),
    baseReward: (json['baseReward'] as num?)?.toInt() ?? 0,
    consecutiveCompletions: (json['consecutiveCompletions'] as num?)?.toInt() ?? 0,
    maxStreakReached: (json['maxStreakReached'] as num?)?.toInt() ?? 0,
    lastCompletedLogicalDate: json['lastCompletedLogicalDate'] as String? ?? '',
    isCompleted: json['isCompleted'] as bool? ?? false,
    iconId: json['iconId'] as String? ?? '',
    colorValue: (json['colorValue'] as num?)?.toInt() ?? 0,
    tintValue: (json['tintValue'] as num?)?.toInt() ?? 0,
    dueLogicalDate: json['dueLogicalDate'] as String? ?? '',
    schedule: json['schedule'] is Map<String, dynamic> ? TaskSchedule.fromJson(json['schedule'] as Map<String, dynamic>) : const TaskSchedule(),
  );
}
