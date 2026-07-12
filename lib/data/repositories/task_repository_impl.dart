import 'package:questify/data/datasources/task_datasource.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/domain/repositories/task_repository.dart';

/// Implementation of [TaskRepository] backed by a [TaskDatasource].
class TaskRepositoryImpl implements TaskRepository {
  final TaskDatasource _datasource;

  /// Creates a new [TaskRepositoryImpl] backed by [_datasource].
  TaskRepositoryImpl(this._datasource);

  @override
  Future<List<Task>> getAll() => _datasource.getAll();

  @override
  Future<Task?> getById(String id) => _datasource.getById(id);

  @override
  Future<void> save(Task entity) async {
    await _datasource.update(entity);
  }

  @override
  Future<void> delete(String id) async {
    await _datasource.delete(id);
  }

  @override
  Future<List<Task>> getByType(TaskType type) => _datasource.getByType(type);
}
