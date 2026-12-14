import 'package:questify/data/database/app_database.dart' as db;
import 'package:questify/domain/entities/user_settings.dart' as domain;

/// Extension providing Drift <-> domain mapping for [domain.UserSettings].
extension UserSettingsMapper on domain.UserSettings {
  /// Converts this domain entity to a Drift row.
  db.User toDrift() => db.User(
    id: id,
    freezeCharges: freezeCharges,
    themeMode: themeMode,
    localeCode: localeCode,
    onboardingCompleted: onboardingCompleted,
    lastExportedAt: lastExportedAt,
    notificationsEnabled: notificationsEnabled,
    notificationHour: notificationHour,
    notificationMinute: notificationMinute,
  );

  /// Converts a Drift [user] row to a domain entity.
  static domain.UserSettings fromDrift(db.User user) => domain.UserSettings(
    id: user.id,
    freezeCharges: user.freezeCharges,
    themeMode: user.themeMode,
    localeCode: user.localeCode,
    onboardingCompleted: user.onboardingCompleted,
    lastExportedAt: user.lastExportedAt,
    notificationsEnabled: user.notificationsEnabled,
    notificationHour: user.notificationHour,
    notificationMinute: user.notificationMinute,
  );
}
