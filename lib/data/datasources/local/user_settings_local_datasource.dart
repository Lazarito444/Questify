import 'package:drift/drift.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/data/datasources/user_settings_datasource.dart';
import 'package:questify/data/mappers/user_settings_mapper.dart';
import 'package:questify/domain/entities/user_settings.dart';

/// Drift-backed implementation of [UserSettingsDatasource].
class UserSettingsLocalDatasource extends UserSettingsDatasource {
  final AppDatabase _db;

  /// Creates a new [UserSettingsLocalDatasource] backed by [_db].
  UserSettingsLocalDatasource(this._db);

  @override
  Future<List<UserSettings>> getAll() async {
    final rows = await _db.select(_db.users).get();
    return rows.map(UserSettingsMapper.fromDrift).toList();
  }

  @override
  Future<UserSettings?> getById(String id) async {
    final row = await (_db.select(_db.users)..where((u) => u.id.equals(id)))
        .getSingleOrNull();
    return row != null ? UserSettingsMapper.fromDrift(row) : null;
  }

  @override
  Future<void> insert(UserSettings entry) async {
    await _db.into(_db.users).insert(entry.toDrift());
  }

  @override
  Future<void> update(UserSettings entry) async {
    await _db.into(_db.users).insert(entry.toDrift(), mode: InsertMode.insertOrReplace);
  }

  @override
  Future<void> delete(String id) async {
    await (_db.delete(_db.users)..where((u) => u.id.equals(id))).go();
  }
}
