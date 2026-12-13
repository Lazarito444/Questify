import 'package:questify/domain/enums/repeat_frequency.dart';
import 'package:questify/domain/enums/schedule_end.dart';

/// When a habit occurs, mirroring the Repeat editor (PNG 10).
///
/// [weekdays] uses 1 = Monday through 7 = Sunday and only applies to
/// [RepeatFrequency.weekly]. [anchorDate] is the logical date the interval
/// counting starts from; empty for daily/weekly schedules created without
/// one, where every period matches. One-time tasks carry the default
/// schedule and never consult it.
class TaskSchedule {
  /// How often the habit repeats.
  final RepeatFrequency frequency;

  /// Every Nth day/week/month/year; always at least 1.
  final int interval;

  /// Selected weekdays (Monday = 1 ... Sunday = 7) for weekly schedules.
  final Set<int> weekdays;

  /// When the habit stops occurring.
  final ScheduleEnd end;

  /// Last due logical date (`YYYY-MM-DD`) when [end] is [ScheduleEnd.until].
  final String endDate;

  /// Total occurrence budget when [end] is [ScheduleEnd.count].
  final int? endCount;

  /// Logical date interval counting starts from; empty when unbounded.
  final String anchorDate;

  /// Creates a schedule; the defaults describe an unbounded daily habit.
  const TaskSchedule({
    this.frequency = RepeatFrequency.daily,
    this.interval = 1,
    this.weekdays = const {},
    this.end = ScheduleEnd.never,
    this.endDate = '',
    this.endCount,
    this.anchorDate = '',
  });

  /// Minutes-free copy with the given fields replaced.
  TaskSchedule copyWith({
    RepeatFrequency? frequency,
    int? interval,
    Set<int>? weekdays,
    ScheduleEnd? end,
    String? endDate,
    int? endCount,
    String? anchorDate,
  }) => TaskSchedule(
    frequency: frequency ?? this.frequency,
    interval: interval ?? this.interval,
    weekdays: weekdays ?? this.weekdays,
    end: end ?? this.end,
    endDate: endDate ?? this.endDate,
    endCount: endCount ?? this.endCount,
    anchorDate: anchorDate ?? this.anchorDate,
  );

  /// Serializes the schedule for backups.
  Map<String, dynamic> toJson() => {
    'frequency': frequency.name,
    'interval': interval,
    'weekdays': weekdays.toList()..sort(),
    'end': end.name,
    'endDate': endDate,
    'endCount': endCount,
    'anchorDate': anchorDate,
  };

  /// Restores a schedule written by [toJson]; unknown values fall back to daily/never.
  factory TaskSchedule.fromJson(Map<String, dynamic> json) => TaskSchedule(
    frequency: RepeatFrequency.values.firstWhere((f) => f.name == json['frequency'], orElse: () => RepeatFrequency.daily),
    interval: (json['interval'] as num?)?.toInt() ?? 1,
    weekdays: ((json['weekdays'] as List?) ?? const []).whereType<num>().map((n) => n.toInt()).where((d) => d >= 1 && d <= 7).toSet(),
    end: ScheduleEnd.values.firstWhere((e) => e.name == json['end'], orElse: () => ScheduleEnd.never),
    endDate: json['endDate'] as String? ?? '',
    endCount: (json['endCount'] as num?)?.toInt(),
    anchorDate: json['anchorDate'] as String? ?? '',
  );

  @override
  bool operator ==(Object other) =>
      other is TaskSchedule &&
      other.frequency == frequency &&
      other.interval == interval &&
      other.weekdays.length == weekdays.length &&
      other.weekdays.containsAll(weekdays) &&
      other.end == end &&
      other.endDate == endDate &&
      other.endCount == endCount &&
      other.anchorDate == anchorDate;

  @override
  int get hashCode => Object.hash(frequency, interval, Object.hashAllUnordered(weekdays), end, endDate, endCount, anchorDate);
}
