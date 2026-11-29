import 'package:drift/drift.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/data/mappers/ledger_entry_mapper.dart';
import 'package:questify/data/mappers/user_settings_mapper.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/repositories/user_settings_repository.dart';
import 'package:uuid/uuid.dart';

/// Implementation of [UserSettingsRepository] backed by [AppDatabase].
class UserSettingsRepositoryImpl implements UserSettingsRepository {
  final AppDatabase _db;

  /// Binds settings persistence to the app's database.
  UserSettingsRepositoryImpl(this._db);

  @override
  Future<List<UserSettings>> getAll({int? limit, int? offset}) async {
    final query = _db.select(_db.users);
    if (limit != null) query.limit(limit, offset: offset);
    final rows = await query.get();
    return rows.map(UserSettingsMapper.fromDrift).toList();
  }

  @override
  Future<UserSettings?> getById(String id) async {
    final row = await (_db.select(_db.users)..where((u) => u.id.equals(id))).getSingleOrNull();
    return row != null ? UserSettingsMapper.fromDrift(row) : null;
  }

  @override
  Future<UserSettings> getCurrent() async {
    final row = await (_db.select(_db.users)..limit(1)).getSingleOrNull();
    if (row != null) return UserSettingsMapper.fromDrift(row);

    final settings = UserSettings(id: const Uuid().v7(), freezeCharges: 1);
    await save(settings);
    return settings;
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

  @override
  Future<Result<UserSettings>> consumeFreezeCharge(
    UserSettings settings,
    LedgerEntry freezeEntry,
  ) async {
    return _db.transaction(() async {
      // Conditional decrement is the lock: concurrent consumers cannot both
      // spend the same remaining charge.
      final updatedRows = await (_db.update(_db.users)..where((u) => u.id.equals(settings.id) & u.freezeCharges.isBiggerThanValue(0))).write(
        UsersCompanion.custom(
          freezeCharges: _db.users.freezeCharges - const Constant<int>(1),
        ),
      );
      if (updatedRows == 0) {
        return Result<UserSettings>.failure(
          const AppError(code: ErrorCodes.noFreezeCharges),
        );
      }

      await _db.into(_db.ledgers).insert(freezeEntry.toDrift());
      return Result<UserSettings>.success(
        UserSettings(id: settings.id, freezeCharges: settings.freezeCharges - 1),
      );
    });
  }
}
