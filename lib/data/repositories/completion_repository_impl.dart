import 'package:drift/drift.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/data/mappers/completion_mapper.dart';
import 'package:questify/domain/entities/completion.dart' as domain;
import 'package:questify/domain/repositories/completion_repository.dart';

/// Implementation of [CompletionRepository] backed by [AppDatabase].
class CompletionRepositoryImpl implements CompletionRepository {
  final AppDatabase _db;

  /// Binds completion history to the app's database.
  CompletionRepositoryImpl(this._db);

  @override
  Future<List<domain.Completion>> getAll({int? limit, int? offset}) async {
    final query = _db.select(_db.completions)..orderBy([(c) => OrderingTerm.desc(c.logicalDate)]);
    if (limit != null) query.limit(limit, offset: offset);
    final rows = await query.get();
    return rows.map(CompletionMapper.fromDrift).toList();
  }

  @override
  Future<domain.Completion?> getById(String id) async {
    final row = await (_db.select(_db.completions)..where((c) => c.id.equals(id))).getSingleOrNull();
    return row != null ? CompletionMapper.fromDrift(row) : null;
  }

  @override
  Future<void> save(domain.Completion entity) async {
    await _db
        .into(_db.completions)
        .insert(
          entity.toDrift(),
          mode: InsertMode.insertOrIgnore,
        );
  }

  @override
  Future<void> delete(String id) async {
    await (_db.delete(_db.completions)..where((c) => c.id.equals(id))).go();
  }

  @override
  Future<List<domain.Completion>> getByDate(String logicalDate) async {
    final rows =
        await (_db.select(_db.completions)
              ..where((c) => c.logicalDate.equals(logicalDate))
              ..orderBy([(c) => OrderingTerm.asc(c.taskId)]))
            .get();
    return rows.map(CompletionMapper.fromDrift).toList();
  }

  @override
  Future<List<domain.Completion>> getByDateRange(
    String from,
    String to, {
    int? limit,
    int? offset,
  }) async {
    final query = _db.select(_db.completions)
      ..where((c) => c.logicalDate.isBetweenValues(from, to))
      ..orderBy([
        (c) => OrderingTerm.desc(c.logicalDate),
        (c) => OrderingTerm.asc(c.taskId),
      ]);
    if (limit != null) query.limit(limit, offset: offset);
    final rows = await query.get();
    return rows.map(CompletionMapper.fromDrift).toList();
  }

  @override
  Future<List<domain.Completion>> getByTask(String taskId, {int? limit, int? offset}) async {
    final query = _db.select(_db.completions)
      ..where((c) => c.taskId.equals(taskId))
      ..orderBy([(c) => OrderingTerm.desc(c.logicalDate)]);
    if (limit != null) query.limit(limit, offset: offset);
    final rows = await query.get();
    return rows.map(CompletionMapper.fromDrift).toList();
  }
}
