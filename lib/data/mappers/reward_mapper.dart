import 'package:questify/data/database/app_database.dart' as db;
import 'package:questify/domain/entities/reward.dart' as domain;

/// Extension providing Drift <-> domain mapping for [domain.Reward].
extension RewardMapper on domain.Reward {
  /// Converts this domain entity to a Drift row.
  db.Reward toDrift() => db.Reward(
    id: id,
    title: title,
    cost: cost,
    cooldownSeconds: cooldownSeconds,
    nextAvailableAt: nextAvailableAt,
    iconId: iconId,
    colorValue: colorValue,
    tintValue: tintValue,
    repeatable: repeatable,
    isArchived: isArchived,
  );

  /// Converts a Drift [reward] row to a domain entity.
  static domain.Reward fromDrift(db.Reward reward) => domain.Reward(
    id: reward.id,
    title: reward.title,
    cost: reward.cost,
    cooldownSeconds: reward.cooldownSeconds,
    nextAvailableAt: reward.nextAvailableAt,
    iconId: reward.iconId,
    colorValue: reward.colorValue,
    tintValue: reward.tintValue,
    repeatable: reward.repeatable,
    isArchived: reward.isArchived,
  );
}
