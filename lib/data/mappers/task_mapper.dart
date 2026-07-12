import 'package:questify/data/database/app_database.dart' as db;
import 'package:questify/domain/entities/task.dart' as domain;

/// Extension providing Drift↔domain mapping for [domain.Task].
extension TaskMapper on domain.Task {
  /// Converts this domain entity to a Drift row.
  db.Task toDrift() => db.Task(
    id: id,
    title: title,
    type: type,
    baseReward: baseReward,
    consecutiveCompletions: consecutiveCompletions,
    maxStreakReached: maxStreakReached,
    lastCompletedLogicalDate: lastCompletedLogicalDate,
    isCompleted: isCompleted,
  );

  /// Converts a Drift [task] row to a domain entity.
  static domain.Task fromDrift(db.Task task) => domain.Task(
    id: task.id,
    title: task.title,
    type: task.type,
    baseReward: task.baseReward,
    consecutiveCompletions: task.consecutiveCompletions,
    maxStreakReached: task.maxStreakReached,
    lastCompletedLogicalDate: task.lastCompletedLogicalDate,
    isCompleted: task.isCompleted,
  );
}
