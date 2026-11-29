import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/presentation/i18n/error_message.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/providers.dart';
import 'package:questify/presentation/providers/rewards_controller.dart';
import 'package:questify/presentation/screens/reward_form_sheet.dart';
import 'package:questify/presentation/theme/app_tokens.dart';
import 'package:questify/presentation/widgets/coin_badge.dart';
import 'package:questify/presentation/widgets/empty_state.dart';
import 'package:questify/presentation/widgets/error_banner.dart';
import 'package:questify/presentation/widgets/reward_voucher.dart';
import 'package:questify/presentation/widgets/screen_header.dart';

/// Exchange screen where coins are redeemed for chosen rewards.
class RewardsScreen extends ConsumerWidget {
  /// Creates the rewards screen.
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final state = ref.watch(rewardControllerProvider);
    final balance = ref.watch(balanceProvider).value ?? 0;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(bottom: AppTokens.space4),
            children: [
              ScreenHeader(
                eyebrow: t.rewards.eyebrow,
                title: t.rewards.title,
                subtitle: t.rewards.subtitle,
                trailing: CoinBadge(amount: balance),
              ),
              if (state.hasError)
                ErrorBanner(
                  message: errorMessage(const AppError(code: ErrorCodes.unknown)),
                  onDismiss: () => ref.invalidate(rewardControllerProvider),
                ),
              if (state.value?.error case final AppError error)
                ErrorBanner(
                  message: errorMessage(error),
                  onDismiss: () => ref.read(rewardControllerProvider.notifier).clearError(),
                ),
              if (state.isLoading)
                const Padding(
                  padding: EdgeInsets.all(AppTokens.space7),
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                _rewardList(context, ref, state.value?.rows ?? const []),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppTokens.space4,
              AppTokens.space2,
              AppTokens.space4,
              AppTokens.space2,
            ),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => showRewardForm(context),
                icon: const Icon(Icons.add, size: 20),
                label: Text(t.rewards.add),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _rewardList(BuildContext context, WidgetRef ref, List<RewardRow> rows) {
    final t = context.t;
    if (rows.isEmpty) {
      return EmptyState(
        icon: Icons.card_giftcard_outlined,
        title: t.rewards.emptyTitle,
        body: t.rewards.emptyBody,
        actionLabel: t.rewards.add,
        onAction: () => showRewardForm(context),
      );
    }

    final locale = Localizations.localeOf(context).languageCode;
    return Column(
      children: [
        for (final row in rows) ...[
          RewardVoucher(
            reward: row.reward,
            costLabel: t.rewards.cost(n: row.reward.cost),
            cooldownLabel: row.availableAt == null
                ? null
                : t.rewards.readyAt(
                    date: DateFormat.yMMMd(locale).add_jm().format(row.availableAt!.toLocal()),
                  ),
            buyLabel: t.rewards.buy,
            needMoreLabel: t.rewards.needMore(n: row.missingCoins),
            missingCoins: row.missingCoins,
            editLabel: t.common.edit,
            deleteLabel: t.common.delete,
            onBuy: () => ref.read(rewardControllerProvider.notifier).purchase(row.reward),
            onEdit: () => showRewardForm(context, existing: row.reward),
            onDelete: () => _confirmDelete(context, ref, row.reward),
          ),
          const SizedBox(height: AppTokens.space2),
        ],
      ],
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref, Reward reward) async {
    final t = context.t;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTokens.surface,
        title: Text(t.common.delete),
        content: Text(t.rewards.deleteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(t.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(t.common.delete),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(rewardControllerProvider.notifier).delete(reward.id);
    }
  }
}
