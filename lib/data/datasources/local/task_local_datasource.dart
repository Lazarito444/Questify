import 'package:drift/drift.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/data/datasources/task_datasource.dart';
import 'package:questify/data/mappers/task_mapper.dart';
import 'package:questify/domain/entities/task.dart' as domain;
import 'package:questify/domain/enums/task_type.dart';

/// Drift-backed implementation of [TaskDatasource].
class TaskLocalDatasource extends TaskDatasource {
  final AppDatabase _db;

  /// Creates a new [TaskLocalDatasource] backed by [_db].
  TaskLocalDatasource(this._db);

  @override
  Future<List<domain.Task>> getAll() async {
    final rows = await _db.select(_db.tasks).get();
    return rows.map(TaskMapper.fromDrift).toList();
  }

  @override
  Future<domain.Task?> getById(String id) async {
    final row = await (_db.select(_db.tasks)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row != null ? TaskMapper.fromDrift(row) : null;
  }

  @override
  Future<void> insert(domain.Task entry) async {
    await _db.into(_db.tasks).insert(entry.toDrift());
  }

  @override
  Future<void> update(domain.Task entry) async {
    await _db.into(_db.tasks).insert(entry.toDrift(), mode: InsertMode.insertOrReplace);
  }

  @override
  Future<void> delete(String id) async {
    await (_db.delete(_db.tasks)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<List<domain.Task>> getByType(TaskType type) async {
    final rows = await (_db.select(_db.tasks)..where((t) => t.type.equals(type.index))).get();
    return rows.map(TaskMapper.fromDrift).toList();
  }
}
