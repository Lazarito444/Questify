import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/enums/entry_type.dart';

/// Repository interface for the append-only coin ledger.
abstract class LedgerRepository {
  /// Appends a new [entry] to the ledger.
  Future<void> addEntry(LedgerEntry entry);

  /// Returns the current coin balance (sum of all final amounts).
  Future<int> getBalance();

  /// Returns a page of entries ordered by creation date ascending.
  Future<List<LedgerEntry>> getHistory({int? limit, int? offset});

  /// Returns a page of entries of [type], most recent first.
  Future<List<LedgerEntry>> getByType(EntryType type, {int? limit, int? offset});

  /// Deletes every entry. Only backup replacement may call this.
  Future<void> clearAll();
}
