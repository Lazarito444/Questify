import 'package:drift/drift.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/domain/enums/task_type.dart';

/// A [TypeConverter] that maps [TaskType] to/from [int] for Drift storage.
///
/// Values are stored as their ordinal index (0-based) in the database.
class TaskTypeConverter extends TypeConverter<TaskType, int> {
  const TaskTypeConverter();

  @override
  TaskType fromSql(int fromDb) => TaskType.values[fromDb];

  @override
  int toSql(TaskType value) => value.index;
}

/// A [TypeConverter] that maps [EntryType] to/from [int] for Drift storage.
///
/// Values are stored as their ordinal index (0-based) in the database.
class EntryTypeConverter extends TypeConverter<EntryType, int> {
  const EntryTypeConverter();

  @override
  EntryType fromSql(int fromDb) => EntryType.values[fromDb];

  @override
  int toSql(EntryType value) => value.index;
}
