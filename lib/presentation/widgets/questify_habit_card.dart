import 'package:material_ui/material_ui.dart';

import '../logic/streak.dart';
import '../theme/questify_colors.dart';
import '../theme/questify_theme.dart';
import '../theme/questify_tokens.dart';
import '../theme/questify_typography.dart';
import 'questify_check_button.dart';
import 'questify_coin.dart';
import 'questify_flame.dart';
import 'questify_icon.dart';

/// Rounded square icon tile (habit / reward / onboarding).
class QuestifyIconTile extends StatelessWidget {
  const QuestifyIconTile({super.key, required this.icon, required this.tone, this.size = 44, this.iconSize = 24});

  final String icon;
  final QuestifyTone tone;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(color: tone.tint, borderRadius: BorderRadius.circular(size * 0.32)),
    child: QuestifyIcon(icon, size: iconSize, color: tone.color, strokeWidth: 2.4),
  );
}

/// Shared card chrome: white, 2px border, 3px hard ledge, radius 18.
class QuestifyCard extends StatelessWidget {
  const QuestifyCard({super.key, required this.child, this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 10)});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    return Container(
      margin: const EdgeInsets.only(bottom: QuestifyDepth.card),
      padding: padding,
      decoration: BoxDecoration(
        color: questify.card,
        borderRadius: QuestifyRadius.brLg,
        border: Border.all(color: questify.border, width: 2),
        boxShadow: [BoxShadow(color: questify.border, offset: const Offset(0, QuestifyDepth.card))],
      ),
      child: child,
    );
  }
}

/// Habit row on Today: icon tile · name · streak chip + reward · check.
class QuestifyHabitCard extends StatelessWidget {
  const QuestifyHabitCard({
    super.key,
    required this.title,
    required this.icon,
    required this.tone,
    required this.streak,
    required this.baseReward,
    required this.done,
    required this.onChanged,
    this.onTap,
  });

  final String title;
  final String icon;
  final QuestifyTone tone;
  final int streak;
  final int baseReward;
  final bool done;
  final ValueChanged<bool>? onChanged;

  /// Opens habit detail.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    final reward = StreakTier.reward(baseReward, streak);
    return QuestifyCard(
      child: Row(
        children: [
          QuestifyIconTile(icon: icon, tone: tone),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: onTap,
              behavior: HitTestBehavior.opaque,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: QuestifyText.cardTitle.copyWith(color: questify.text),
                  ),
                  const SizedBox(height: 3),
                  Wrap(
                    spacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      QuestifyStreakChip(streak: streak),
                      QuestifyCoinChip(amount: reward, style: QuestifyCoinChipStyle.inline, signed: true),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          QuestifyCheckButton(checked: done, onChanged: onChanged, semanticLabel: title),
        ],
      ),
    );
  }
}
