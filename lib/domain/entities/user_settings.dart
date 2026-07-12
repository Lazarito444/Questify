/// User preferences and configuration.
class UserSettings {
  /// Unique identifier.
  final String id;

  /// Remaining streak freeze charges available to the user.
  final int freezeCharges;

  const UserSettings({
    required this.id,
    required this.freezeCharges,
  });
}
