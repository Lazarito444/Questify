import 'package:questify/data/datasources/user_settings_datasource.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/repositories/user_settings_repository.dart';

/// Implementation of [UserSettingsRepository] backed by a [UserSettingsDatasource].
class UserSettingsRepositoryImpl implements UserSettingsRepository {
  final UserSettingsDatasource _datasource;

  /// Creates a new [UserSettingsRepositoryImpl] backed by [_datasource].
  UserSettingsRepositoryImpl(this._datasource);

  @override
  Future<List<UserSettings>> getAll() => _datasource.getAll();

  @override
  Future<UserSettings?> getById(String id) => _datasource.getById(id);

  @override
  Future<void> save(UserSettings entity) async {
    await _datasource.update(entity);
  }

  @override
  Future<void> delete(String id) async {
    await _datasource.delete(id);
  }
}
