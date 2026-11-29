import 'package:drift/drift.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/data/mappers/ledger_entry_mapper.dart';
import 'package:questify/data/mappers/reward_mapper.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/reward.dart' as domain;
import 'package:questify/domain/repositories/reward_repository.dart';

/// Implementation of [RewardRepository] backed by [AppDatabase].
class RewardRepositoryImpl implements RewardRepository {
  final AppDatabase _db;

  /// Binds rewards and their spend entries to the app's database.
  RewardRepositoryImpl(this._db);

  @override
  Future<List<domain.Reward>> getAll({int? limit, int? offset}) async {
    final query = _db.select(_db.rewards);
    if (limit != null) query.limit(limit, offset: offset);
    final rows = await query.get();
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
  Future<Result<int>> purchaseWithSpend(
    domain.Reward reward,
    LedgerEntry spend,
  ) async {
    return _db.transaction(() async {
      final row = await _db.customSelect('SELECT COALESCE(SUM(final_amount), 0) AS balance FROM ledgers').getSingle();
      final balance = row.read<int>('balance');
      if (balance < reward.cost) {
        return Result<int>.failure(
          AppError(
            code: ErrorCodes.insufficientBalance,
            params: {'need': reward.cost, 'have': balance},
          ),
        );
      }

      await _db
          .into(_db.rewards)
          .insert(
            reward.toDrift(),
            mode: InsertMode.insertOrReplace,
          );
      await _db.into(_db.ledgers).insert(spend.toDrift());
      return Result<int>.success(balance - reward.cost);
    });
  }
}
