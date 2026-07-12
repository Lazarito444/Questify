import 'package:questify/data/datasources/reward_datasource.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/domain/repositories/reward_repository.dart';

/// Implementation of [RewardRepository] backed by a [RewardDatasource].
class RewardRepositoryImpl implements RewardRepository {
  final RewardDatasource _datasource;

  /// Creates a new [RewardRepositoryImpl] backed by [_datasource].
  RewardRepositoryImpl(this._datasource);

  @override
  Future<List<Reward>> getAll() => _datasource.getAll();

  @override
  Future<Reward?> getById(String id) => _datasource.getById(id);

  @override
  Future<void> save(Reward entity) async {
    await _datasource.update(entity);
  }

  @override
  Future<void> delete(String id) async {
    await _datasource.delete(id);
  }

  @override
  Future<List<Reward>> getAvailable() => _datasource.getAvailable();
}
