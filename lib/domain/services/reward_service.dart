import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/domain/repositories/ledger_repository.dart';
import 'package:questify/domain/repositories/reward_repository.dart';
import 'package:uuid/uuid.dart';

/// Pure domain service for reward operations.
///
/// Wraps [RewardRepository] and [LedgerRepository] with business logic
/// for the shop: availability filtering, balance checks, and cooldowns.
class RewardService {
  final RewardRepository _rewardRepo;
  final LedgerRepository _ledgerRepo;

  /// Wires the repositories used to validate and record a purchase.
  RewardService(this._rewardRepo, this._ledgerRepo);

  /// Returns all rewards.
  Future<List<Reward>> getAll() => _rewardRepo.getAll();

  /// Returns the reward with [id], or null if not found.
  Future<Reward?> getById(String id) => _rewardRepo.getById(id);

  /// Returns rewards that are currently available for purchase.
  Future<List<Reward>> getAvailable() => _rewardRepo.getAvailable();

  /// Persists [reward] (inserts or updates).
  Future<void> save(Reward reward) => _rewardRepo.save(reward);

  /// Deletes the reward with [id].
  Future<void> delete(String id) => _rewardRepo.delete(id);

  /// Attempts to purchase [reward].
  ///
  /// Returns [Result.failure] if the balance is insufficient or the reward
  /// is on cooldown. On success returns the updated [Reward].
  Future<Result<Reward>> purchase(Reward reward) async {
    final balance = await _ledgerRepo.getBalance();
    if (balance < reward.cost) {
      return Result.failure(
        AppError(
          code: ErrorCodes.insufficientBalance,
          params: {'need': reward.cost, 'have': balance},
        ),
      );
    }

    if (reward.nextAvailableAt != null && reward.nextAvailableAt!.isAfter(DateTime.now().toUtc())) {
      return Result.failure(
        AppError(
          code: ErrorCodes.rewardOnCooldown,
          params: {'availableAt': reward.nextAvailableAt!},
        ),
      );
    }

    final updatedReward = reward.cooldownSeconds != null
        ? Reward(
            id: reward.id,
            title: reward.title,
            cost: reward.cost,
            cooldownSeconds: reward.cooldownSeconds,
            nextAvailableAt: DateTime.now().toUtc().add(Duration(seconds: reward.cooldownSeconds!)),
          )
        : reward;

    final spend = LedgerEntry(
      id: const Uuid().v7(),
      rewardId: reward.id,
      entryType: EntryType.shopPurchase,
      baseAmount: reward.cost,
      finalAmount: -reward.cost,
      appliedMultiplier: 1.0,
      createdAt: DateTime.now().toUtc(),
    );

    await _rewardRepo.purchaseWithSpend(updatedReward, spend);
    return Result.success(updatedReward);
  }
}
