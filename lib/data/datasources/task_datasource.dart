import 'package:questify/data/datasources/datasource.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/enums/task_type.dart';

/// Data source interface for [Task] persistence.
abstract class TaskDatasource extends Datasource<Task> {
  /// Returns all tasks matching [type].
  Future<List<Task>> getByType(TaskType type);
}
