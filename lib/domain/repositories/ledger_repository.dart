import 'package:questify/domain/entities/ledger_entry.dart';

/// Repository interface for the append-only coin ledger.
abstract class LedgerRepository {
  /// Appends a new [entry] to the ledger.
  Future<void> addEntry(LedgerEntry entry);

  /// Returns the current coin balance (sum of all final amounts).
  Future<int> getBalance();

  /// Returns all entries ordered by creation date ascending.
  Future<List<LedgerEntry>> getHistory();
}
