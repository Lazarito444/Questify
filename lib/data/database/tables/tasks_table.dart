import 'package:drift/drift.dart';
import 'package:questify/data/database/converters.dart';
import 'package:uuid/uuid.dart';

/// Represents a task or habit in the questify system.
///
/// [type] determines whether this is a one-time task or a daily habit.
/// Habits track [consecutiveCompletions] and [maxStreakReached] for
/// streak-based reward multipliers.
class Tasks extends Table {
  /// Primary key, a UUID v7 string (auto-generated on insert).
  TextColumn get id => text().clientDefault(() => const Uuid().v7())();

  @override
  Set<Column> get primaryKey => {id};

  /// Human-readable title of the task.
  TextColumn get title => text()();

  /// Whether this is a [TaskType.oneTime] or [TaskType.habit].
  IntColumn get type => integer().map(const TaskTypeConverter())();

  /// Base coin reward (1–100) before any streak multiplier.
  IntColumn get baseReward => integer()();

  /// Current streak of consecutive habit completions.
  IntColumn get consecutiveCompletions => integer()();

  /// Highest streak count ever reached for this habit.
  IntColumn get maxStreakReached => integer()();

  /// The logical date (UTC) of the most recent completion.
  ///
  /// Used to determine if a habit was completed "today" for streak purposes.
  DateTimeColumn get lastCompletedLogicalDate => dateTime()();

  /// Whether this task has been completed (one-time tasks only).
  BoolColumn get isCompleted => boolean().clientDefault(() => false)();
}
