import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/domain/repositories/repository.dart';

/// Repository interface for [Reward] persistence.
abstract class RewardRepository implements Repository<Reward> {
  /// Returns rewards that are currently available for purchase.
  Future<List<Reward>> getAvailable();

  /// Atomically processes a reward purchase and its spend entry.
  ///
  /// Updates [reward] state (sets nextAvailableAt) and inserts [spend] into
  /// the ledger inside a single transaction.
  Future<void> purchaseWithSpend(Reward reward, LedgerEntry spend);
}
