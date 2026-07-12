import 'package:questify/data/database/app_database.dart' as db;
import 'package:questify/domain/entities/ledger_entry.dart' as domain;

/// Extension providing Drift↔domain mapping for [domain.LedgerEntry].
extension LedgerEntryMapper on domain.LedgerEntry {
  /// Converts this domain entity to a Drift row.
  db.Ledger toDrift() => db.Ledger(
    id: id,
    taskId: taskId,
    rewardId: rewardId,
    entryType: entryType,
    baseAmount: baseAmount,
    finalAmount: finalAmount,
    appliedMultiplier: appliedMultiplier,
    createdAt: createdAt,
  );

  /// Converts a Drift [ledger] row to a domain entity.
  static domain.LedgerEntry fromDrift(db.Ledger ledger) => domain.LedgerEntry(
    id: ledger.id,
    taskId: ledger.taskId,
    rewardId: ledger.rewardId,
    entryType: ledger.entryType,
    baseAmount: ledger.baseAmount,
    finalAmount: ledger.finalAmount,
    appliedMultiplier: ledger.appliedMultiplier,
    createdAt: ledger.createdAt,
  );
}
