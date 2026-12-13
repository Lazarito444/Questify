import 'package:material_ui/material_ui.dart';

import '../theme/questify_colors.dart';
import '../theme/questify_theme.dart';
import '../theme/questify_tokens.dart';
import '../theme/questify_typography.dart';
import 'questify_button.dart';
import 'questify_icon.dart';

class QuestifySegment<T> {
  const QuestifySegment(this.value, this.label, {this.icon});
  final T value;
  final String label;
  final String? icon;
}

/// Pill segmented control (Frequency, Import mode, Quest type…).
class QuestifySegmented<T> extends StatelessWidget {
  const QuestifySegmented({
    super.key,
    required this.segments,
    required this.selected,
    required this.onChanged,
    this.semanticLabel,
  });

  final List<QuestifySegment<T>> segments;
  final T selected;
  final ValueChanged<T> onChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    return Semantics(
      label: semanticLabel,
      container: true,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(color: questify.soft, borderRadius: QuestifyRadius.brLg),
        child: Row(
          children: [
            for (final (i, s) in segments.indexed) ...[
              if (i > 0) const SizedBox(width: 4),
              Expanded(
                child: QuestifyBouncy(
                  onPressed: () => onChanged(s.value),
                  selected: s.value == selected,
                  color: s.value == selected ? questify.card : questify.soft,
                  edgeColor: s.value == selected ? questify.border : questify.soft,
                  depth: s.value == selected ? 2 : 0,
                  borderRadius: QuestifyRadius.brMd,
                  child: SizedBox(
                    height: kQuestifyMinTap,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (s.icon != null) ...[
                          QuestifyIcon(s.icon!, size: 18, color: s.value == selected ? questify.accentText : questify.muted),
                          const SizedBox(width: 6),
                        ],
                        Flexible(
                          child: Text(
                            s.label,
                            overflow: TextOverflow.ellipsis,
                            style: QuestifyText.label.copyWith(
                              color: s.value == selected ? questify.accentText : questify.muted,
                              fontWeight: s.value == selected ? FontWeight.w900 : FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Wrapping choice chips (repeat presets, due dates). Violet when selected.
class QuestifyChoiceChips<T> extends StatelessWidget {
  const QuestifyChoiceChips({super.key, required this.options, required this.selected, required this.onChanged});

  final List<QuestifySegment<T>> options;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final o in options)
          QuestifyBouncy(
            onPressed: () => onChanged(o.value),
            selected: o.value == selected,
            color: o.value == selected ? QuestifyColors.violet : questify.card,
            edgeColor: o.value == selected ? QuestifyColors.violetEdge : questify.border,
            borderColor: o.value == selected ? null : questify.border,
            borderWidth: o.value == selected ? 0 : 2,
            depth: QuestifyDepth.chip,
            borderRadius: QuestifyRadius.brMd,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              height: o.value == selected ? kQuestifyMinTap : kQuestifyMinTap - 4,
              child: Center(
                widthFactor: 1,
                child: Text(
                  o.label,
                  style: QuestifyText.label.copyWith(color: o.value == selected ? QuestifyColors.white : questify.text),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
