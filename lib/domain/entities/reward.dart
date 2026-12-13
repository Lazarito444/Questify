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

  /// Icon library id shown on the tile.
  final String iconId;

  /// ARGB icon colour; presentation turns it into a Color. 0 = unset.
  final int colorValue;

  /// ARGB icon-tile tint; presentation turns it into a Color. 0 = unset.
  final int tintValue;

  /// Whether the reward can be claimed again (treat) or only once (goal).
  final bool repeatable;

  /// Whether a one-time goal has been claimed and left the shop.
  final bool isArchived;

  /// Creates a shop reward; [nextAvailableAt] gates repeat purchases.
  const Reward({
    required this.id,
    required this.title,
    required this.cost,
    this.cooldownSeconds,
    this.nextAvailableAt,
    this.iconId = '',
    this.colorValue = 0,
    this.tintValue = 0,
    this.repeatable = true,
    this.isArchived = false,
  });

  /// Serializes the reward for backups.
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'cost': cost,
    'cooldownSeconds': cooldownSeconds,
    'nextAvailableAt': nextAvailableAt?.toUtc().toIso8601String(),
    'iconId': iconId,
    'colorValue': colorValue,
    'tintValue': tintValue,
    'repeatable': repeatable,
    'isArchived': isArchived,
  };

  /// Restores a reward written by [toJson].
  factory Reward.fromJson(Map<String, dynamic> json) => Reward(
    id: json['id'] as String,
    title: json['title'] as String? ?? '',
    cost: (json['cost'] as num?)?.toInt() ?? 0,
    cooldownSeconds: (json['cooldownSeconds'] as num?)?.toInt(),
    nextAvailableAt: json['nextAvailableAt'] is String ? DateTime.tryParse(json['nextAvailableAt'] as String) : null,
    iconId: json['iconId'] as String? ?? '',
    colorValue: (json['colorValue'] as num?)?.toInt() ?? 0,
    tintValue: (json['tintValue'] as num?)?.toInt() ?? 0,
    repeatable: json['repeatable'] as bool? ?? true,
    isArchived: json['isArchived'] as bool? ?? false,
  );
}
