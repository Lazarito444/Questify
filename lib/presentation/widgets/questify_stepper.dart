import 'package:material_ui/material_ui.dart';

import '../icons/questify_icons.dart';
import '../theme/questify_colors.dart';
import '../theme/questify_theme.dart';
import '../theme/questify_tokens.dart';
import '../theme/questify_typography.dart';
import 'questify_button.dart';
import 'questify_coin.dart';
import 'questify_icon.dart';

/// − value + stepper. With [coin] the value sits in the gold coin pill
/// (reward / price); otherwise it is plain text ("2 weeks").
class QuestifyStepper extends StatelessWidget {
  const QuestifyStepper({
    super.key,
    required this.valueLabel,
    required this.onDecrement,
    required this.onIncrement,
    this.coin = false,
    this.minValueWidth = 92,
    this.decrementLabel = 'Decrease',
    this.incrementLabel = 'Increase',
    this.onValueTap,
    this.valueSemanticLabel,
  });

  final String valueLabel;
  final VoidCallback? onDecrement;
  final VoidCallback? onIncrement;
  final bool coin;
  final double minValueWidth;
  final String decrementLabel;
  final String incrementLabel;

  /// Optional type-to-enter affordance: makes the value itself tappable.
  final VoidCallback? onValueTap;

  /// Accessibility label for the tappable value.
  final String? valueSemanticLabel;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    Widget btn(String icon, VoidCallback? onTap, String label) => QuestifyBouncy(
      onPressed: onTap,
      semanticLabel: label,
      color: questify.card,
      edgeColor: questify.border,
      borderColor: questify.border,
      borderWidth: 2,
      depth: QuestifyDepth.chip,
      borderRadius: QuestifyRadius.brMd,
      child: SizedBox.square(
        dimension: kQuestifyMinTap - 4,
        child: Center(child: QuestifyIcon(icon, size: 18, color: onTap == null ? questify.muted : questify.text, strokeWidth: 3.2)),
      ),
    );

    final value = coin
        ? Container(
            constraints: BoxConstraints(minWidth: minValueWidth),
            height: kQuestifyMinTap,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            margin: const EdgeInsets.only(bottom: QuestifyDepth.chip),
            decoration: const BoxDecoration(
              color: QuestifyColors.gold,
              borderRadius: QuestifyRadius.brPill,
              boxShadow: [BoxShadow(color: QuestifyColors.goldEdge, offset: Offset(0, QuestifyDepth.chip))],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const QuestifyCoin(size: 20),
                const SizedBox(width: 6),
                Text(valueLabel, style: QuestifyText.number.copyWith(color: QuestifyColors.goldInk)),
              ],
            ),
          )
        : ConstrainedBox(
            constraints: BoxConstraints(minWidth: minValueWidth),
            child: Text(
              valueLabel,
              textAlign: TextAlign.center,
              style: QuestifyText.section.copyWith(color: questify.text),
            ),
          );

    final tappableValue = onValueTap == null
        ? value
        : QuestifyBouncy(
            onPressed: onValueTap,
            semanticLabel: valueSemanticLabel,
            color: Colors.transparent,
            edgeColor: Colors.transparent,
            depth: 0,
            borderRadius: QuestifyRadius.brPill,
            child: value,
          );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        btn(QuestifyIcons.minus, onDecrement, decrementLabel),
        const SizedBox(width: 10),
        Semantics(liveRegion: onValueTap == null, child: tappableValue),
        const SizedBox(width: 10),
        btn(QuestifyIcons.plus, onIncrement, incrementLabel),
      ],
    );
  }
}
