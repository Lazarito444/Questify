import 'package:drift/drift.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/data/mappers/ledger_entry_mapper.dart';
import 'package:questify/data/mappers/task_mapper.dart';
import 'package:questify/data/mappers/user_settings_mapper.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/task.dart' as domain;
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/domain/repositories/task_repository.dart';

/// Implementation of [TaskRepository] backed by [AppDatabase].
class TaskRepositoryImpl implements TaskRepository {
  final AppDatabase _db;

  /// Binds tasks, payouts and freeze charges to the app's database.
  TaskRepositoryImpl(this._db);

  @override
  Future<List<domain.Task>> getAll() async {
    final rows = await _db.select(_db.tasks).get();
    return rows.map(TaskMapper.fromDrift).toList();
  }

  @override
  Future<domain.Task?> getById(String id) async {
    final row = await (_db.select(_db.tasks)..where((t) => t.id.equals(id))).getSingleOrNull();
    return row != null ? TaskMapper.fromDrift(row) : null;
  }

  @override
  Future<void> save(domain.Task entity) async {
    await _db
        .into(_db.tasks)
        .insert(
          entity.toDrift(),
          mode: InsertMode.insertOrReplace,
        );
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

  @override
  Future<void> completeTaskWithPayout(
    domain.Task task,
    LedgerEntry payout, {
    UserSettings? updatedSettings,
  }) async {
    await _db.transaction(() async {
      await _db
          .into(_db.tasks)
          .insert(
            task.toDrift(),
            mode: InsertMode.insertOrReplace,
          );
      await _db.into(_db.ledgers).insert(payout.toDrift());
      if (updatedSettings != null) {
        await _db
            .into(_db.users)
            .insert(
              updatedSettings.toDrift(),
              mode: InsertMode.insertOrReplace,
            );
      }
    });
  }
}
