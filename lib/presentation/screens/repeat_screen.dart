import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/domain/common/logical_date.dart';
import 'package:questify/domain/entities/task_schedule.dart';
import 'package:questify/domain/enums/repeat_frequency.dart';
import 'package:questify/domain/enums/schedule_end.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/repeat_controller.dart';
import 'package:questify/presentation/questify_ui.dart';

/// Repeat editor (PNG 10): frequency × interval × weekdays × ends.
/// Returns the edited [TaskSchedule] via [Navigator.pop]; all edits go
/// through [RepeatController].
class RepeatScreen extends ConsumerWidget {
  /// Creates the Repeat editor seeded with [initialSchedule].
  const RepeatScreen({super.key, required this.initialSchedule});

  /// Schedule the editor starts from.
  final TaskSchedule initialSchedule;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final questify = context.questify;
    final schedule = ref.watch(repeatControllerProvider(initialSchedule));
    final controller = ref.read(repeatControllerProvider(initialSchedule).notifier);
    final summary = controller.describe(t);
    final locale = LocaleSettings.currentLocale.languageCode;

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: QuestifyCircleButton(icon: QuestifyIcons.back, semanticLabel: t.repeat.back, onPressed: () => Navigator.of(context).pop()),
        ),
        title: Text(t.repeat.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: QuestifyButton(label: t.repeat.done, size: QuestifyButtonSize.small, expand: false, onPressed: () => Navigator.of(context).pop(schedule)),
          ),
        ],
      ),
      body: ListView(
        padding: QuestifySpace.screen,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: const BoxDecoration(
              color: QuestifyColors.violet,
              borderRadius: QuestifyRadius.brXl,
              boxShadow: [BoxShadow(color: QuestifyColors.violetEdge, offset: Offset(0, QuestifyDepth.cta))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(summary.title, style: QuestifyText.section.copyWith(color: QuestifyColors.white, height: 1.25)),
                if (summary.nextLine.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    summary.nextLine,
                    style: QuestifyText.caption.copyWith(color: QuestifyColors.violetOnDark, fontWeight: FontWeight.w700),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(t.repeat.frequency, style: QuestifyText.section.copyWith(color: questify.text, fontSize: 18)),
          const SizedBox(height: 10),
          QuestifySegmented<RepeatFrequency>(
            semanticLabel: t.repeat.frequency,
            segments: [
              QuestifySegment(RepeatFrequency.daily, t.repeat.daily),
              QuestifySegment(RepeatFrequency.weekly, t.repeat.weekly),
              QuestifySegment(RepeatFrequency.monthly, t.repeat.monthly),
              QuestifySegment(RepeatFrequency.yearly, t.repeat.yearly),
            ],
            selected: schedule.frequency,
            onChanged: controller.setFrequency,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(t.repeat.every, style: QuestifyText.label.copyWith(color: questify.text)),
              ),
              QuestifyStepper(
                valueLabel: controller.intervalLabel(t),
                decrementLabel: t.repeat.decreaseInterval,
                incrementLabel: t.repeat.increaseInterval,
                onDecrement: schedule.interval > 1 ? controller.decrementInterval : null,
                onIncrement: schedule.interval < 99 ? controller.incrementInterval : null,
              ),
            ],
          ),
          if (schedule.frequency == RepeatFrequency.weekly) ...[
            const SizedBox(height: 20),
            Text(t.repeat.onTheseDays, style: QuestifyText.section.copyWith(color: questify.text, fontSize: 18)),
            const SizedBox(height: 10),
            QuestifyWeekdayPicker(
              selected: schedule.weekdays,
              onChanged: controller.setWeekdays,
              shortLabels: [for (var i = 0; i < 7; i++) DateFormat('EEEEE', locale).format(DateTime(2026, 12, 7 + i))],
              fullLabels: [for (var i = 0; i < 7; i++) DateFormat('EEEE', locale).format(DateTime(2026, 12, 7 + i))],
            ),
          ],
          const SizedBox(height: 20),
          Text(t.repeat.ends, style: QuestifyText.section.copyWith(color: questify.text, fontSize: 18)),
          const SizedBox(height: 10),
          QuestifyRadioRow(label: t.repeat.never, selected: schedule.end == ScheduleEnd.never, onTap: controller.setEndNever),
          const SizedBox(height: 10),
          QuestifyRadioRow(
            label: t.repeat.onDate(date: _formatDate(schedule.end == ScheduleEnd.until && schedule.endDate.isNotEmpty ? schedule.endDate : LogicalDate.today(), locale)),
            selected: schedule.end == ScheduleEnd.until,
            onTap: () async {
              final picked = await _pickDate(context, _asDate(schedule.endDate.isNotEmpty ? schedule.endDate : LogicalDate.today()));
              if (picked != null) controller.setEndUntil(LogicalDate.of(picked));
            },
          ),
          const SizedBox(height: 10),
          QuestifyRadioRow(
            label: t.repeat.afterTimes(count: schedule.endCount ?? 1),
            selected: schedule.end == ScheduleEnd.count,
            onTap: () => controller.setEndCount(schedule.endCount ?? 1),
            trailing: QuestifyStepper(
              valueLabel: '${schedule.endCount ?? 1}×',
              minValueWidth: 76,
              decrementLabel: t.repeat.decreaseCount,
              incrementLabel: t.repeat.increaseCount,
              onDecrement: (schedule.endCount ?? 1) > 1 ? controller.decrementCount : null,
              onIncrement: controller.incrementCount,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(color: QuestifyColors.orangeSoft, borderRadius: QuestifyRadius.brLg),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const QuestifyFlame(size: 22, color: QuestifyColors.orangeEdge),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(t.repeat.note, style: QuestifyText.label.copyWith(color: questify.text, height: 1.35)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String logicalDate, String locale) {
    final parsed = LogicalDate.parse(logicalDate);
    if (parsed == null) return logicalDate;
    return DateFormat.yMMMd(locale).format(DateTime(parsed.year, parsed.month, parsed.day));
  }

  DateTime _asDate(String logicalDate) {
    final parsed = LogicalDate.parse(logicalDate);
    return parsed == null ? DateTime.now() : DateTime(parsed.year, parsed.month, parsed.day);
  }

  Future<DateTime?> _pickDate(BuildContext context, DateTime initial) => showDatePicker(
    context: context,
    initialDate: initial,
    firstDate: DateTime(2020),
    lastDate: DateTime(2100),
  );
}
