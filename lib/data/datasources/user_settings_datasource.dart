import 'package:questify/data/datasources/datasource.dart';
import 'package:questify/domain/entities/user_settings.dart';

/// Data source interface for [UserSettings] persistence.
abstract class UserSettingsDatasource extends Datasource<UserSettings> {
}
