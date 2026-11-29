import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/theme/app_tokens.dart';

/// The signature strip: seven punched stations showing recent completion days.
class DayRail extends StatelessWidget {
  /// Today's logical date (`YYYY-MM-DD`).
  final String today;

  /// Logical dates in this window that have completions.
  final Set<String> activeDates;

  /// Uppercase label for the strip.
  final String label;

  /// Called with the logical date of a tapped station.
  final ValueChanged<String> onDaySelected;

  /// Accessible label for an active station.
  final String activeLabel;

  /// Accessible label for an inactive station.
  final String inactiveLabel;

  /// Creates a day rail.
  const DayRail({
    super.key,
    required this.today,
    required this.activeDates,
    required this.label,
    required this.onDaySelected,
    required this.activeLabel,
    required this.inactiveLabel,
  });

  @override
  Widget build(BuildContext context) {
    final formatter = DateFormat('yyyy-MM-dd');
    final weekday = DateFormat.E(Localizations.localeOf(context).languageCode);
    final anchor = DateTime.parse('${today}T00:00:00');
    final days = [for (var i = 6; i >= 0; i--) anchor.subtract(Duration(days: i))];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTokens.space5),
          child: Row(
            children: [
              Container(width: 14, height: 3, color: AppTokens.brass),
              const SizedBox(width: AppTokens.space2),
              Text(label, style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
        ),
        const SizedBox(height: AppTokens.space2),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: AppTokens.space4),
          padding: const EdgeInsets.symmetric(vertical: AppTokens.space3),
          decoration: BoxDecoration(
            color: AppTokens.slot,
            border: const Border(
              top: BorderSide(color: AppTokens.line),
              bottom: BorderSide(color: AppTokens.line),
            ),
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
          ),
          child: Stack(
            children: [
              const Positioned(
                left: 30,
                right: 30,
                top: 19,
                child: SizedBox(height: 3, child: ColoredBox(color: AppTokens.line)),
              ),
              Row(
                children: [
                  for (final day in days)
                    Expanded(
                      child: _Station(
                        date: formatter.format(day),
                        weekdayLabel: weekday.format(day).substring(0, 1).toUpperCase(),
                        isActive: activeDates.contains(formatter.format(day)),
                        isToday: formatter.format(day) == today,
                        onTap: onDaySelected,
                        activeLabel: activeLabel,
                        inactiveLabel: inactiveLabel,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Station extends StatelessWidget {
  final String date;
  final String weekdayLabel;
  final bool isActive;
  final bool isToday;
  final ValueChanged<String> onTap;
  final String activeLabel;
  final String inactiveLabel;

  const _Station({
    required this.date,
    required this.weekdayLabel,
    required this.isActive,
    required this.isToday,
    required this.onTap,
    required this.activeLabel,
    required this.inactiveLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$date, ${isActive ? activeLabel : inactiveLabel}',
      child: SizedBox(
        width: 44,
        height: 62,
        child: InkWell(
          onTap: () => onTap(date),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 9),
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: isActive ? AppTokens.moss : AppTokens.surface,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isToday ? AppTokens.brass : AppTokens.line,
                    width: isToday ? 3 : 1.5,
                  ),
                ),
                child: isActive ? const Icon(Icons.check, size: 14, color: AppTokens.surface) : null,
              ),
              const SizedBox(height: AppTokens.space2),
              Text(
                weekdayLabel,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 10,
                  color: isToday ? AppTokens.cobalt : AppTokens.inkSoft,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
