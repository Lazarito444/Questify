import 'package:questify/data/datasources/ledger_datasource.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/repositories/ledger_repository.dart';

/// Implementation of [LedgerRepository] backed by a [LedgerDatasource].
class LedgerRepositoryImpl implements LedgerRepository {
  final LedgerDatasource _datasource;

  /// Creates a new [LedgerRepositoryImpl] backed by [_datasource].
  LedgerRepositoryImpl(this._datasource);

  @override
  Future<void> addEntry(LedgerEntry entry) async {
    await _datasource.insert(entry);
  }

  @override
  Future<int> getBalance() => _datasource.getBalance();

  @override
  Future<List<LedgerEntry>> getHistory() => _datasource.getHistory();
}
