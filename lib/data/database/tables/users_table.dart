import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

/// Singleton settings row for the current user.
///
/// Stores streak freeze charges plus the preferences the Settings screen
/// edits: theme mode, locale, onboarding state and last backup export.
class Users extends Table {
  /// Primary key, a UUID v7 string (auto-generated on insert).
  TextColumn get id => text().clientDefault(() => const Uuid().v7())();

  @override
  Set<Column> get primaryKey => {id};

  /// Number of streak freeze charges available to the user.
  IntColumn get freezeCharges => integer()();

  /// Theme preference: 'light', 'dark' or 'system'.
  TextColumn get themeMode => text().withDefault(const Constant('system'))();

  /// Locale language code (e.g. 'en', 'es').
  TextColumn get localeCode => text().withDefault(const Constant('en'))();

  /// Whether onboarding has been finished or skipped.
  BoolColumn get onboardingCompleted => boolean().withDefault(const Constant(false))();

  /// UTC instant of the most recent backup export (null = never).
  DateTimeColumn get lastExportedAt => dateTime().nullable()();
}
