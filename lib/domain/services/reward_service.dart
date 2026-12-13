import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/domain/ports/id_generator.dart';
import 'package:questify/domain/repositories/reward_repository.dart';

/// Pure domain service for reward operations.
///
/// Owns the cooldown and balance rules; the repository only performs the
/// atomic conditional write.
class RewardService {
  final RewardRepository _rewardRepo;
  final IdGenerator _ids;

  /// Wires the repository and identifier port used by reward operations.
  RewardService(this._rewardRepo, this._ids);

  /// Returns a page of all rewards.
  Future<List<Reward>> getAll({int? limit, int? offset}) => _rewardRepo.getAll(limit: limit, offset: offset);

  /// Returns the reward with [id], or null if not found.
  Future<Reward?> getById(String id) => _rewardRepo.getById(id);

  /// Returns rewards still in the shop (archived goals are excluded).
  Future<List<Reward>> getShop() async {
    final rewards = await _rewardRepo.getAll();
    return rewards.where((r) => !r.isArchived).toList();
  }

  /// Returns rewards whose cooldown has elapsed at the time of the call.
  Future<List<Reward>> getAvailable() async {
    final now = DateTime.now().toUtc();
    final rewards = await _rewardRepo.getAll();
    return rewards.where((r) => !r.isArchived && !isOnCooldown(r, now: now)).toList();
  }

  /// Reports whether [reward] is still inside its cooldown window.
  bool isOnCooldown(Reward reward, {DateTime? now}) {
    final availableAt = reward.nextAvailableAt;
    if (availableAt == null) return false;
    return availableAt.isAfter(now ?? DateTime.now().toUtc());
  }

  /// Persists [reward] after enforcing a positive cost.
  Future<Result<Reward>> save(Reward reward) async {
    if (reward.cost <= 0) {
      return Result.failure(const AppError(code: ErrorCodes.invalidRewardCost));
    }
    await _rewardRepo.save(reward);
    return Result.success(reward);
  }

  /// Deletes the reward with [id].
  Future<void> delete(String id) => _rewardRepo.delete(id);

  /// Attempts to purchase [reward].
  ///
  /// Returns [Result.failure] if the reward is on cooldown or the balance is
  /// insufficient at the moment of the write. On success returns the reward
  /// with its next availability updated.
  Future<Result<Reward>> purchase(Reward reward) async {
    final now = DateTime.now().toUtc();
    if (isOnCooldown(reward, now: now)) {
      return Result.failure(
        AppError(
          code: ErrorCodes.rewardOnCooldown,
          params: {'availableAt': reward.nextAvailableAt!},
        ),
      );
    }

    final updatedReward = Reward(
      id: reward.id,
      title: reward.title,
      cost: reward.cost,
      cooldownSeconds: reward.cooldownSeconds,
      nextAvailableAt: reward.cooldownSeconds != null ? now.add(Duration(seconds: reward.cooldownSeconds!)) : reward.nextAvailableAt,
      iconId: reward.iconId,
      colorValue: reward.colorValue,
      tintValue: reward.tintValue,
      repeatable: reward.repeatable,
      // A goal leaves the shop once claimed; a treat stays available.
      isArchived: reward.repeatable ? reward.isArchived : true,
    );

    final spend = LedgerEntry(
      id: _ids.generate(),
      rewardId: reward.id,
      entryType: EntryType.shopPurchase,
      baseAmount: reward.cost,
      finalAmount: -reward.cost,
      appliedMultiplier: 1.0,
      createdAt: now,
    );

    final result = await _rewardRepo.purchaseWithSpend(updatedReward, spend);
    if (result.isFailure) {
      return Result.failure(result.error!);
    }
    return Result.success(updatedReward);
  }
}
