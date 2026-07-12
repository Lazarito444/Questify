import 'package:questify/data/datasources/datasource.dart';
import 'package:questify/domain/entities/reward.dart';

/// Data source interface for [Reward] persistence.
abstract class RewardDatasource extends Datasource<Reward> {
  /// Returns rewards that are currently available (not on cooldown).
  Future<List<Reward>> getAvailable();
}
