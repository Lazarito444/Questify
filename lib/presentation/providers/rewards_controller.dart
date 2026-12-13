import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/presentation/providers/icon_mapper.dart';
import 'package:questify/presentation/providers/services_provider.dart';
import 'package:questify/presentation/providers/today_controller.dart';
import 'package:questify/presentation/questify_ui.dart';

/// One reward row on the Rewards screen, icon and tone resolved.
typedef RewardRow = ({Reward reward, String iconPath, QuestifyTone tone});

/// View state for the Rewards screen.
typedef RewardsView = ({int balance, List<RewardRow> rewards});

/// Loads the shop rewards with the live balance and redeems through the service.
final rewardsControllerProvider = AsyncNotifierProvider<RewardsController, RewardsView>(RewardsController.new);

/// Rewards screen controller.
class RewardsController extends AsyncNotifier<RewardsView> {
  @override
  Future<RewardsView> build() => _load();

  /// Attempts to purchase [reward]; reloads rewards and Today on success.
  Future<Result<Reward>> purchase(Reward reward) async {
    final result = await ref.read(rewardServiceProvider).purchase(reward);
    if (result.isSuccess) {
      state = AsyncData(await _load());
      ref.invalidate(todayControllerProvider);
    }
    return result;
  }

  Future<RewardsView> _load() async {
    final rewards = await ref.read(rewardServiceProvider).getShop();
    return (
      balance: await ref.read(ledgerRepositoryProvider).getBalance(),
      rewards: [
        for (final reward in rewards) (reward: reward, iconPath: iconPathFor(reward.iconId), tone: toneFor(reward.colorValue, reward.tintValue, QuestifyTone.orange)),
      ],
    );
  }
}
