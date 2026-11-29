import 'package:drift/drift.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/data/mappers/ledger_entry_mapper.dart';
import 'package:questify/data/mappers/reward_mapper.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/reward.dart' as domain;
import 'package:questify/domain/repositories/reward_repository.dart';

/// Implementation of [RewardRepository] backed by [AppDatabase].
class RewardRepositoryImpl implements RewardRepository {
  final AppDatabase _db;

  /// Binds rewards and their spend entries to the app's database.
  RewardRepositoryImpl(this._db);

  @override
  Future<List<domain.Reward>> getAll() async {
    final rows = await _db.select(_db.rewards).get();
    return rows.map(RewardMapper.fromDrift).toList();
  }

  @override
  Future<domain.Reward?> getById(String id) async {
    final row = await (_db.select(_db.rewards)..where((r) => r.id.equals(id))).getSingleOrNull();
    return row != null ? RewardMapper.fromDrift(row) : null;
  }

  @override
  Future<void> save(domain.Reward entity) async {
    await _db
        .into(_db.rewards)
        .insert(
          entity.toDrift(),
          mode: InsertMode.insertOrReplace,
        );
  }

  @override
  Future<void> delete(String id) async {
    await (_db.delete(_db.rewards)..where((r) => r.id.equals(id))).go();
  }

  @override
  Future<List<domain.Reward>> getAvailable() async {
    final all = await _db.select(_db.rewards).get();
    final now = DateTime.now().toUtc();
    return all.where((r) => r.nextAvailableAt == null || r.nextAvailableAt!.isBefore(now)).map(RewardMapper.fromDrift).toList();
  }

  @override
  Future<void> purchaseWithSpend(
    domain.Reward reward,
    LedgerEntry spend,
  ) async {
    await _db.transaction(() async {
      await _db
          .into(_db.rewards)
          .insert(
            reward.toDrift(),
            mode: InsertMode.insertOrReplace,
          );
      await _db.into(_db.ledgers).insert(spend.toDrift());
    });
  }
}
