import 'package:material_ui/material_ui.dart';

import '../icons/questify_icons.dart';
import '../theme/questify_colors.dart';
import '../theme/questify_theme.dart';
import '../theme/questify_tokens.dart';
import 'questify_button.dart';
import 'questify_icon.dart';

enum QuestifyCheckShape { circle, rounded }

/// 44px completion toggle. Habits: green circle. Tasks: blue rounded square.
class QuestifyCheckButton extends StatelessWidget {
  const QuestifyCheckButton({
    super.key,
    required this.checked,
    required this.onChanged,
    required this.semanticLabel,
    this.shape = QuestifyCheckShape.circle,
    this.color = QuestifyColors.green,
    this.edgeColor = QuestifyColors.greenEdge,
    this.idleBorder,
  });

  /// Task variant from the Today screen.
  const QuestifyCheckButton.task({
    super.key,
    required this.checked,
    required this.onChanged,
    required this.semanticLabel,
  }) : shape = QuestifyCheckShape.rounded,
       color = QuestifyColors.blue,
       edgeColor = QuestifyColors.blueEdge,
       idleBorder = QuestifyColors.blueBorder;

  final bool checked;
  final ValueChanged<bool>? onChanged;

  /// e.g. "Morning run". Screen readers hear it with the toggled state.
  final String semanticLabel;
  final QuestifyCheckShape shape;
  final Color color;
  final Color edgeColor;
  final Color? idleBorder;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    final idle = idleBorder ?? QuestifyColors.borderStrong;
    final radius = shape == QuestifyCheckShape.circle ? QuestifyRadius.brPill : QuestifyRadius.brMd;
    return QuestifyBouncy(
      onPressed: onChanged == null ? null : () => onChanged!(!checked),
      semanticLabel: semanticLabel,
      toggled: checked,
      color: checked ? color : questify.card,
      edgeColor: checked ? edgeColor : idle,
      borderColor: checked ? null : idle,
      borderWidth: checked ? 0 : 2,
      borderRadius: radius,
      child: SizedBox.square(
        dimension: checked ? kQuestifyMinTap : kQuestifyMinTap - 4,
        child: AnimatedSwitcher(
          duration: QuestifyMotion.toggle,
          transitionBuilder: (child, a) => ScaleTransition(
            scale: CurvedAnimation(parent: a, curve: QuestifyMotion.curve),
            child: child,
          ),
          child: checked
              ? const Center(
                  key: ValueKey(true),
                  child: QuestifyIcon(QuestifyIcons.check, size: 24, color: QuestifyColors.white, strokeWidth: 3.4),
                )
              : const SizedBox.shrink(key: ValueKey(false)),
        ),
      ),
    );
  }
}
