import 'package:material_ui/material_ui.dart';

import '../theme/questify_colors.dart';
import '../theme/questify_tokens.dart';

/// Onboarding progress: active dot stretches into a 24px pill.
class QuestifyPageDots extends StatelessWidget {
  const QuestifyPageDots({super.key, required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Step ${index + 1} of $count',
    excludeSemantics: true,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          AnimatedContainer(
            duration: QuestifyMotion.page,
            curve: Curves.easeOutCubic,
            width: i == index ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == index ? QuestifyColors.violet : QuestifyColors.borderStrong,
              borderRadius: QuestifyRadius.brPill,
            ),
          ),
        ],
      ],
    ),
  );
}
