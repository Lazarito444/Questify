import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/domain/repositories/repository.dart';

/// Repository interface for [Task] persistence.
abstract class TaskRepository implements Repository<Task> {
  /// Returns all tasks matching the given [type].
  Future<List<Task>> getByType(TaskType type);
}
