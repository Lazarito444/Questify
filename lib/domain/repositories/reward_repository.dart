import 'package:questify/domain/entities/reward.dart';
import 'package:questify/domain/repositories/repository.dart';

/// Repository interface for [Reward] persistence.
abstract class RewardRepository implements Repository<Reward> {
  /// Returns rewards that are currently available for purchase.
  Future<List<Reward>> getAvailable();
}
