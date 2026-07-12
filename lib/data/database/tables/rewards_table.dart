import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

/// A purchasable reward in the in-app shop.
///
/// Rewards have a [cost] in coins and may optionally enforce a
/// cooldown before they can be purchased again.
class Rewards extends Table {
  /// Primary key, a UUID v7 string (auto-generated on insert).
  TextColumn get id => text().clientDefault(() => const Uuid().v7())();

  @override
  Set<Column> get primaryKey => {id};

  /// Human-readable title of the reward.
  TextColumn get title => text()();

  /// Coin cost to purchase this reward.
  IntColumn get cost => integer()();

  /// Minimum seconds that must elapse between purchases (null = no cooldown).
  IntColumn get cooldownSeconds => integer().nullable()();

  /// The earliest time the reward can be purchased again.
  DateTimeColumn get nextAvailableAt => dateTime().nullable()();
}
