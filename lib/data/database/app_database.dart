import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:questify/data/database/converters.dart';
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
/// Manages all application tables and provides access to generated
/// query methods. Schema version 1.
@DriftDatabase(
  tables: [Tasks, Rewards, Ledgers, Users],
)
class AppDatabase extends _$AppDatabase {
  /// Creates the database using the default local SQLite connection.
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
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
