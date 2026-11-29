import 'package:drift/drift.dart';
import 'package:questify/data/database/tables/tasks_table.dart';
import 'package:uuid/uuid.dart';

/// One completion per task and logical date, used for calendar history.
class Completions extends Table {
  /// Primary key, a UUID v7 string (auto-generated on insert).
  TextColumn get id => text().clientDefault(() => const Uuid().v7())();

  @override
  Set<Column> get primaryKey => {id};

  /// The task or habit that was completed.
  TextColumn get taskId => text().references(Tasks, #id)();

  /// Logical date in `YYYY-MM-DD` form, so dates never shift with time zones.
  TextColumn get logicalDate => text()();

  /// UTC instant at which the completion was recorded.
  DateTimeColumn get completedAt => dateTime().clientDefault(() => DateTime.now().toUtc())();

  @override
  List<Set<Column>> get uniqueKeys => [
    {taskId, logicalDate},
  ];
}
