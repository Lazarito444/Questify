import 'package:material_ui/material_ui.dart';

import '../theme/questify_colors.dart';
import '../theme/questify_theme.dart';
import '../theme/questify_tokens.dart';
import '../theme/questify_typography.dart';
import 'questify_button.dart';

/// Big selectable card (Habit vs One-time task, Treat vs Goal, Theme).
class QuestifyOptionCard extends StatelessWidget {
  const QuestifyOptionCard({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.leading,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    return QuestifyBouncy(
      onPressed: onTap,
      selected: selected,
      color: selected ? questify.selected : questify.card,
      edgeColor: selected ? QuestifyColors.violet : questify.border,
      borderColor: selected ? QuestifyColors.violet : questify.border,
      borderWidth: selected ? 3 : 2,
      borderRadius: const BorderRadius.all(Radius.circular(16)),
      padding: EdgeInsets.all(selected ? 11 : 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[leading!, const SizedBox(height: 6)],
          Text(
            title,
            style: QuestifyText.label.copyWith(fontSize: 15, color: questify.text, fontWeight: selected ? FontWeight.w900 : FontWeight.w800),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: QuestifyText.micro.copyWith(fontWeight: FontWeight.w700, color: questify.muted),
            ),
          ],
        ],
      ),
    );
  }
}

/// Radio row (Ends: Never / On date / After N times).
class QuestifyRadioRow extends StatelessWidget {
  const QuestifyRadioRow({super.key, required this.label, required this.selected, required this.onTap, this.trailing});

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    return Row(
      children: [
        Expanded(
          child: QuestifyBouncy(
            onPressed: onTap,
            selected: selected,
            color: questify.card,
            edgeColor: questify.card,
            borderColor: questify.border,
            borderWidth: 2,
            depth: 0,
            borderRadius: QuestifyRadius.brMd,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: SizedBox(
              height: 44,
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: QuestifyMotion.toggle,
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: selected ? QuestifyColors.violet : const Color(0xFFB9B5CC), width: selected ? 7 : 2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      label,
                      style: QuestifyText.label.copyWith(fontSize: 15, fontWeight: FontWeight.w800, color: questify.text),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 8), trailing!],
      ],
    );
  }
}
