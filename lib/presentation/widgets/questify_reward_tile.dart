import 'package:material_ui/material_ui.dart';

import '../icons/questify_icons.dart';
import '../logic/format.dart';
import '../theme/questify_colors.dart';
import '../theme/questify_theme.dart';
import '../theme/questify_tokens.dart';
import '../theme/questify_typography.dart';
import 'questify_button.dart';
import 'questify_habit_card.dart';
import 'questify_icon.dart';

/// Reward row on the Rewards screen. Locks itself with a progress bar when
/// [balance] is below [price].
class QuestifyRewardTile extends StatelessWidget {
  const QuestifyRewardTile({
    super.key,
    required this.name,
    required this.icon,
    required this.tone,
    required this.price,
    required this.balance,
    required this.onRedeem,
    this.repeatable = true,
    this.getLabel,
    this.coinsLabel,
  });

  final String name;
  final String icon;
  final QuestifyTone tone;
  final int price;
  final int balance;
  final VoidCallback? onRedeem;
  final bool repeatable;

  /// Localized "Get" button label; defaults to English.
  final String? getLabel;

  /// Localized price label (e.g. "50 coins"); defaults to English.
  final String? coinsLabel;

  bool get affordable => balance >= price;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    final priceText = questifyFormatInt(price);
    return QuestifyCard(
      child: Row(
        children: [
          QuestifyIconTile(icon: icon, tone: tone, size: 48, iconSize: 26),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  style: QuestifyText.cardTitle.copyWith(color: questify.text),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                if (affordable)
                  Text(
                    coinsLabel ?? '$priceText coins${repeatable ? '' : ' · one-time'}',
                    style: QuestifyText.label.copyWith(color: QuestifyColors.goldText),
                  )
                else
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: QuestifyRadius.brPill,
                          child: LinearProgressIndicator(
                            value: (balance / price).clamp(0.04, 1).toDouble(),
                            minHeight: 10,
                            color: QuestifyColors.gold,
                            backgroundColor: questify.soft,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(priceText, style: QuestifyText.microStrong.copyWith(color: questify.muted)),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          if (affordable)
            QuestifyButton(
              label: getLabel ?? 'Get',
              onPressed: onRedeem,
              size: QuestifyButtonSize.small,
              expand: false,
            )
          else
            Semantics(
              label: '$name locked: need ${questifyFormatInt(price - balance)} more coins',
              excludeSemantics: true,
              child: Container(
                width: 56,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: questify.soft, borderRadius: QuestifyRadius.brMd),
                child: QuestifyIcon(QuestifyIcons.lock, size: 20, color: questify.muted, strokeWidth: 2.4),
              ),
            ),
        ],
      ),
    );
  }
}
