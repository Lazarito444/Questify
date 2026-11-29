/// User preferences and configuration.
class UserSettings {
  /// Unique identifier.
  final String id;

  /// Remaining streak freeze charges available to the user.
  final int freezeCharges;

  /// Creates the user's settings with their remaining streak-freeze budget.
  const UserSettings({
    required this.id,
    required this.freezeCharges,
  });
}
