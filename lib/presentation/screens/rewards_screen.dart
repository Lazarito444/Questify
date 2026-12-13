import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/rewards_controller.dart';
import 'package:questify/presentation/questify_ui.dart';
import 'package:questify/presentation/screens/new_reward_screen.dart';
import 'package:questify/presentation/widgets/dashed_border.dart';
import 'package:questify/presentation/widgets/error_snackbar.dart';

/// Rewards shop screen (PNG 08): balance banner, reward tiles, add tile.
class RewardsScreen extends ConsumerWidget {
  /// Creates the Rewards screen.
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final questify = context.questify;
    final view = ref.watch(rewardsControllerProvider);
    final controller = ref.read(rewardsControllerProvider.notifier);

    return view.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('$error'),
            const SizedBox(height: 16),
            QuestifyButton(label: t.common.retry, expand: false, onPressed: () => ref.invalidate(rewardsControllerProvider)),
          ],
        ),
      ),
      data: (data) => ListView(
        padding: QuestifySpace.screen,
        children: [
          Text(t.rewards.title, style: QuestifyText.screenTitle.copyWith(color: questify.text)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: QuestifyColors.gold,
              borderRadius: QuestifyRadius.brXl,
              boxShadow: [BoxShadow(color: QuestifyColors.goldEdge, offset: Offset(0, QuestifyDepth.cta))],
            ),
            child: Row(
              children: [
                const QuestifyCoin(size: 56, withMark: true),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.rewards.youHave, style: QuestifyText.label.copyWith(color: QuestifyColors.goldInk)),
                    Text(
                      t.common.coins(count: questifyFormatInt(data.balance)),
                      style: QuestifyText.hero.copyWith(color: QuestifyColors.goldInk, fontSize: 32, height: 1.1),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          QuestifySectionHeader(t.rewards.treatYourself, trailing: t.rewards.trailing),
          const SizedBox(height: 12),
          if (data.rewards.isEmpty) ...[
            Text(t.rewards.emptyTitle, style: QuestifyText.section.copyWith(color: questify.text)),
            const SizedBox(height: 6),
            Text(t.rewards.emptyBody, style: QuestifyText.body.copyWith(color: questify.muted)),
            const SizedBox(height: 16),
          ],
          for (final row in data.rewards) ...[
            QuestifyRewardTile(
              name: row.reward.title,
              icon: row.iconPath,
              tone: row.tone,
              price: row.reward.cost,
              balance: data.balance,
              repeatable: row.reward.repeatable,
              getLabel: t.rewards.get,
              coinsLabel: row.reward.repeatable
                  ? t.common.coins(count: questifyFormatInt(row.reward.cost))
                  : '${t.common.coins(count: questifyFormatInt(row.reward.cost))} · ${t.common.oneTimeSuffix}',
              onRedeem: () async {
                final result = await controller.purchase(row.reward);
                if (result.isFailure && context.mounted) showAppError(context, result.error!);
              },
            ),
            const SizedBox(height: 12),
          ],
          DashedBorder(
            color: QuestifyColors.violetDashed,
            child: QuestifyBouncy(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const NewRewardScreen())),
              color: questify.bg,
              edgeColor: Colors.transparent,
              depth: 0,
              borderRadius: QuestifyRadius.brLg,
              child: SizedBox(
                height: 56,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const QuestifyIcon(QuestifyIcons.plus, size: 20, color: QuestifyColors.violetText, strokeWidth: 3),
                    const SizedBox(width: 8),
                    Text(t.rewards.addOwn, style: QuestifyText.label.copyWith(color: QuestifyColors.violetText)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
