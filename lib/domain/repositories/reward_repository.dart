import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/domain/repositories/repository.dart';

/// Repository interface for [Reward] persistence.
abstract class RewardRepository implements Repository<Reward> {
  /// Atomically persists a reward and its spend only when the balance allows it.
  ///
  /// Returns the balance after the purchase, or a failure carrying the
  /// insufficient-balance error and the observed balance.
  Future<Result<int>> purchaseWithSpend(Reward reward, LedgerEntry spend);
}
