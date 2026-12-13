import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:questify/domain/common/logical_date.dart';
import 'package:questify/domain/entities/task_schedule.dart';
import 'package:questify/domain/enums/repeat_frequency.dart';
import 'package:questify/domain/enums/schedule_end.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/services_provider.dart';

/// Localized summary and next-dates line for the Repeat screen (PNG 10).
typedef RepeatSummary = ({String title, String nextLine});

/// Editor controller for the Repeat screen, seeded with the current schedule.
final repeatControllerProvider = NotifierProvider.family.autoDispose(RepeatController.new);

/// Owns every Repeat-editor mutation: frequency, interval, weekdays and end.
class RepeatController extends Notifier<TaskSchedule> {
  /// Creates the controller seeded with [initial] schedule.
  RepeatController(this._initial);

  final TaskSchedule _initial;

  @override
  TaskSchedule build() => _initial;

  /// Selects the frequency row.
  void setFrequency(RepeatFrequency frequency) => state = state.copyWith(frequency: frequency);

  /// Raises the every-N interval by 1.
  void incrementInterval() => state = state.copyWith(interval: (state.interval + 1).clamp(1, 99));

  /// Lowers the every-N interval by 1.
  void decrementInterval() => state = state.copyWith(interval: (state.interval - 1).clamp(1, 99));

  /// Replaces the selected weekdays (weekly schedules).
  void setWeekdays(Set<int> weekdays) => state = state.copyWith(weekdays: weekdays);

  /// Ends by never ending.
  void setEndNever() => state = state.copyWith(end: ScheduleEnd.never, endDate: '', endCount: null);

  /// Ends on the given logical date.
  void setEndUntil(String endDate) => state = state.copyWith(end: ScheduleEnd.until, endDate: endDate);

  /// Ends after the given number of occurrences.
  void setEndCount(int count) => state = state.copyWith(end: ScheduleEnd.count, endCount: count.clamp(1, 9999));

  /// Raises the occurrence count by 1.
  void incrementCount() => setEndCount((state.endCount ?? 1) + 1);

  /// Lowers the occurrence count by 1.
  void decrementCount() => setEndCount((state.endCount ?? 1) - 1);

  /// Interval unit label for the stepper, localized and pluralized.
  String intervalLabel(Translations t) => _unitLabel(t, state.frequency, state.interval);

  /// Localized "Every 2 weeks on Mon, Wed, Fri, 30 times" + next dates line.
  RepeatSummary describe(Translations t) {
    final schedule = state;
    final locale = LocaleSettings.currentLocale.languageCode;
    final today = LogicalDate.today();
    final anchor = schedule.anchorDate.isEmpty ? today : schedule.anchorDate;
    final effective = schedule.anchorDate.isEmpty ? schedule.copyWith(anchorDate: anchor) : schedule;
    final title = StringBuffer(t.repeat.summaryEvery(interval: effective.interval, unit: _unitLabel(t, effective.frequency, effective.interval)));

    if (effective.frequency == RepeatFrequency.weekly && effective.weekdays.isNotEmpty) {
      final days = effective.weekdays.toList()..sort();
      final names = days.map((d) => DateFormat.E(locale).format(_dateOfWeekday(anchor, d))).join(', ');
      title.write(' ${t.repeat.summaryOnDays(days: names)}');
    }
    if (effective.end == ScheduleEnd.count && effective.endCount != null) {
      title.write(', ${t.repeat.summaryTimes(count: effective.endCount!)}');
    }
    if (effective.end == ScheduleEnd.until && effective.endDate.isNotEmpty) {
      title.write(', ${t.repeat.summaryUntil(date: _formatDate(effective.endDate, locale))}');
    }

    final next = ref.read(scheduleServiceProvider).nextScheduledDates(effective, today, 3);
    final nextText = next.map((d) => _formatDate(d, locale)).join(' · ');
    return (title: title.toString(), nextLine: nextText.isEmpty ? '' : '${t.repeat.nextLabel} $nextText');
  }

  String _unitLabel(Translations t, RepeatFrequency frequency, int interval) => switch (frequency) {
    RepeatFrequency.daily => interval == 1 ? t.repeat.unitDayOne : t.repeat.unitDayMany(count: '$interval'),
    RepeatFrequency.weekly => interval == 1 ? t.repeat.unitWeekOne : t.repeat.unitWeekMany(count: '$interval'),
    RepeatFrequency.monthly => interval == 1 ? t.repeat.unitMonthOne : t.repeat.unitMonthMany(count: '$interval'),
    RepeatFrequency.yearly => interval == 1 ? t.repeat.unitYearOne : t.repeat.unitYearMany(count: '$interval'),
  };

  DateTime _dateOfWeekday(String anchor, int weekday) {
    final delta = (weekday - LogicalDate.weekdayOf(anchor)) % 7;
    final shifted = LogicalDate.addDays(anchor, delta);
    final parsed = LogicalDate.parse(shifted) ?? DateTime.now();
    return DateTime(parsed.year, parsed.month, parsed.day);
  }

  String _formatDate(String logicalDate, String locale) {
    final parsed = LogicalDate.parse(logicalDate);
    if (parsed == null) return logicalDate;
    return DateFormat('EEE, MMM d', locale).format(DateTime(parsed.year, parsed.month, parsed.day));
  }
}
