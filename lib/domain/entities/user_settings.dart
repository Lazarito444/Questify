/// User preferences and configuration.
class UserSettings {
  /// Unique identifier.
  final String id;

  /// Remaining streak freeze charges available to the user.
  final int freezeCharges;

  /// Theme preference: 'light', 'dark' or 'system'.
  final String themeMode;

  /// Locale language code (e.g. 'en', 'es').
  final String localeCode;

  /// Whether the onboarding flow has been finished or skipped.
  final bool onboardingCompleted;

  /// UTC instant of the most recent backup export, if any.
  final DateTime? lastExportedAt;

  /// Creates the user's settings with their remaining streak-freeze budget.
  const UserSettings({
    required this.id,
    required this.freezeCharges,
    this.themeMode = 'system',
    this.localeCode = 'en',
    this.onboardingCompleted = false,
    this.lastExportedAt,
  });

  /// Serializes the settings for backups.
  Map<String, dynamic> toJson() => {
    'id': id,
    'freezeCharges': freezeCharges,
    'themeMode': themeMode,
    'localeCode': localeCode,
    'onboardingCompleted': onboardingCompleted,
    'lastExportedAt': lastExportedAt?.toUtc().toIso8601String(),
  };

  /// Restores settings written by [toJson].
  factory UserSettings.fromJson(Map<String, dynamic> json) => UserSettings(
    id: json['id'] as String,
    freezeCharges: (json['freezeCharges'] as num?)?.toInt() ?? 0,
    themeMode: json['themeMode'] as String? ?? 'system',
    localeCode: json['localeCode'] as String? ?? 'en',
    onboardingCompleted: json['onboardingCompleted'] as bool? ?? false,
    lastExportedAt: json['lastExportedAt'] is String ? DateTime.tryParse(json['lastExportedAt'] as String) : null,
  );

  /// Returns a copy with the given fields replaced.
  UserSettings copyWith({
    int? freezeCharges,
    String? themeMode,
    String? localeCode,
    bool? onboardingCompleted,
    DateTime? lastExportedAt,
  }) => UserSettings(
    id: id,
    freezeCharges: freezeCharges ?? this.freezeCharges,
    themeMode: themeMode ?? this.themeMode,
    localeCode: localeCode ?? this.localeCode,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    lastExportedAt: lastExportedAt ?? this.lastExportedAt,
  );
}
