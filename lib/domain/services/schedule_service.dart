import 'package:questify/domain/common/logical_date.dart';
import 'package:questify/domain/entities/task_schedule.dart';
import 'package:questify/domain/enums/repeat_frequency.dart';
import 'package:questify/domain/enums/schedule_end.dart';

/// Pure schedule math for habits: which logical dates a [TaskSchedule] is
/// due on, and the occurrences around a given date.
///
/// Streaks count scheduled occurrences only, so [TaskService] asks this
/// service whether any scheduled day was missed instead of comparing raw
/// calendar days.
class ScheduleService {
  /// Creates the service; it holds no state.
  const ScheduleService();

  /// Upper bound on day-by-day scans, so a broken schedule can never loop forever.
  static const _maxScanDays = 20000;

  /// Returns whether [schedule] occurs on [logicalDate].
  bool isDueOn(TaskSchedule schedule, String logicalDate) {
    if (!LogicalDate.isValid(logicalDate)) return false;
    if (schedule.end == ScheduleEnd.until && schedule.endDate.isNotEmpty && logicalDate.compareTo(schedule.endDate) > 0) return false;
    if (schedule.anchorDate.isNotEmpty && logicalDate.compareTo(schedule.anchorDate) < 0) return false;
    if (!_matchesPeriod(schedule, logicalDate)) return false;
    if (schedule.end == ScheduleEnd.count) {
      final budget = schedule.endCount ?? 0;
      if (budget <= 0) return false;
      if (_occurrenceIndex(schedule, logicalDate) >= budget) return false;
    }
    return true;
  }

  /// Returns the most recent due date strictly before [logicalDate], or '' when none.
  String previousScheduledDate(TaskSchedule schedule, String logicalDate) {
    if (!LogicalDate.isValid(logicalDate)) return '';
    var cursor = logicalDate;
    for (var i = 0; i < _maxScanDays; i++) {
      cursor = LogicalDate.addDays(cursor, -1);
      if (schedule.anchorDate.isNotEmpty && cursor.compareTo(schedule.anchorDate) < 0) return '';
      if (isDueOn(schedule, cursor)) return cursor;
    }
    return '';
  }

  /// Returns the next [count] due dates on or after [fromLogicalDate].
  List<String> nextScheduledDates(TaskSchedule schedule, String fromLogicalDate, int count) {
    if (!LogicalDate.isValid(fromLogicalDate) || count <= 0) return const [];
    final result = <String>[];
    var cursor = fromLogicalDate;
    for (var i = 0; i < _maxScanDays && result.length < count; i++) {
      if (isDueOn(schedule, cursor)) result.add(cursor);
      if (schedule.end == ScheduleEnd.until && schedule.endDate.isNotEmpty && cursor.compareTo(schedule.endDate) >= 0) break;
      cursor = LogicalDate.addDays(cursor, 1);
    }
    return result;
  }

  /// Returns how many occurrences fall in `[from, to]` inclusive.
  int occurrenceCountInRange(TaskSchedule schedule, String from, String to) {
    if (!LogicalDate.isValid(from) || !LogicalDate.isValid(to) || from.compareTo(to) > 0) return 0;
    var cursor = from;
    var total = 0;
    for (var i = 0; i < _maxScanDays && cursor.compareTo(to) <= 0; i++) {
      if (isDueOn(schedule, cursor)) total++;
      cursor = LogicalDate.addDays(cursor, 1);
    }
    return total;
  }

  /// Zero-based index of [logicalDate] among all occurrences since the anchor.
  int _occurrenceIndex(TaskSchedule schedule, String logicalDate) {
    final start = schedule.anchorDate.isNotEmpty ? schedule.anchorDate : logicalDate;
    var cursor = start;
    var index = 0;
    for (var i = 0; i < _maxScanDays && cursor.compareTo(logicalDate) < 0; i++) {
      if (_matchesPeriod(schedule, cursor)) index++;
      cursor = LogicalDate.addDays(cursor, 1);
    }
    return index;
  }

  /// Period matching only; end conditions are handled by [isDueOn].
  bool _matchesPeriod(TaskSchedule schedule, String logicalDate) {
    final interval = schedule.interval < 1 ? 1 : schedule.interval;
    final anchor = schedule.anchorDate;
    switch (schedule.frequency) {
      case RepeatFrequency.daily:
        if (anchor.isEmpty || interval == 1) return true;
        return LogicalDate.daysBetween(anchor, logicalDate) % interval == 0;
      case RepeatFrequency.weekly:
        if (!schedule.weekdays.contains(LogicalDate.weekdayOf(logicalDate))) return false;
        if (anchor.isEmpty || interval == 1) return true;
        final weeks = LogicalDate.daysBetween(LogicalDate.mondayOf(anchor), LogicalDate.mondayOf(logicalDate)) ~/ 7;
        return weeks % interval == 0;
      case RepeatFrequency.monthly:
        if (anchor.isEmpty) return LogicalDate.dayOfMonth(logicalDate) == 1;
        final anchorDay = LogicalDate.dayOfMonth(anchor);
        final dueDay = anchorDay.clamp(1, LogicalDate.daysInMonth(LogicalDate.yearOf(logicalDate), LogicalDate.monthOf(logicalDate)));
        if (LogicalDate.dayOfMonth(logicalDate) != dueDay) return false;
        return LogicalDate.monthsBetween(anchor, logicalDate) % interval == 0;
      case RepeatFrequency.yearly:
        if (anchor.isEmpty) return LogicalDate.monthOf(logicalDate) == 1 && LogicalDate.dayOfMonth(logicalDate) == 1;
        final anchorDay = LogicalDate.dayOfMonth(anchor);
        final dueDay = anchorDay.clamp(1, LogicalDate.daysInMonth(LogicalDate.yearOf(logicalDate), LogicalDate.monthOf(logicalDate)));
        if (LogicalDate.monthOf(logicalDate) != LogicalDate.monthOf(anchor) || LogicalDate.dayOfMonth(logicalDate) != dueDay) return false;
        return (LogicalDate.yearOf(logicalDate) - LogicalDate.yearOf(anchor)) % interval == 0;
    }
  }
}
