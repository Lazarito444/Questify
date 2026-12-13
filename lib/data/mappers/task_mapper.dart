import 'package:questify/data/database/app_database.dart' as db;
import 'package:questify/domain/entities/task.dart' as domain;
import 'package:questify/domain/entities/task_schedule.dart';
import 'package:questify/domain/enums/repeat_frequency.dart';
import 'package:questify/domain/enums/schedule_end.dart';

/// Extension providing Drift <-> domain mapping for [domain.Task].
extension TaskMapper on domain.Task {
  /// Converts this domain entity to a Drift row.
  db.Task toDrift() => db.Task(
    id: id,
    title: title,
    type: type,
    baseReward: baseReward,
    consecutiveCompletions: consecutiveCompletions,
    maxStreakReached: maxStreakReached,
    lastCompletedLogicalDate: lastCompletedLogicalDate,
    isCompleted: isCompleted,
    iconId: iconId,
    colorValue: colorValue,
    tintValue: tintValue,
    dueLogicalDate: dueLogicalDate,
    scheduleFrequency: schedule.frequency.index,
    scheduleInterval: schedule.interval,
    scheduleWeekdays: (schedule.weekdays.toList()..sort()).join(','),
    scheduleEnd: schedule.end.index,
    scheduleEndDate: schedule.endDate,
    scheduleEndCount: schedule.endCount,
    scheduleAnchorDate: schedule.anchorDate,
  );

  /// Converts a Drift [task] row to a domain entity.
  static domain.Task fromDrift(db.Task task) => domain.Task(
    id: task.id,
    title: task.title,
    type: task.type,
    baseReward: task.baseReward,
    consecutiveCompletions: task.consecutiveCompletions,
    maxStreakReached: task.maxStreakReached,
    lastCompletedLogicalDate: task.lastCompletedLogicalDate,
    isCompleted: task.isCompleted,
    iconId: task.iconId,
    colorValue: task.colorValue,
    tintValue: task.tintValue,
    dueLogicalDate: task.dueLogicalDate,
    schedule: TaskSchedule(
      frequency: RepeatFrequency.values[task.scheduleFrequency.clamp(0, RepeatFrequency.values.length - 1)],
      interval: task.scheduleInterval,
      weekdays: task.scheduleWeekdays.split(',').map(int.tryParse).whereType<int>().where((d) => d >= 1 && d <= 7).toSet(),
      end: ScheduleEnd.values[task.scheduleEnd.clamp(0, ScheduleEnd.values.length - 1)],
      endDate: task.scheduleEndDate,
      endCount: task.scheduleEndCount,
      anchorDate: task.scheduleAnchorDate,
    ),
  );
}
