import 'package:flutter_test/flutter_test.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/completion.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/entities/task_schedule.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/enums/backup_mode.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/domain/enums/repeat_frequency.dart';
import 'package:questify/domain/enums/schedule_end.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/domain/ports/id_generator.dart';
import 'package:questify/domain/repositories/completion_repository.dart';
import 'package:questify/domain/repositories/ledger_repository.dart';
import 'package:questify/domain/repositories/reward_repository.dart';
import 'package:questify/domain/repositories/task_repository.dart';
import 'package:questify/domain/repositories/user_settings_repository.dart';
import 'package:questify/domain/services/backup_service.dart';
import 'package:questify/domain/services/freeze_service.dart';
import 'package:questify/domain/services/schedule_service.dart';
import 'package:questify/domain/services/task_service.dart';

List<T> _page<T>(List<T> items, int? limit, int? offset) {
  final start = offset ?? 0;
  final end = limit == null ? items.length : (start + limit).clamp(0, items.length);
  return items.sublist(start, end);
}

class _Tasks implements TaskRepository {
  final List<Task> items = [];

  @override
  Future<List<Task>> getAll({int? limit, int? offset}) async => _page(items, limit, offset);

  @override
  Future<Task?> getById(String id) async => items.where((t) => t.id == id).firstOrNull;

  @override
  Future<void> save(Task entity) async {
    items.removeWhere((t) => t.id == entity.id);
    items.add(entity);
  }

  @override
  Future<void> delete(String id) async => items.removeWhere((t) => t.id == id);

  @override
  Future<List<Task>> getByType(TaskType type, {int? limit, int? offset}) async => _page(items.where((t) => t.type == type).toList(), limit, offset);

  @override
  Future<void> completeTaskWithPayout(Task task, LedgerEntry payout, Completion completion, {UserSettings? updatedSettings}) async => save(task);
}

class _Rewards implements RewardRepository {
  final List<Reward> items = [];

  @override
  Future<List<Reward>> getAll({int? limit, int? offset}) async => _page(items, limit, offset);

  @override
  Future<Reward?> getById(String id) async => items.where((r) => r.id == id).firstOrNull;

  @override
  Future<void> save(Reward entity) async {
    items.removeWhere((r) => r.id == entity.id);
    items.add(entity);
  }

  @override
  Future<void> delete(String id) async => items.removeWhere((r) => r.id == id);

  @override
  Future<Result<int>> purchaseWithSpend(Reward reward, LedgerEntry spend) async => Result.success(0);
}

class _Completions implements CompletionRepository {
  final List<Completion> items = [];

  @override
  Future<List<Completion>> getAll({int? limit, int? offset}) async => _page(items, limit, offset);

  @override
  Future<Completion?> getById(String id) async => items.where((c) => c.id == id).firstOrNull;

  @override
  Future<void> save(Completion entity) async => items.add(entity);

  @override
  Future<void> delete(String id) async => items.removeWhere((c) => c.id == id);

  @override
  Future<List<Completion>> getByDate(String logicalDate) async => items.where((c) => c.logicalDate == logicalDate).toList();

  @override
  Future<List<Completion>> getByDateRange(String from, String to, {int? limit, int? offset}) async =>
      _page(items.where((c) => c.logicalDate.compareTo(from) >= 0 && c.logicalDate.compareTo(to) <= 0).toList(), limit, offset);

  @override
  Future<List<Completion>> getByTask(String taskId, {int? limit, int? offset}) async => _page(items.where((c) => c.taskId == taskId).toList(), limit, offset);
}

class _Ledger implements LedgerRepository {
  final List<LedgerEntry> items = [];

  @override
  Future<void> addEntry(LedgerEntry entry) async => items.add(entry);

  @override
  Future<int> getBalance() async => items.fold<int>(0, (sum, e) => sum + e.finalAmount);

  @override
  Future<List<LedgerEntry>> getHistory({int? limit, int? offset}) async => _page(items, limit, offset);

  @override
  Future<List<LedgerEntry>> getByType(EntryType type, {int? limit, int? offset}) async => _page(items.where((e) => e.entryType == type).toList(), limit, offset);

  @override
  Future<void> clearAll() async => items.clear();
}

