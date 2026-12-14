import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/data/notifications/local_notification_scheduler.dart';
import 'package:questify/data/ports/uuid_id_generator.dart';
import 'package:questify/data/repositories/completion_repository_impl.dart';
import 'package:questify/data/repositories/ledger_repository_impl.dart';
import 'package:questify/data/repositories/reward_repository_impl.dart';
import 'package:questify/data/repositories/task_repository_impl.dart';
import 'package:questify/data/repositories/user_settings_repository_impl.dart';
import 'package:questify/domain/ports/id_generator.dart';
import 'package:questify/domain/ports/notification_scheduler.dart';
import 'package:questify/domain/repositories/completion_repository.dart';
import 'package:questify/domain/repositories/ledger_repository.dart';
import 'package:questify/domain/repositories/reward_repository.dart';
import 'package:questify/domain/repositories/task_repository.dart';
import 'package:questify/domain/repositories/user_settings_repository.dart';
import 'package:questify/domain/services/backup_service.dart';
import 'package:questify/domain/services/completion_service.dart';
import 'package:questify/domain/services/freeze_service.dart';
import 'package:questify/domain/services/reminder_service.dart';
import 'package:questify/domain/services/reward_service.dart';
import 'package:questify/domain/services/schedule_service.dart';
import 'package:questify/domain/services/task_service.dart';
import 'package:questify/presentation/providers/database_provider.dart';

/// UUID v7 generator injected into domain services.
final idGeneratorProvider = Provider<IdGenerator>((ref) => const UuidIdGenerator());

/// Task persistence over Drift.
final taskRepositoryProvider = Provider<TaskRepository>((ref) => TaskRepositoryImpl(ref.watch(databaseProvider)));

/// Reward persistence over Drift.
final rewardRepositoryProvider = Provider<RewardRepository>((ref) => RewardRepositoryImpl(ref.watch(databaseProvider)));

/// Completion-history persistence over Drift.
final completionRepositoryProvider = Provider<CompletionRepository>((ref) => CompletionRepositoryImpl(ref.watch(databaseProvider)));

/// Append-only ledger persistence over Drift.
final ledgerRepositoryProvider = Provider<LedgerRepository>((ref) => LedgerRepositoryImpl(ref.watch(databaseProvider)));

/// User settings persistence over Drift.
final userSettingsRepositoryProvider = Provider<UserSettingsRepository>((ref) => UserSettingsRepositoryImpl(ref.watch(databaseProvider)));

/// Streak-freeze consumption over settings + ledger.
final freezeServiceProvider = Provider<FreezeService>(
  (ref) => FreezeService(ref.watch(userSettingsRepositoryProvider), ref.watch(ledgerRepositoryProvider), ref.watch(idGeneratorProvider)),
);

/// Task lifecycle, streaks and payouts.
final taskServiceProvider = Provider<TaskService>(
  (ref) => TaskService(ref.watch(taskRepositoryProvider), ref.watch(freezeServiceProvider), ref.watch(idGeneratorProvider)),
);

/// Reward purchases, cooldowns and shop listing.
final rewardServiceProvider = Provider<RewardService>((ref) => RewardService(ref.watch(rewardRepositoryProvider), ref.watch(idGeneratorProvider)));

/// Completion history reads for calendars.
final completionServiceProvider = Provider<CompletionService>((ref) => CompletionService(ref.watch(completionRepositoryProvider)));

/// Pure repeat-schedule math.
final scheduleServiceProvider = Provider<ScheduleService>((ref) => const ScheduleService());

/// OS notification scheduling over flutter_local_notifications.
final notificationSchedulerProvider = Provider<NotificationScheduler>((ref) => LocalNotificationScheduler());

/// Daily-reminder enable/time rules over settings + scheduler.
final reminderServiceProvider = Provider<ReminderService>(
  (ref) => ReminderService(ref.watch(userSettingsRepositoryProvider), ref.watch(notificationSchedulerProvider)),
);

/// Whole-dataset JSON backup and restore.
final backupServiceProvider = Provider<BackupService>(
  (ref) => BackupService(
    ref.watch(taskRepositoryProvider),
    ref.watch(rewardRepositoryProvider),
    ref.watch(completionRepositoryProvider),
    ref.watch(ledgerRepositoryProvider),
    ref.watch(userSettingsRepositoryProvider),
  ),
);
