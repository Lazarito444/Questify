import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

/// A purchasable reward in the in-app shop.
///
/// Rewards have a [cost] in coins and may optionally enforce a
/// cooldown before they can be purchased again. A non-repeatable goal is
/// archived ([isArchived]) after its single purchase.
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

  /// Icon library id for the tile ('' = presentation default).
  TextColumn get iconId => text().withDefault(const Constant(''))();

  /// ARGB icon colour (0 = unset, presentation picks a default tone).
  IntColumn get colorValue => integer().withDefault(const Constant(0))();

  /// ARGB icon-tile tint (0 = unset).
  IntColumn get tintValue => integer().withDefault(const Constant(0))();

  /// Whether the reward can be claimed again (true) or only once (false).
  BoolColumn get repeatable => boolean().withDefault(const Constant(true))();

  /// Whether a claimed one-time goal has left the shop.
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
}
