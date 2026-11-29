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
/// text instead of UTC timestamps.
@DriftDatabase(
  tables: [Tasks, Rewards, Ledgers, Users, Completions],
)
class AppDatabase extends _$AppDatabase {
  /// Creates the database using the default local SQLite connection.
  AppDatabase() : super(_openConnection());

  /// Creates a database over an injected executor, e.g. an in-memory one in tests.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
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
