import 'package:drift/drift.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/data/datasources/reward_datasource.dart';
import 'package:questify/data/mappers/reward_mapper.dart';
import 'package:questify/domain/entities/reward.dart' as domain;

/// Drift-backed implementation of [RewardDatasource].
class RewardLocalDatasource extends RewardDatasource {
  final AppDatabase _db;

  /// Creates a new [RewardLocalDatasource] backed by [_db].
  RewardLocalDatasource(this._db);

  @override
  Future<List<domain.Reward>> getAll() async {
    final rows = await _db.select(_db.rewards).get();
    return rows.map(RewardMapper.fromDrift).toList();
  }

  @override
  Future<domain.Reward?> getById(String id) async {
    final row = await (_db.select(_db.rewards)..where((r) => r.id.equals(id)))
        .getSingleOrNull();
    return row != null ? RewardMapper.fromDrift(row) : null;
  }

  @override
  Future<void> insert(domain.Reward entry) async {
    await _db.into(_db.rewards).insert(entry.toDrift());
  }

  @override
  Future<void> update(domain.Reward entry) async {
    await _db.into(_db.rewards).insert(entry.toDrift(), mode: InsertMode.insertOrReplace);
  }

  @override
  Future<void> delete(String id) async {
    await (_db.delete(_db.rewards)..where((r) => r.id.equals(id))).go();
  }

  @override
  Future<List<domain.Reward>> getAvailable() async {
    final all = await _db.select(_db.rewards).get();
    final now = DateTime.now().toUtc();
    return all
        .where((r) => r.nextAvailableAt == null || r.nextAvailableAt!.isBefore(now))
        .map(RewardMapper.fromDrift)
        .toList();
  }
}
