import 'package:material_ui/material_ui.dart';

import '../logic/streak.dart';
import '../theme/questify_colors.dart';
import '../theme/questify_tokens.dart';
import '../theme/questify_typography.dart';

/// "Streak bonus: what this habit pays" — four bars, coins per tier.
class QuestifyMultiplierLadder extends StatelessWidget {
  const QuestifyMultiplierLadder({super.key, required this.baseReward, this.height = 124, this.title, this.labels});

  final int baseReward;
  final double height;

  /// Localized heading; defaults to the canvas English.
  final String? title;

  /// Localized bar labels (4); defaults to the canvas English.
  final List<String>? labels;

  static const _barColors = [Color(0xFFFFD3B0), Color(0xFFFFB27A), Color(0xFFFF923F), QuestifyColors.orange];
  static const _barFractions = [0.27, 0.37, 0.48, 0.61];
  static const _defaultLabels = ['Start', '3 in a row', '7 in a row', '14+'];

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final muted = dark ? QuestifyColors.darkMuted : QuestifyColors.muted;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(color: dark ? const Color(0xFF2A1E14) : QuestifyColors.orangeSoft, borderRadius: const BorderRadius.all(Radius.circular(20))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title ?? 'Streak bonus: what this habit pays', style: QuestifyText.label),
          const SizedBox(height: 10),
          SizedBox(
            height: height,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < StreakTier.ladder.length; i++) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(
                    child: Semantics(
                      label: '${(labels ?? _defaultLabels)[i]}: ${StreakTier.reward(baseReward, StreakTier.ladder[i].minStreak)} coins, ${StreakTier.ladder[i].label}',
                      excludeSemantics: true,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${StreakTier.reward(baseReward, StreakTier.ladder[i].minStreak)}',
                            style: QuestifyText.label.copyWith(color: dark ? const Color(0xFFFFB27A) : QuestifyColors.orangeText),
                          ),
                          const SizedBox(height: 4),
                          TweenAnimationBuilder<double>(
                            tween: Tween(end: height * _barFractions[i]),
                            duration: QuestifyMotion.page,
                            curve: QuestifyMotion.curve,
                            builder: (_, h, __) => Container(
                              height: h,
                              decoration: BoxDecoration(
                                color: _barColors[i],
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(10), bottom: Radius.circular(4)),
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            (labels ?? _defaultLabels)[i],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: QuestifyText.micro.copyWith(color: muted),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
