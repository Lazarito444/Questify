/// Port for scheduling the daily reminder without binding the domain to a
/// notifications plugin. [hour]/[minute] are device-local wall-clock fields.
abstract class NotificationScheduler {
  /// Asks the OS for notification permission; true when granted (or not needed).
  Future<bool> requestPermission();

  /// Schedules (or replaces) the daily reminder at [hour]:[minute] local.
  Future<void> scheduleDaily({
    required int hour,
    required int minute,
    required String title,
    required String body,
  });

  /// Removes the daily reminder, if scheduled.
  Future<void> cancelDaily();
}
