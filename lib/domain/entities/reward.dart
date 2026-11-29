/// A purchasable reward that can be redeemed with coins.
class Reward {
  /// Unique identifier.
  final String id;

  /// Display title.
  final String title;

  /// Coin cost to purchase this reward.
  final int cost;

  /// Minimum seconds between purchases (null = no cooldown).
  final int? cooldownSeconds;

  /// Earliest UTC time this reward can be purchased again.
  final DateTime? nextAvailableAt;

  /// Creates a shop reward; [nextAvailableAt] gates repeat purchases.
  const Reward({
    required this.id,
    required this.title,
    required this.cost,
    this.cooldownSeconds,
    this.nextAvailableAt,
  });
}
