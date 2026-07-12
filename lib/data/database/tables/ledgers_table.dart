import 'package:drift/drift.dart';
import 'package:questify/data/database/converters.dart';
import 'package:questify/data/database/tables/rewards_table.dart';
import 'package:questify/data/database/tables/tasks_table.dart';
import 'package:uuid/uuid.dart';

/// An append-only transaction entry in the coin ledger.
///
/// Balance is always computed as `SUM(final_amount)` across all rows.
/// Each entry is linked to either a [taskId] (task completion) or
/// [rewardId] (shop purchase), or neither (freeze / system events).
class Ledgers extends Table {
  /// Primary key, a UUID v7 string (auto-generated on insert).
  TextColumn get id => text().clientDefault(() => const Uuid().v7())();

  @override
  Set<Column> get primaryKey => {id};

  /// Optional reference to the [Tasks] entry that triggered this ledger event.
  TextColumn get taskId => text().nullable().references(Tasks, #id)();

  /// Optional reference to the [Rewards] entry that triggered this ledger event.
  TextColumn get rewardId => text().nullable().references(Rewards, #id)();

  /// Category of the transaction (completion, purchase, or freeze).
  IntColumn get entryType => integer().map(const EntryTypeConverter())();

  /// The raw coin amount before any multiplier is applied.
  IntColumn get baseAmount => integer()();

  /// The net coin change applied to the balance.
  ///
  /// Positive for task completions, negative for shop purchases.
  IntColumn get finalAmount => integer()();

  /// The streak multiplier applied when [entryType] is [EntryType.taskCompletion].
  RealColumn get appliedMultiplier => real()();

  /// Timestamp of when this entry was created, set automatically on insert.
  DateTimeColumn get createdAt => dateTime().clientDefault(() => DateTime.now().toUtc())();
}