class _Settings implements UserSettingsRepository {
  UserSettings current = const UserSettings(id: 'u1', freezeCharges: 1);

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
  group('ScheduleService', () {
    const service = ScheduleService();

    test('weekdays schedule is due only on selected days', () {
      const schedule = TaskSchedule(frequency: RepeatFrequency.weekly, weekdays: {1, 3, 5}, anchorDate: '2026-12-07');
      // 2026-12-07 is a Monday, 2026-12-08 a Tuesday, 2026-12-09 a Wednesday.
      expect(service.isDueOn(schedule, '2026-12-07'), isTrue);
      expect(service.isDueOn(schedule, '2026-12-08'), isFalse);
      expect(service.isDueOn(schedule, '2026-12-09'), isTrue);
      expect(service.previousScheduledDate(schedule, '2026-12-09'), '2026-12-07');
      expect(service.nextScheduledDates(schedule, '2026-12-07', 3), ['2026-12-07', '2026-12-09', '2026-12-11']);
    });

    test('every-2-weeks interval skips alternate weeks', () {
      const schedule = TaskSchedule(frequency: RepeatFrequency.weekly, interval: 2, weekdays: {1, 3, 5}, anchorDate: '2026-12-07');
      expect(service.isDueOn(schedule, '2026-12-14'), isFalse);
      expect(service.isDueOn(schedule, '2026-12-21'), isTrue);
    });

    test('count end stops after N occurrences', () {
      const schedule = TaskSchedule(frequency: RepeatFrequency.weekly, weekdays: {1, 3, 5}, end: ScheduleEnd.count, endCount: 3, anchorDate: '2026-12-07');
      expect(service.isDueOn(schedule, '2026-12-11'), isTrue);
      // 2026-12-14 would be the 4th occurrence.
      expect(service.isDueOn(schedule, '2026-12-14'), isFalse);
    });

    test('until end stops after the end date', () {
      const schedule = TaskSchedule(end: ScheduleEnd.until, endDate: '2026-12-10', anchorDate: '2026-12-01');
      expect(service.isDueOn(schedule, '2026-12-10'), isTrue);
      expect(service.isDueOn(schedule, '2026-12-11'), isFalse);
    });

    test('monthly clamps the anchor day to shorter months', () {
      const schedule = TaskSchedule(frequency: RepeatFrequency.monthly, anchorDate: '2026-01-31');
      expect(service.isDueOn(schedule, '2026-02-28'), isTrue);
      expect(service.isDueOn(schedule, '2026-02-27'), isFalse);
      expect(service.isDueOn(schedule, '2026-03-31'), isTrue);
    });
  });

  group('tiered multiplier', () {
    test('ladder matches the screens: 1.0 / 1.1 / 1.25 / 1.5', () {
      final task = const Task(id: 't', title: 'T', type: TaskType.habit, baseReward: 10, consecutiveCompletions: 0, maxStreakReached: 0, lastCompletedLogicalDate: '');
      // multiplierForStreak/payoutForStreak do not touch the repositories.
      final service = TaskService(_Tasks(), FreezeService(_Settings(), _Ledger(), _Ids()), _Ids());
      expect(service.multiplierForStreak(0), 1.0);
      expect(service.multiplierForStreak(2), 1.0);
      expect(service.multiplierForStreak(3), 1.1);
      expect(service.multiplierForStreak(7), 1.25);
      expect(service.multiplierForStreak(14), 1.5);
      expect(service.payoutForStreak(task, 16), 15);
    });
  });

  group('BackupService', () {
    test('export then replace-import restores an identical dataset', () async {
      final tasks = _Tasks()
        ..items.add(const Task(id: 't1', title: 'Run', type: TaskType.habit, baseReward: 10, consecutiveCompletions: 2, maxStreakReached: 2, lastCompletedLogicalDate: '2026-12-09'));
      final rewards = _Rewards()..items.add(const Reward(id: 'r1', title: 'Coffee', cost: 80));
      final completions = _Completions()..items.add(Completion(id: 'c1', taskId: 't1', logicalDate: '2026-12-09', completedAt: DateTime.utc(2026, 12, 9)));
      final ledger = _Ledger()
        ..items.add(LedgerEntry(id: 'e1', taskId: 't1', entryType: EntryType.taskCompletion, baseAmount: 10, finalAmount: 10, appliedMultiplier: 1.0, createdAt: DateTime.utc(2026, 12, 9)));
      final settings = _Settings();
      final source = BackupService(tasks, rewards, completions, ledger, settings);
      final json = await source.exportJson();
      expect(settings.current.lastExportedAt, isNotNull);

      final targetTasks = _Tasks();
      final targetRewards = _Rewards();
      final targetCompletions = _Completions();
      final targetLedger = _Ledger();
      final target = BackupService(targetTasks, targetRewards, targetCompletions, targetLedger, _Settings());
      final result = await target.importJson(json, BackupMode.replace);

      expect(result.isSuccess, isTrue);
      expect(targetTasks.items.single.title, 'Run');
      expect(targetRewards.items.single.cost, 80);
      expect(targetCompletions.items.single.logicalDate, '2026-12-09');
      expect(await targetLedger.getBalance(), 10);
    });

    test('merge skips records whose ids already exist', () async {
      final tasks = _Tasks()..items.add(const Task(id: 't1', title: 'Run', type: TaskType.habit, baseReward: 10, consecutiveCompletions: 0, maxStreakReached: 0, lastCompletedLogicalDate: ''));
      final source = BackupService(tasks, _Rewards(), _Completions(), _Ledger(), _Settings());
      final json = await source.exportJson();

      final localTasks = _Tasks()
        ..items.add(const Task(id: 't1', title: 'Local run', type: TaskType.habit, baseReward: 5, consecutiveCompletions: 0, maxStreakReached: 0, lastCompletedLogicalDate: ''));
      final target = BackupService(localTasks, _Rewards(), _Completions(), _Ledger(), _Settings());
      final result = await target.importJson(json, BackupMode.merge);

      expect(result.value, 0);
      expect(localTasks.items.single.title, 'Local run');
    });

    test('rejects foreign JSON', () async {
      final target = BackupService(_Tasks(), _Rewards(), _Completions(), _Ledger(), _Settings());
      final result = await target.importJson('{"app":"other"}', BackupMode.merge);
      expect(result.isFailure, isTrue);
    });
  });
}

class _Ids implements IdGenerator {
  @override
  String generate() => 'generated';
}
