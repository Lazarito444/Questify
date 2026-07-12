import 'package:questify/domain/entities/ledger_entry.dart';

/// Data source interface for the append-only transaction ledger.
abstract class LedgerDatasource {
  /// Returns all entries.
  Future<List<LedgerEntry>> getAll();

  /// Appends a new [entry].
  Future<void> insert(LedgerEntry entry);

  /// Returns the current coin balance (sum of all final amounts).
  Future<int> getBalance();

  /// Returns all entries ordered by creation date ascending.
  Future<List<LedgerEntry>> getHistory();
}
