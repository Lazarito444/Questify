import 'package:material_ui/material_ui.dart';

import '../icons/questify_icons.dart';
import '../logic/streak.dart';
import '../theme/questify_colors.dart';
import '../theme/questify_tokens.dart';
import 'questify_icon.dart';

/// Flame glyph, optionally with the gold core used on hero placements.
class QuestifyFlame extends StatelessWidget {
  const QuestifyFlame({super.key, this.size = 20, this.color = QuestifyColors.orange, this.core});

  final double size;
  final Color color;

  /// Inner flame colour (e.g. [QuestifyColors.gold]); null = single colour.
  final Color? core;

  @override
  Widget build(BuildContext context) {
    final outer = QuestifyIcon(QuestifyIcons.flame, size: size, color: color, fill: true);
    if (core == null) return outer;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        children: [
          outer,
          QuestifyIcon(QuestifyIcons.flameCore, size: size, color: core, fill: true),
        ],
      ),
    );
  }
}

/// "🔥 16d · ×1.5" chip on habit rows. Colour and flame size follow the tier.
class QuestifyStreakChip extends StatelessWidget {
  const QuestifyStreakChip({super.key, required this.streak});

  final int streak;

  @override
  Widget build(BuildContext context) {
    final tier = StreakTier.forStreak(streak);
    return Semantics(
      label: '$streak ${streak == 1 ? 'day' : 'days'} streak, ${tier.label} multiplier',
      excludeSemantics: true,
      child: Container(
        height: 22,
        padding: const EdgeInsets.only(left: 4, right: 7),
        decoration: BoxDecoration(color: tier.chipBg, borderRadius: QuestifyRadius.brPill),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            QuestifyFlame(size: tier.flameSize, color: tier.flameColor),
            const SizedBox(width: 2),
            Text(
              '${streak}d · ${tier.label}',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: tier.chipFg),
            ),
          ],
        ),
      ),
    );
  }
}
