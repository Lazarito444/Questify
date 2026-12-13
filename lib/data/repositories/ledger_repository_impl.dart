import 'package:drift/drift.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/data/mappers/ledger_entry_mapper.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/domain/repositories/ledger_repository.dart';

/// Implementation of [LedgerRepository] backed by [AppDatabase].
class LedgerRepositoryImpl implements LedgerRepository {
  final AppDatabase _db;

  /// Binds the ledger to the app's database so appends and balance reads share a source.
  LedgerRepositoryImpl(this._db);

  @override
  Future<void> addEntry(LedgerEntry entry) async {
    await _db.into(_db.ledgers).insert(entry.toDrift());
  }

  @override
  Future<int> getBalance() async {
    final result = await _db
        .customSelect(
          'SELECT COALESCE(SUM(final_amount), 0) AS balance FROM ledgers',
        )
        .getSingle();
    return result.read<int>('balance');
  }

  @override
  Future<List<LedgerEntry>> getHistory({int? limit, int? offset}) async {
    final query = _db.select(_db.ledgers)..orderBy([(l) => OrderingTerm.asc(l.createdAt)]);
    if (limit != null) query.limit(limit, offset: offset);
    final rows = await query.get();
    return rows.map(LedgerEntryMapper.fromDrift).toList();
  }

  @override
  Future<void> clearAll() async {
    await _db.delete(_db.ledgers).go();
  }

  @override
  Future<List<LedgerEntry>> getByType(EntryType type, {int? limit, int? offset}) async {
    final query = _db.select(_db.ledgers)
      ..where((l) => l.entryType.equals(type.index))
      ..orderBy([(l) => OrderingTerm.desc(l.createdAt)]);
    if (limit != null) query.limit(limit, offset: offset);
    final rows = await query.get();
    return rows.map(LedgerEntryMapper.fromDrift).toList();
  }
}
