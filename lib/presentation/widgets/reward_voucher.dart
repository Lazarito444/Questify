import 'package:material_ui/material_ui.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/presentation/theme/app_tokens.dart';

/// A reward presented as a perforated exchange voucher.
class RewardVoucher extends StatelessWidget {
  /// Reward to display.
  final Reward reward;

  /// Localized cost text.
  final String costLabel;

  /// Cooldown text, or null when the reward is ready.
  final String? cooldownLabel;

  /// Localized redeem label.
  final String buyLabel;

  /// Localized hint shown when the balance is short.
  final String needMoreLabel;

  /// Amount still needed, or zero when affordable.
  final int missingCoins;

  /// Edit menu label.
  final String editLabel;

  /// Delete menu label.
  final String deleteLabel;

  /// Called when the voucher is redeemed.
  final VoidCallback onBuy;

  /// Called when edit is chosen.
  final VoidCallback onEdit;

  /// Called when delete is chosen.
  final VoidCallback onDelete;

  /// Creates a reward voucher.
  const RewardVoucher({
    super.key,
    required this.reward,
    required this.costLabel,
    required this.cooldownLabel,
    required this.buyLabel,
    required this.needMoreLabel,
    required this.missingCoins,
    required this.editLabel,
    required this.deleteLabel,
    required this.onBuy,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final waiting = cooldownLabel != null;

    return Container(
      decoration: const BoxDecoration(
        color: AppTokens.surface,
        border: Border(
          bottom: BorderSide(color: AppTokens.line),
          left: BorderSide(color: AppTokens.line),
          right: BorderSide(color: AppTokens.line),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(AppTokens.space4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(reward.title, style: theme.textTheme.titleMedium),
                      ),
                      PopupMenuButton<String>(
                        padding: EdgeInsets.zero,
                        tooltip: MaterialLocalizations.of(context).moreButtonTooltip,
                        onSelected: (value) {
                          if (value == 'edit') onEdit();
                          if (value == 'delete') onDelete();
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(value: 'edit', child: Text(editLabel)),
                          PopupMenuItem(value: 'delete', child: Text(deleteLabel)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTokens.space2),
                  Row(
                    children: [
                      Icon(
                        waiting ? Icons.schedule : Icons.check_circle_outline,
                        size: 14,
                        color: waiting ? AppTokens.inkSoft : AppTokens.moss,
                      ),
                      const SizedBox(width: AppTokens.space1),
                      Expanded(
                        child: Text(
                          cooldownLabel ?? costLabel,
                          style: theme.textTheme.labelSmall,
                        ),
                      ),
                    ],
                  ),
                  if (!waiting && missingCoins > 0) ...[
                    const SizedBox(height: AppTokens.space1),
                    Text(
                      needMoreLabel,
                      style: theme.textTheme.labelSmall?.copyWith(color: AppTokens.rust),
                    ),
                  ],
                  const SizedBox(height: AppTokens.space4),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: waiting ? null : onBuy,
                      child: Text(buyLabel),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            width: 2,
            child: CustomPaint(painter: _PerforationPainter()),
          ),
          Container(
            width: 72,
            color: AppTokens.brass,
            child: Center(
              child: Text(
                '${reward.cost}',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontFamily: AppTokens.monoFont,
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PerforationPainter extends CustomPainter {
  /// Creates a perforation painter.
  const _PerforationPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTokens.line
      ..strokeWidth = 2;
    for (var y = 6.0; y < size.height; y += 12) {
      canvas.drawLine(Offset(0, y), Offset(0, y + 5), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
