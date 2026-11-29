import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/calendar_controller.dart';
import 'package:questify/presentation/providers/providers.dart';
import 'package:questify/presentation/theme/app_tokens.dart';
import 'package:questify/presentation/widgets/month_grid.dart';
import 'package:questify/presentation/widgets/screen_header.dart';

/// Completion history laid out as a month grid and a selected-day panel.
class CalendarScreen extends ConsumerWidget {
  /// Creates the calendar screen.
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final state = ref.watch(calendarControllerProvider);
    final locale = Localizations.localeOf(context).languageCode;
    final today = ref.watch(todayProvider);
    final controller = ref.read(calendarControllerProvider.notifier);
    final weekday = DateFormat.E(locale);
    final monday = DateTime.utc(2024, 1, 1);
    final weekdayLabels = [
      for (var i = 0; i < 7; i++) weekday.format(monday.add(Duration(days: i))).substring(0, 1).toUpperCase(),
    ];

    return ListView(
      padding: const EdgeInsets.only(bottom: AppTokens.space7),
      children: [
        ScreenHeader(
          eyebrow: t.calendar.eyebrow,
          title: t.calendar.title,
          subtitle: t.calendar.subtitle,
        ),
        if (state.isLoading)
          const Padding(
            padding: EdgeInsets.all(AppTokens.space7),
            child: Center(child: CircularProgressIndicator()),
          )
        else
          _content(context, state.value, weekdayLabels, locale, today, controller),
      ],
    );
  }

  Widget _content(
    BuildContext context,
    CalendarViewState? value,
    List<String> weekdayLabels,
    String locale,
    String today,
    CalendarController controller,
  ) {
    final t = context.t;
    final data =
        value ??
        CalendarViewState(
          month: DateTime(DateTime.now().year, DateTime.now().month),
        );
    final monthLabel = DateFormat.MMMM(locale).format(data.month);
    final yearLabel = DateFormat.y(locale).format(data.month);

    return Column(
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => controller.shiftMonth(-1),
              icon: const Icon(Icons.chevron_left),
              tooltip: MaterialLocalizations.of(context).previousMonthTooltip,
            ),
            Expanded(
              child: Text(
                t.calendar.monthYear(month: monthLabel, year: yearLabel),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            IconButton(
              onPressed: () => controller.shiftMonth(1),
              icon: const Icon(Icons.chevron_right),
              tooltip: MaterialLocalizations.of(context).nextMonthTooltip,
            ),
          ],
        ),
        MonthGrid(
          month: data.month,
          activeDates: data.activeDates,
          selectedDate: data.selectedDate,
          today: today,
          weekdayLabels: weekdayLabels,
          onDaySelected: controller.selectDate,
        ),
        const SizedBox(height: AppTokens.space5),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTokens.space5),
          child: Row(
            children: [
              Container(width: 10, height: 10, color: AppTokens.moss),
              const SizedBox(width: AppTokens.space2),
              Text(t.calendar.legendActive, style: Theme.of(context).textTheme.labelMedium),
              const Spacer(),
              Text(
                t.calendar.completions(n: data.selectedEntries.length),
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTokens.space2),
        if (data.selectedEntries.isEmpty)
          Padding(
            padding: const EdgeInsets.all(AppTokens.space6),
            child: Text(
              t.calendar.emptyDay,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          )
        else
          for (final entry in data.selectedEntries)
            Container(
              margin: const EdgeInsets.fromLTRB(
                AppTokens.space4,
                AppTokens.space1,
                AppTokens.space4,
                0,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppTokens.space4,
                vertical: AppTokens.space3,
              ),
              decoration: BoxDecoration(
                color: AppTokens.surface,
                border: Border.all(color: AppTokens.line),
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check, size: 16, color: AppTokens.moss),
                  const SizedBox(width: AppTokens.space3),
                  Expanded(
                    child: Text(entry.title, style: Theme.of(context).textTheme.titleMedium),
                  ),
                  Text(
                    DateFormat.Hm(locale).format(entry.completedAt.toLocal()),
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontFamily: AppTokens.monoFont,
                    ),
                  ),
                ],
              ),
            ),
      ],
    );
  }
}
