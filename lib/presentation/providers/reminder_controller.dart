import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/services/reminder_service.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/app_settings_controller.dart';
import 'package:questify/presentation/providers/services_provider.dart';

/// Method channel owned by MainActivity for OS notification settings.
const _notificationSettingsChannel = MethodChannel('questify/notification_settings');

/// Presentation glue for the daily reminder: localized wording in,
/// service calls out, settings state refreshed after every change.
final reminderControllerProvider = Provider<ReminderController>((ref) => ReminderController(ref));

/// Drives [ReminderService] from the Settings reminder card.
class ReminderController {
  /// Wires the controller to the provider graph.
  ReminderController(this._ref);

  final Ref _ref;

  /// Enables/disables the daily reminder (asks OS permission when enabling).
  Future<Result<UserSettings>> setEnabled(bool enabled, Translations t) async {
    final result = await _service.setEnabled(enabled, title: t.notification.title, body: t.notification.body);
    if (result.isSuccess) await _ref.read(appSettingsControllerProvider.notifier).reload();
    return result;
  }

  /// Sets the reminder time-of-day and reschedules when enabled.
  Future<Result<UserSettings>> setTime(int hour, int minute, Translations t) async {
    final result = await _service.setTime(hour, minute, title: t.notification.title, body: t.notification.body);
    if (result.isSuccess) await _ref.read(appSettingsControllerProvider.notifier).reload();
    return result;
  }

  /// Opens the OS per-app notification settings screen (Android intent).
  Future<void> openOsNotificationSettings() async {
    try {
      await _notificationSettingsChannel.invokeMethod<void>('openNotificationSettings');
    } on PlatformException {
      // No settings screen available (non-Android); nothing else to do.
    }
  }

  ReminderService get _service => _ref.read(reminderServiceProvider);
}
