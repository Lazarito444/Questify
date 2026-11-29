/// A record that a task or habit was completed on a logical date.
///
/// Completions are the source for calendar views and streak audits; a habit
/// has at most one completion per [logicalDate].
class Completion {
  /// Unique identifier.
  final String id;

  /// The task or habit that was completed.
  final String taskId;

  /// Logical date of the completion in `YYYY-MM-DD` form.
  final String logicalDate;

  /// UTC instant at which the completion was recorded.
  final DateTime completedAt;

  /// Creates a completion record.
  const Completion({
    required this.id,
    required this.taskId,
    required this.logicalDate,
    required this.completedAt,
  });
}
