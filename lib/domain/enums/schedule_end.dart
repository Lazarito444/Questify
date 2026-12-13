/// When a repeating habit stops occurring.
enum ScheduleEnd {
  /// The habit repeats indefinitely.
  never,

  /// The habit stops after [TaskSchedule.endDate].
  until,

  /// The habit stops after a fixed number of occurrences.
  count,
}
