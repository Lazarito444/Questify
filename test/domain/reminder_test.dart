import 'package:flutter_test/flutter_test.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/ports/notification_scheduler.dart';
import 'package:questify/domain/repositories/user_settings_repository.dart';
import 'package:questify/domain/services/reminder_service.dart';

class _Scheduler implements NotificationScheduler {
  bool permissionGranted = true;
  int scheduleCalls = 0;
  int cancelCalls = 0;
  int? lastHour;
  int? lastMinute;

  @override
  Future<bool> requestPermission() async => permissionGranted;

  @override
  Future<void> scheduleDaily({required int hour, required int minute, required String title, required String body}) async {
    scheduleCalls++;
    lastHour = hour;
    lastMinute = minute;
  }

  @override
  Future<void> cancelDaily() async => cancelCalls++;
}

class _Settings implements UserSettingsRepository {
  _Settings(this.current);

  UserSettings current;

  @override
  Future<List<UserSettings>> getAll({int? limit, int? offset}) async => [current];

  @override
  Future<UserSettings?> getById(String id) async => current.id == id ? current : null;

  @override
  Future<void> save(UserSettings entity) async => current = entity;

  @override
  Future<void> delete(String id) async {}

  @override
  Future<UserSettings> getCurrent() async => current;

  @override
  Future<Result<UserSettings>> consumeFreezeCharge(UserSettings settings, LedgerEntry freezeEntry) async => Result.success(settings);
}

void main() {
  group('ReminderService', () {
    test('defaults to enabled at 21:00 on a fresh settings row', () {
      const settings = UserSettings(id: 'u', freezeCharges: 1);
      expect(settings.notificationsEnabled, isTrue);
      expect(settings.notificationHour, 21);
      expect(settings.notificationMinute, 0);
    });

    test('disabling persists and cancels the schedule', () async {
      final repo = _Settings(const UserSettings(id: 'u', freezeCharges: 1));
      final scheduler = _Scheduler();
      final service = ReminderService(repo, scheduler);

      final result = await service.setEnabled(false, title: 'T', body: 'B');

      expect(result.isSuccess, isTrue);
      expect(repo.current.notificationsEnabled, isFalse);
      expect(scheduler.cancelCalls, 1);
      expect(scheduler.scheduleCalls, 0);
    });

    test('enabling without OS permission fails and persists nothing', () async {
      final repo = _Settings(const UserSettings(id: 'u', freezeCharges: 1, notificationsEnabled: false));
      final scheduler = _Scheduler()..permissionGranted = false;
      final service = ReminderService(repo, scheduler);

      final result = await service.setEnabled(true, title: 'T', body: 'B');

      expect(result.error?.code, ErrorCodes.notificationsDenied);
      expect(repo.current.notificationsEnabled, isFalse);
      expect(scheduler.scheduleCalls, 0);
    });

    test('setTime clamps and reschedules when enabled', () async {
      final repo = _Settings(const UserSettings(id: 'u', freezeCharges: 1));
      final scheduler = _Scheduler();
      final service = ReminderService(repo, scheduler);

      final result = await service.setTime(25, 75, title: 'T', body: 'B');

      expect(result.value?.notificationHour, 23);
      expect(result.value?.notificationMinute, 59);
      expect(scheduler.lastHour, 23);
      expect(scheduler.lastMinute, 59);
    });

    test('sync schedules when enabled and cancels when disabled', () async {
      final scheduler = _Scheduler();
      final service = ReminderService(_Settings(const UserSettings(id: 'u', freezeCharges: 1)), scheduler);

      await service.sync(
        const UserSettings(id: 'u', freezeCharges: 1),
        title: 'T',
        body: 'B',
      );
      expect(scheduler.scheduleCalls, 1);
      expect(scheduler.lastHour, 21);

      await service.sync(
        const UserSettings(id: 'u', freezeCharges: 1, notificationsEnabled: false),
        title: 'T',
        body: 'B',
      );
      expect(scheduler.cancelCalls, 1);
    });
  });
}
