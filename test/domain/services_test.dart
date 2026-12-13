import 'package:flutter_test/flutter_test.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/completion.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/domain/ports/id_generator.dart';
import 'package:questify/domain/repositories/completion_repository.dart';
import 'package:questify/domain/repositories/ledger_repository.dart';
import 'package:questify/domain/repositories/reward_repository.dart';
import 'package:questify/domain/repositories/task_repository.dart';
import 'package:questify/domain/repositories/user_settings_repository.dart';
import 'package:questify/domain/services/completion_service.dart';
import 'package:questify/domain/services/freeze_service.dart';
import 'package:questify/domain/services/reward_service.dart';
import 'package:questify/domain/services/task_service.dart';

class _Ids implements IdGenerator {
  static int _counter = 0;

  const _Ids();

  @override
  String generate() => 'id-${++_counter}';
}

List<T> _page<T>(List<T> items, int? limit, int? offset) {
  final start = offset ?? 0;
  final end = limit == null ? items.length : (start + limit).clamp(0, items.length);
  return items.sublist(start, end);
}

class _Tasks implements TaskRepository {
  final List<Task> items = [];
  Completion? lastCompletion;
  LedgerEntry? lastPayout;
  UserSettings? lastSettings;

  @override
  Future<List<Task>> getAll({int? limit, int? offset}) async => _page(items, limit, offset);

  @override
  Future<Task?> getById(String id) async => items.where((t) => t.id == id).firstOrNull;

  @override
  Future<void> save(Task entity) async => items.add(entity);

  @override
  Future<void> delete(String id) async => items.removeWhere((t) => t.id == id);

  @override
  Future<List<Task>> getByType(TaskType type, {int? limit, int? offset}) async => _page(items.where((t) => t.type == type).toList(), limit, offset);

  @override
  Future<void> completeTaskWithPayout(
    Task task,
    LedgerEntry payout,
    Completion completion, {
    UserSettings? updatedSettings,
  }) async {
    lastCompletion = completion;
    lastPayout = payout;
    lastSettings = updatedSettings;
    final index = items.indexWhere((t) => t.id == task.id);
    if (index == -1) {
      items.add(task);
    } else {
      items[index] = task;
    }
  }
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
  UserSettings current;
  final LedgerRepository ledger;

  _Settings(this.current, this.ledger);

  @override
  Future<List<UserSettings>> getAll({int? limit, int? offset}) async => [current];

  @override
  Future<UserSettings?> getById(String id) async => current.id == id ? current : null;

  @override
  Future<UserSettings> getCurrent() async => current;

  @override
  Future<void> save(UserSettings entity) async => current = entity;

  @override
  Future<void> delete(String id) async {}

  @override
  Future<Result<UserSettings>> consumeFreezeCharge(
    UserSettings settings,
    LedgerEntry freezeEntry,
  ) async {
    if (settings.freezeCharges <= 0) {
      return Result.failure(const AppError(code: ErrorCodes.noFreezeCharges));
    }
    await ledger.addEntry(freezeEntry);
    current = UserSettings(id: settings.id, freezeCharges: settings.freezeCharges - 1);
    return Result.success(current);
  }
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

class _Rewards implements RewardRepository {
  List<Reward> items = [];
  Result<int> purchaseResult = Result.success(0);

  @override
  Future<List<Reward>> getAll({int? limit, int? offset}) async => _page(items, limit, offset);

  @override
  Future<Reward?> getById(String id) async => items.where((r) => r.id == id).firstOrNull;

  @override
  Future<void> save(Reward entity) async => items.add(entity);

  @override
  Future<void> delete(String id) async => items.removeWhere((r) => r.id == id);

