import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

/// Singleton settings row for the current user.
///
/// Stores preferences such as available streak freeze charges.
class Users extends Table {
  /// Primary key, a UUID v7 string (auto-generated on insert).
  TextColumn get id => text().clientDefault(() => const Uuid().v7())();

  @override
  Set<Column> get primaryKey => {id};

  /// Number of streak freeze charges available to the user.
  IntColumn get freezeCharges => integer()();
}
