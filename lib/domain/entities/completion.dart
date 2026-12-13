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

  /// Serializes the completion for backups.
  Map<String, dynamic> toJson() => {
    'id': id,
    'taskId': taskId,
    'logicalDate': logicalDate,
    'completedAt': completedAt.toUtc().toIso8601String(),
  };

  /// Restores a completion written by [toJson].
  factory Completion.fromJson(Map<String, dynamic> json) => Completion(
    id: json['id'] as String,
    taskId: json['taskId'] as String? ?? '',
    logicalDate: json['logicalDate'] as String? ?? '',
    completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ?? DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
  );
}