  @override
  Future<Result<int>> purchaseWithSpend(Reward reward, LedgerEntry spend) async => purchaseResult;
}

Task _task({
  String id = 't1',
  TaskType type = TaskType.habit,
  int baseReward = 10,
  int streak = 3,
  String lastDate = '2026-11-28',
  bool isCompleted = false,
}) => Task(
  id: id,
  title: 'Task',
  type: type,
  baseReward: baseReward,
  consecutiveCompletions: streak,
  maxStreakReached: streak,
  lastCompletedLogicalDate: lastDate,
  isCompleted: isCompleted,
);

void main() {
  group('TaskService', () {
    test('rejects rewards outside 1..100', () async {
      final tasks = _Tasks();
      final ledger = _Ledger();
      final service = TaskService(
        tasks,
        FreezeService(_Settings(const UserSettings(id: 'u', freezeCharges: 1), ledger), ledger, const _Ids()),
        const _Ids(),
      );

      final zero = await service.save(_task(baseReward: 0));
      final tooHigh = await service.save(_task(baseReward: 101));
      final valid = await service.save(_task(baseReward: 100));

      expect(zero.error?.code, ErrorCodes.invalidBaseReward);
      expect(tooHigh.error?.code, ErrorCodes.invalidBaseReward);
      expect(valid.isSuccess, isTrue);
    });

    test('continues a streak on the next logical day and records a completion', () async {
      final tasks = _Tasks();
      final ledger = _Ledger();
      final service = TaskService(
        tasks,
        FreezeService(_Settings(const UserSettings(id: 'u', freezeCharges: 1), ledger), ledger, const _Ids()),
        const _Ids(),
      );

      final result = await service.completeTask(_task(streak: 3), '2026-11-29');

      expect(result.value?.consecutiveCompletions, 4);
      expect(result.value?.lastCompletedLogicalDate, '2026-11-29');
      expect(tasks.lastCompletion?.logicalDate, '2026-11-29');
      expect(tasks.lastPayout?.finalAmount, 11);
    });

    test('rejects a second completion on the same logical date', () async {
      final tasks = _Tasks();
      final ledger = _Ledger();
      final service = TaskService(
        tasks,
        FreezeService(_Settings(const UserSettings(id: 'u', freezeCharges: 1), ledger), ledger, const _Ids()),
        const _Ids(),
      );

      final result = await service.completeTask(_task(lastDate: '2026-11-29'), '2026-11-29');

      expect(result.error?.code, ErrorCodes.habitAlreadyCompletedToday);
      expect(ledger.items, isEmpty);
    });

    test('spends a freeze charge on a missed day and writes a freeze entry', () async {
      final tasks = _Tasks();
      final ledger = _Ledger();
      final settings = _Settings(const UserSettings(id: 'u', freezeCharges: 1), ledger);
      final service = TaskService(
        tasks,
        FreezeService(settings, ledger, const _Ids()),
        const _Ids(),
      );

      final result = await service.completeTask(
        _task(streak: 5, lastDate: '2026-11-25'),
        '2026-11-29',
        settings: await settings.getCurrent(),
      );

      expect(result.value?.consecutiveCompletions, 5);
      expect(tasks.lastSettings?.freezeCharges, 0);
      expect(ledger.items.map((e) => e.entryType), contains(EntryType.freeze));
    });
  });

  group('RewardService', () {
    test('filters cooldown in the service, not the repository', () async {
      final rewards = _Rewards();
      final service = RewardService(rewards, const _Ids());
      final now = DateTime.now().toUtc();
      rewards.items = [
        Reward(id: 'ready', title: 'Ready', cost: 5, nextAvailableAt: now.subtract(const Duration(minutes: 1))),
        Reward(id: 'waiting', title: 'Waiting', cost: 5, nextAvailableAt: now.add(const Duration(minutes: 1))),
      ];

      final available = await service.getAvailable();

      expect(available.map((r) => r.id), ['ready']);
    });

    test('propagates an atomic insufficient-balance failure', () async {
      final rewards = _Rewards();
      rewards.purchaseResult = Result<int>.failure(
        const AppError(
          code: ErrorCodes.insufficientBalance,
          params: {'need': 50, 'have': 10},
        ),
      );
      final service = RewardService(rewards, const _Ids());

      final result = await service.purchase(const Reward(id: 'r', title: 'Reward', cost: 50));

      expect(result.error?.code, ErrorCodes.insufficientBalance);
      expect(result.error?.params['have'], 10);
    });
  });

  group('CompletionService', () {
    test('returns distinct active dates in a range', () async {
      final completions = _Completions();
      final service = CompletionService(completions);
      final now = DateTime.now().toUtc();
      completions.items.addAll([
        Completion(id: '1', taskId: 'a', logicalDate: '2026-11-01', completedAt: now),
        Completion(id: '2', taskId: 'b', logicalDate: '2026-11-01', completedAt: now),
        Completion(id: '3', taskId: 'a', logicalDate: '2026-12-01', completedAt: now),
      ]);

      final dates = await service.activeDates('2026-11-01', '2026-11-30');

      expect(dates, {'2026-11-01'});
    });
  });
}
