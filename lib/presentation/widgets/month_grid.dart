import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/theme/app_tokens.dart';

/// Month grid that marks active days with a stamped square.
class MonthGrid extends StatelessWidget {
  /// First day of the displayed month.
  final DateTime month;

  /// Logical dates with completions.
  final Set<String> activeDates;

  /// Currently selected logical date.
  final String? selectedDate;

  /// Today's logical date.
  final String today;

  /// One label per weekday, Monday first.
  final List<String> weekdayLabels;

  /// Called with the logical date of a tapped day.
  final ValueChanged<String> onDaySelected;

  /// Creates a month grid.
  const MonthGrid({
    super.key,
    required this.month,
    required this.activeDates,
    required this.selectedDate,
    required this.today,
    required this.weekdayLabels,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    final formatter = DateFormat('yyyy-MM-dd');
    final leading = DateTime(month.year, month.month).weekday - 1;
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final cells = <int?>[
      ...List<int?>.filled(leading, null),
      ...List<int?>.generate(daysInMonth, (index) => index + 1),
    ];
    while (cells.length % 7 != 0) {
      cells.add(null);
    }

    bool isDate(int? cell, String? target) {
      if (cell == null || target == null) return false;
      return formatter.format(DateTime(month.year, month.month, cell)) == target;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppTokens.space4),
      child: Container(
        decoration: const BoxDecoration(
          color: AppTokens.surface,
          border: Border(
            left: BorderSide(color: AppTokens.line),
            right: BorderSide(color: AppTokens.line),
            bottom: BorderSide(color: AppTokens.line),
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                for (final label in weekdayLabels)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: AppTokens.space3),
                      child: Text(
                        label,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ),
                  ),
              ],
            ),
            const Divider(height: 1),
            for (var week = 0; week < cells.length ~/ 7; week++)
              Row(
                children: [
                  for (var column = 0; column < 7; column++)
                    Expanded(
                      child: _DayCell(
                        day: cells[week * 7 + column],
                        month: month,
                        activeDates: activeDates,
                        isSelected: isDate(cells[week * 7 + column], selectedDate),
                        isToday: isDate(cells[week * 7 + column], today),
                        onSelected: onDaySelected,
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  final int? day;
  final DateTime month;
  final Set<String> activeDates;
  final bool isSelected;
  final bool isToday;
  final ValueChanged<String> onSelected;

  const _DayCell({
    required this.day,
    required this.month,
    required this.activeDates,
    required this.isSelected,
    required this.isToday,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final currentDay = day;
    if (currentDay == null) return const SizedBox(height: 48);

    final date = DateFormat('yyyy-MM-dd').format(DateTime(month.year, month.month, currentDay));
    final isActive = activeDates.contains(date);

    return Semantics(
      button: true,
      label: date,
      child: InkWell(
        onTap: () => onSelected(date),
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: isActive ? AppTokens.moss.withValues(alpha: 0.18) : Colors.transparent,
            border: isSelected
                ? Border.all(color: AppTokens.cobalt, width: 2)
                : isToday
                ? const Border(bottom: BorderSide(color: AppTokens.brass, width: 3))
                : null,
          ),
          child: Center(
            child: Text(
              '$currentDay',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontFamily: AppTokens.monoFont,
                color: isSelected ? AppTokens.cobalt : AppTokens.ink,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
