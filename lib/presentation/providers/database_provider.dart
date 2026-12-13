import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/data/database/app_database.dart';

/// The app's Drift database singleton; closed when the scope is disposed.
final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});
