import 'package:questify/data/database/app_database.dart' as db;
import 'package:questify/domain/entities/completion.dart' as domain;

/// Extension providing Drift↔domain mapping for [domain.Completion].
extension CompletionMapper on domain.Completion {
  /// Converts this domain entity to a Drift row.
  db.Completion toDrift() => db.Completion(
    id: id,
    taskId: taskId,
    logicalDate: logicalDate,
    completedAt: completedAt,
  );

  /// Converts a Drift [completion] row to a domain entity.
  static domain.Completion fromDrift(db.Completion completion) => domain.Completion(
    id: completion.id,
    taskId: completion.taskId,
    logicalDate: completion.logicalDate,
    completedAt: completion.completedAt,
  );
}
