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
  });
}
