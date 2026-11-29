import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:questify/data/database/app_database.dart';
import 'package:questify/data/repositories/ledger_repository_impl.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/enums/entry_type.dart';

const _v1Schema = [
  'CREATE TABLE tasks (id TEXT NOT NULL PRIMARY KEY, title TEXT NOT NULL, '
      'type INTEGER NOT NULL, base_reward INTEGER NOT NULL, '
      'consecutive_completions INTEGER NOT NULL, max_streak_reached INTEGER NOT NULL, '
      'last_completed_logical_date INTEGER NOT NULL, is_completed INTEGER NOT NULL)',
  'CREATE TABLE rewards (id TEXT NOT NULL PRIMARY KEY, title TEXT NOT NULL, '
      'cost INTEGER NOT NULL, cooldown_seconds INTEGER NULL, next_available_at INTEGER NULL)',
  'CREATE TABLE ledgers (id TEXT NOT NULL PRIMARY KEY, task_id TEXT NULL REFERENCES tasks(id), '
      'reward_id TEXT NULL REFERENCES rewards(id), entry_type INTEGER NOT NULL, '
      'base_amount INTEGER NOT NULL, final_amount INTEGER NOT NULL, '
      'applied_multiplier REAL NOT NULL, created_at INTEGER NOT NULL)',
  'CREATE TABLE users (id TEXT NOT NULL PRIMARY KEY, freeze_charges INTEGER NOT NULL)',
];

class _V1User implements QueryExecutorUser {
  const _V1User();

  @override
  int get schemaVersion => 1;

  @override
  Future<void> beforeOpen(QueryExecutor executor, OpeningDetails details) async {}
}

void main() {
  test('migrates v1 logical dates to v2 text and creates the completions table', () async {
    final file = File(
      p.join(Directory.systemTemp.path, 'questify_migration_${DateTime.now().microsecondsSinceEpoch}.db'),
    );
    final setup = NativeDatabase(file);
    await setup.ensureOpen(const _V1User());
    for (final statement in _v1Schema) {
      await setup.runUpdate(statement, []);
    }
    final utcDate = DateTime.utc(2026, 11, 28);
    final epochSeconds = utcDate.millisecondsSinceEpoch ~/ 1000;
    await setup.runUpdate(
      'INSERT INTO tasks (id, title, type, base_reward, consecutive_completions, '
      'max_streak_reached, last_completed_logical_date, is_completed) '
      'VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
      ['t1', 'Old habit', 1, 10, 4, 4, epochSeconds, 0],
    );
    await setup.close();

    final db = AppDatabase.forTesting(NativeDatabase(file));
    final tasks = await db.select(db.tasks).get();
    final tables = await db.customSelect("SELECT name FROM sqlite_master WHERE type = 'table'").get();

    final local = DateTime.fromMillisecondsSinceEpoch(epochSeconds * 1000, isUtc: true).toLocal();
    final expectedDate =
        '${local.year.toString().padLeft(4, '0')}-'
        '${local.month.toString().padLeft(2, '0')}-'
        '${local.day.toString().padLeft(2, '0')}';
    expect(tasks, hasLength(1));
    expect(tasks.single.lastCompletedLogicalDate, expectedDate);
    expect(tasks.single.consecutiveCompletions, 4);
    expect(tables.map((r) => r.read<String>('name')), contains('completions'));

    await db.close();
    if (file.existsSync()) file.deleteSync();
  });

  test('paginates ledger history instead of loading every row', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final repo = LedgerRepositoryImpl(db);
    for (var i = 0; i < 5; i++) {
      await repo.addEntry(
        LedgerEntry(
          id: 'e$i',
          entryType: EntryType.taskCompletion,
          baseAmount: 10,
          finalAmount: 10,
          appliedMultiplier: 1.0,
          createdAt: DateTime.utc(2026, 11, 29, 0, 0, i),
        ),
      );
    }

    final firstPage = await repo.getHistory(limit: 2, offset: 0);
    final secondPage = await repo.getHistory(limit: 2, offset: 2);

    expect(firstPage.map((e) => e.id), ['e0', 'e1']);
    expect(secondPage.map((e) => e.id), ['e2', 'e3']);

    await db.close();
  });
}
