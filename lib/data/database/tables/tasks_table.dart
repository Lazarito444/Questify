import 'package:drift/drift.dart';
import 'package:questify/data/database/converters.dart';
import 'package:uuid/uuid.dart';

/// Represents a task or habit in the questify system.
///
/// [type] determines whether this is a one-time task or a daily habit.
/// Habits track [consecutiveCompletions] and [maxStreakReached] for
/// streak-based reward multipliers, plus the repeat schedule the Repeat
/// editor writes (frequency/interval/weekdays/end/anchor).
class Tasks extends Table {
  /// Primary key, a UUID v7 string (auto-generated on insert).
  TextColumn get id => text().clientDefault(() => const Uuid().v7())();

  @override
  Set<Column> get primaryKey => {id};

  /// Human-readable title of the task.
  TextColumn get title => text()();

  /// Whether this is a [TaskType.oneTime] or [TaskType.habit].
  IntColumn get type => integer().map(const TaskTypeConverter())();

  /// Base coin reward (1-100) before any streak multiplier.
  IntColumn get baseReward => integer()();

  /// Current streak of consecutive habit completions.
  IntColumn get consecutiveCompletions => integer()();

  /// Highest streak count ever reached for this habit.
  IntColumn get maxStreakReached => integer()();

  /// Logical date (`YYYY-MM-DD`, empty if never) of the most recent completion.
  ///
  /// Stored as text so streak math never depends on device time zones.
  TextColumn get lastCompletedLogicalDate => text().withDefault(const Constant(''))();

  /// Whether this task has been completed (one-time tasks only).
  BoolColumn get isCompleted => boolean().clientDefault(() => false)();

  /// Icon library id for the tile ('' = presentation default).
  TextColumn get iconId => text().withDefault(const Constant(''))();

  /// ARGB icon colour (0 = unset, presentation picks a default tone).
  IntColumn get colorValue => integer().withDefault(const Constant(0))();

  /// ARGB icon-tile tint (0 = unset).
  IntColumn get tintValue => integer().withDefault(const Constant(0))();

  /// Due logical date for one-time tasks ('' = no due date).
  TextColumn get dueLogicalDate => text().withDefault(const Constant(''))();

  /// How often a habit repeats, as a [RepeatFrequency] ordinal.
  IntColumn get scheduleFrequency => integer().withDefault(const Constant(0))();

  /// Every Nth day/week/month/year of the schedule.
  IntColumn get scheduleInterval => integer().withDefault(const Constant(1))();

  /// Selected weekdays as CSV ('1,3,5'; Monday = 1), weekly schedules only.
  TextColumn get scheduleWeekdays => text().withDefault(const Constant(''))();

  /// When the habit stops occurring, as a [ScheduleEnd] ordinal.
  IntColumn get scheduleEnd => integer().withDefault(const Constant(0))();

  /// Last due logical date when the schedule ends on a date ('' = none).
  TextColumn get scheduleEndDate => text().withDefault(const Constant(''))();

  /// Occurrence budget when the schedule ends after N times (null = none).
  IntColumn get scheduleEndCount => integer().nullable()();

  /// Logical date interval counting starts from ('' = unbounded).
  TextColumn get scheduleAnchorDate => text().withDefault(const Constant(''))();
}
