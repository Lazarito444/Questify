import 'package:material_ui/material_ui.dart';

import '../theme/questify_colors.dart';
import '../theme/questify_theme.dart';
import '../theme/questify_tokens.dart';
import '../theme/questify_typography.dart';
import 'questify_button.dart';

/// Seven round day toggles (Repeat on / BYDAY). Days use [DateTime.monday]…
/// [DateTime.sunday] (1–7).
class QuestifyWeekdayPicker extends StatelessWidget {
  const QuestifyWeekdayPicker({
    super.key,
    required this.selected,
    required this.onChanged,
    this.allowEmpty = false,
    this.shortLabels = const ['M', 'T', 'W', 'T', 'F', 'S', 'S'],
    this.fullLabels = const ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'],
  });

  final Set<int> selected;
  final ValueChanged<Set<int>> onChanged;

  /// RRULE weekly needs at least one BYDAY, so empty is blocked by default.
  final bool allowEmpty;
  final List<String> shortLabels;
  final List<String> fullLabels;

  /// `{1,3,5}` → `MO,WE,FR`.
  static String toByDay(Set<int> days) => (days.toList()..sort()).map((d) => const ['MO', 'TU', 'WE', 'TH', 'FR', 'SA', 'SU'][d - 1]).join(',');

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (var d = DateTime.monday; d <= DateTime.sunday; d++)
          Builder(
            builder: (_) {
              final on = selected.contains(d);
              return QuestifyBouncy(
                onPressed: () {
                  final next = {...selected};
                  on ? next.remove(d) : next.add(d);
                  if (next.isEmpty && !allowEmpty) return;
                  onChanged(next);
                },
                semanticLabel: fullLabels[d - 1],
                toggled: on,
                color: on ? QuestifyColors.violet : questify.card,
                edgeColor: on ? QuestifyColors.violetEdge : questify.card,
                borderColor: on ? null : questify.border,
                borderWidth: on ? 0 : 2,
                depth: on ? QuestifyDepth.chip : 0,
                borderRadius: QuestifyRadius.brPill,
                child: SizedBox.square(
                  dimension: on ? kQuestifyMinTap : kQuestifyMinTap - 4,
                  child: Center(
                    child: Text(
                      shortLabels[d - 1],
                      style: QuestifyText.label.copyWith(fontSize: 15, color: on ? QuestifyColors.white : questify.muted),
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
