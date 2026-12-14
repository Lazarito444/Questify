import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/ports/notification_scheduler.dart';
import 'package:questify/domain/repositories/user_settings_repository.dart';

/// Daily-reminder rules: enable/disable and time-of-day, persisted on
/// [UserSettings] and mirrored into the OS scheduler through the port.
///
/// Notification wording is supplied by presentation (it owns translations);
/// this service only decides when scheduling must happen.
class ReminderService {
  final UserSettingsRepository _settingsRepo;
  final NotificationScheduler _scheduler;

  /// Wires the settings repository and the platform scheduler port.
  ReminderService(this._settingsRepo, this._scheduler);

  /// Re-applies the stored reminder at app start. Best-effort: a scheduling
  /// failure must never break startup, so errors are swallowed here.
  Future<void> sync(UserSettings settings, {required String title, required String body}) async {
    try {
      if (settings.notificationsEnabled) {
        await _scheduler.scheduleDaily(hour: settings.notificationHour, minute: settings.notificationMinute, title: title, body: body);
      } else {
        await _scheduler.cancelDaily();
      }
    } catch (_) {
      // The next settings change or cold start retries the sync.
    }
  }

  /// Enables or disables the daily reminder.
  ///
  /// Enabling asks the OS for permission first; when denied nothing is
  /// persisted or scheduled and a [ErrorCodes.notificationsDenied] failure
  /// is returned so the UI can point at system settings.
  Future<Result<UserSettings>> setEnabled(bool enabled, {required String title, required String body}) async {
    if (enabled && !await _scheduler.requestPermission()) {
      return Result.failure(const AppError(code: ErrorCodes.notificationsDenied));
    }
    final current = await _settingsRepo.getCurrent();
    final updated = current.copyWith(notificationsEnabled: enabled);
    await _settingsRepo.save(updated);
    if (enabled) {
      await _scheduler.scheduleDaily(hour: updated.notificationHour, minute: updated.notificationMinute, title: title, body: body);
    } else {
      await _scheduler.cancelDaily();
    }
    return Result.success(updated);
  }

  /// Sets the reminder time-of-day (clamped to a valid wall-clock time).
  ///
  /// Reschedules immediately when the reminder is enabled.
  Future<Result<UserSettings>> setTime(int hour, int minute, {required String title, required String body}) async {
    final current = await _settingsRepo.getCurrent();
    final updated = current.copyWith(notificationHour: hour.clamp(0, 23), notificationMinute: minute.clamp(0, 59));
    await _settingsRepo.save(updated);
    if (updated.notificationsEnabled) {
      await _scheduler.scheduleDaily(hour: updated.notificationHour, minute: updated.notificationMinute, title: title, body: body);
    }
    return Result.success(updated);
  }
}
