import 'package:drift/drift.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/data/datasources/ledger_datasource.dart';
import 'package:questify/data/mappers/ledger_entry_mapper.dart';
import 'package:questify/domain/entities/ledger_entry.dart';

/// Drift-backed implementation of [LedgerDatasource].
class LedgerLocalDatasource extends LedgerDatasource {
  final AppDatabase _db;

  /// Creates a new [LedgerLocalDatasource] backed by [_db].
  LedgerLocalDatasource(this._db);

  @override
  Future<List<LedgerEntry>> getAll() async {
    final rows = await _db.select(_db.ledgers).get();
    return rows.map(LedgerEntryMapper.fromDrift).toList();
  }

  @override
  Future<void> insert(LedgerEntry entry) async {
    await _db.into(_db.ledgers).insert(entry.toDrift());
  }

  @override
  Future<int> getBalance() async {
    final result = await _db.customSelect(
      'SELECT COALESCE(SUM(final_amount), 0) AS balance FROM ledgers',
    ).getSingle();
    return result.read<int>('balance');
  }

  @override
  Future<List<LedgerEntry>> getHistory() async {
    final rows = await (_db.select(_db.ledgers)
      ..orderBy([(l) => OrderingTerm(expression: l.createdAt)])).get();
    return rows.map(LedgerEntryMapper.fromDrift).toList();
  }
}
