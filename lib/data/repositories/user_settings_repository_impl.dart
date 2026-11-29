import 'package:drift/drift.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/data/mappers/user_settings_mapper.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/repositories/user_settings_repository.dart';

/// Implementation of [UserSettingsRepository] backed by [AppDatabase].
class UserSettingsRepositoryImpl implements UserSettingsRepository {
  final AppDatabase _db;

  /// Binds settings persistence to the app's database.
  UserSettingsRepositoryImpl(this._db);

  @override
  Future<List<UserSettings>> getAll() async {
    final rows = await _db.select(_db.users).get();
    return rows.map(UserSettingsMapper.fromDrift).toList();
  }

  @override
  Future<UserSettings?> getById(String id) async {
    final row = await (_db.select(_db.users)..where((u) => u.id.equals(id))).getSingleOrNull();
    return row != null ? UserSettingsMapper.fromDrift(row) : null;
  }

  @override
  Future<void> save(UserSettings entity) async {
    await _db
        .into(_db.users)
        .insert(
          entity.toDrift(),
          mode: InsertMode.insertOrReplace,
        );
  }

  @override
  Future<void> delete(String id) async {
    await (_db.delete(_db.users)..where((u) => u.id.equals(id))).go();
  }
}
