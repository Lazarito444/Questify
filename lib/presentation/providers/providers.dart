import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/data/ports/uuid_id_generator.dart';
import 'package:questify/data/repositories/completion_repository_impl.dart';
import 'package:questify/data/repositories/ledger_repository_impl.dart';
import 'package:questify/data/repositories/reward_repository_impl.dart';
import 'package:questify/data/repositories/task_repository_impl.dart';
import 'package:questify/data/repositories/user_settings_repository_impl.dart';
import 'package:questify/domain/entities/user_settings.dart';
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

/// Composition root: the only place that knows both domain services and Drift.
///
/// Widgets never import `data`; they read these providers instead.
final Provider<AppDatabase> databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// Ledger repository used by balance, history and freeze flows.
final Provider<LedgerRepository> ledgerRepositoryProvider = Provider<LedgerRepository>(
  (ref) => LedgerRepositoryImpl(ref.watch(databaseProvider)),
);

/// Task repository used by [TaskService].
final Provider<TaskRepository> taskRepositoryProvider = Provider<TaskRepository>(
  (ref) => TaskRepositoryImpl(ref.watch(databaseProvider)),
);

/// Reward repository used by [RewardService].
final Provider<RewardRepository> rewardRepositoryProvider = Provider<RewardRepository>(
  (ref) => RewardRepositoryImpl(ref.watch(databaseProvider)),
);

/// Settings repository used by [FreezeService].
final Provider<UserSettingsRepository> userSettingsRepositoryProvider = Provider<UserSettingsRepository>(
  (ref) => UserSettingsRepositoryImpl(ref.watch(databaseProvider)),
);

/// Completion repository used by [CompletionService].
final Provider<CompletionRepository> completionRepositoryProvider = Provider<CompletionRepository>(
  (ref) => CompletionRepositoryImpl(ref.watch(databaseProvider)),
);

/// Single identifier port for every service that creates rows.
final Provider<IdGenerator> idGeneratorProvider = Provider<IdGenerator>(
  (ref) => const UuidIdGenerator(),
);

/// Freeze consumption service.
final Provider<FreezeService> freezeServiceProvider = Provider<FreezeService>(
  (ref) => FreezeService(
    ref.watch(userSettingsRepositoryProvider),
    ref.watch(ledgerRepositoryProvider),
    ref.watch(idGeneratorProvider),
  ),
);

/// Task lifecycle service.
final Provider<TaskService> taskServiceProvider = Provider<TaskService>(
  (ref) => TaskService(
    ref.watch(taskRepositoryProvider),
    ref.watch(freezeServiceProvider),
    ref.watch(idGeneratorProvider),
  ),
);

/// Reward and cooldown service.
final Provider<RewardService> rewardServiceProvider = Provider<RewardService>(
  (ref) => RewardService(
    ref.watch(rewardRepositoryProvider),
    ref.watch(idGeneratorProvider),
  ),
);

/// Calendar projection service.
final Provider<CompletionService> completionServiceProvider = Provider<CompletionService>(
  (ref) => CompletionService(ref.watch(completionRepositoryProvider)),
);

/// Index of the visible top-level screen.
final NotifierProvider<SelectedTabController, int> selectedTabProvider = NotifierProvider<SelectedTabController, int>(SelectedTabController.new);

/// Holds only the current navigation index, never domain state.
class SelectedTabController extends Notifier<int> {
  @override
  int build() => 0;

  /// Shows the screen at [index].
  void select(int index) => state = index;
}

/// Current logical date in `YYYY-MM-DD` form.
///
/// A provider keeps every screen on the same logical day for one session.
final Provider<String> todayProvider = Provider<String>((ref) {
  return DateFormat('yyyy-MM-dd').format(DateTime.now());
});

/// Current coin balance; invalidated after any ledger write.
final FutureProvider<int> balanceProvider = FutureProvider<int>((ref) {
  return ref.watch(ledgerRepositoryProvider).getBalance();
});

/// Current user settings, including remaining streak-freeze charges.
final FutureProvider<UserSettings> settingsProvider = FutureProvider<UserSettings>((ref) async {
  return ref.watch(userSettingsRepositoryProvider).getCurrent();
});

/// Logical dates in the last seven days that have at least one completion.
final FutureProvider<Set<String>> lastSevenDaysProvider = FutureProvider<Set<String>>((ref) async {
  final today = ref.watch(todayProvider);
  final end = DateTime.parse('${today}T00:00:00Z');
  final from = end.subtract(const Duration(days: 6));
  final formatter = DateFormat('yyyy-MM-dd');
  final dates = await ref
      .watch(completionServiceProvider)
      .activeDates(
        formatter.format(from),
        formatter.format(end),
      );
  return dates;
});
