import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:questify/data/database/converters.dart';
import 'package:questify/data/database/tables/completions_table.dart';
import 'package:questify/data/database/tables/ledgers_table.dart';
import 'package:questify/data/database/tables/rewards_table.dart';
import 'package:questify/data/database/tables/tasks_table.dart';
import 'package:questify/data/database/tables/users_table.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:uuid/uuid.dart';

part 'app_database.g.dart';

/// The root Drift database for questify.
///
/// Schema version 2 adds the completion calendar and stores logical dates as
/// text instead of UTC timestamps. Version 3 adds the presentation fields
/// the redesigned screens need: task/reward icon and tone, habit repeat
/// schedules, reward repeatability, and user theme/locale/onboarding state.
/// Version 4 adds the daily reminder settings (enabled, hour, minute).
@DriftDatabase(
  tables: [Tasks, Rewards, Ledgers, Users, Completions],
)
class AppDatabase extends _$AppDatabase {
  /// Creates the database using the default local SQLite connection.
  AppDatabase() : super(_openConnection());

  /// Creates a database over an injected executor, e.g. an in-memory one in tests.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // v3/v4 columns are added first: the v1->v2 alterTable below copies the
      // current (v4) column list, so those columns must already exist when a
      // v1 database jumps straight to v4.
      if (from < 4) {
        await m.addColumn(users, users.notificationsEnabled);
        await m.addColumn(users, users.notificationHour);
        await m.addColumn(users, users.notificationMinute);
      }
      if (from < 3) {
        // Every v3 column carries a default, so existing rows migrate in place.
        await m.addColumn(tasks, tasks.iconId);
        await m.addColumn(tasks, tasks.colorValue);
        await m.addColumn(tasks, tasks.tintValue);
        await m.addColumn(tasks, tasks.dueLogicalDate);
        await m.addColumn(tasks, tasks.scheduleFrequency);
        await m.addColumn(tasks, tasks.scheduleInterval);
        await m.addColumn(tasks, tasks.scheduleWeekdays);
        await m.addColumn(tasks, tasks.scheduleEnd);
        await m.addColumn(tasks, tasks.scheduleEndDate);
        await m.addColumn(tasks, tasks.scheduleEndCount);
        await m.addColumn(tasks, tasks.scheduleAnchorDate);
        await m.addColumn(rewards, rewards.iconId);
        await m.addColumn(rewards, rewards.colorValue);
        await m.addColumn(rewards, rewards.tintValue);
        await m.addColumn(rewards, rewards.repeatable);
        await m.addColumn(rewards, rewards.isArchived);
        await m.addColumn(users, users.themeMode);
        await m.addColumn(users, users.localeCode);
        await m.addColumn(users, users.onboardingCompleted);
        await m.addColumn(users, users.lastExportedAt);
      }
      if (from < 2) {
        // UTC milliseconds in v1 became a plain YYYY-MM-DD string in v2.
        await m.alterTable(
          TableMigration(
            tasks,
            columnTransformer: {
              tasks.lastCompletedLogicalDate: const CustomExpression<String>(
                "CASE WHEN last_completed_logical_date <= 0 THEN '' "
                "ELSE strftime('%Y-%m-%d', last_completed_logical_date, 'unixepoch', 'localtime') END",
              ),
            },
          ),
        );
        await m.createTable(completions);
      }
    },
    beforeOpen: (details) async {
      if (details.wasCreated) {
        await into(users).insert(
          UsersCompanion.insert(id: Value(const Uuid().v7()), freezeCharges: 1),
        );
      }
    },
  );
}

/// Opens a [LazyDatabase] pointing to the questify SQLite file in the
/// application's documents directory.
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'questify.db'));
    return NativeDatabase(file);
  });
}
