import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/habit_detail_controller.dart';
import 'package:questify/presentation/questify_ui.dart';
import 'package:questify/presentation/screens/new_quest_screen.dart';
import 'package:questify/presentation/widgets/confirm_completion_dialog.dart';
import 'package:questify/presentation/widgets/error_snackbar.dart';

/// Habit detail screen (PNG 07): streak hero, multiplier ladder, payout
/// equation and the last-4-weeks grid. Data comes from the controller.
class HabitDetailScreen extends ConsumerWidget {
  /// Creates the detail screen for the habit with [taskId].
  const HabitDetailScreen({super.key, required this.taskId});

  /// Habit being shown.
  final String taskId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final questify = context.questify;
    final view = ref.watch(habitDetailControllerProvider(taskId));
    final controller = ref.read(habitDetailControllerProvider(taskId).notifier);

    return view.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, _) => Scaffold(
        appBar: AppBar(
          leading: QuestifyCircleButton(icon: QuestifyIcons.back, semanticLabel: t.common.back, raised: true, onPressed: () => Navigator.of(context).pop()),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('$error'),
              const SizedBox(height: 16),
              QuestifyButton(label: t.common.retry, expand: false, onPressed: () => ref.invalidate(habitDetailControllerProvider(taskId))),
            ],
          ),
        ),
      ),
      data: (data) => Scaffold(
        body: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              decoration: const BoxDecoration(
                color: QuestifyColors.orange,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
              ),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
              child: Column(
                children: [
                  Row(
                    children: [
                      QuestifyCircleButton(icon: QuestifyIcons.back, semanticLabel: t.habitDetail.back, raised: true, onPressed: () => Navigator.of(context).pop()),
                      Expanded(
                        child: Text(
                          data.task.title,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: QuestifyText.label.copyWith(color: questify.text, fontSize: 17),
                        ),
                      ),
                      QuestifyCircleButton(
                        icon: QuestifyIcons.edit,
                        semanticLabel: t.habitDetail.editQuest,
                        raised: true,
                        onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => NewQuestScreen(editTask: data.task))),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const QuestifyFlame(size: 72, color: QuestifyColors.white, core: QuestifyColors.gold),
                  const SizedBox(height: 10),
                  Text(
                    t.habitDetail.streakDays(count: data.task.consecutiveCompletions),
                    style: QuestifyText.hero.copyWith(color: questify.text),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: const BoxDecoration(color: QuestifyColors.ink, borderRadius: QuestifyRadius.brPill),
                    child: Text(
                      data.multiplier >= 1.5 ? t.habitDetail.maxBonus : t.habitDetail.bonusActive(multiplier: _formatMultiplier(data.multiplier)),
                      style: QuestifyText.label.copyWith(color: QuestifyColors.gold),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: QuestifySpace.screen,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  QuestifyCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.habitDetail.multiplierTitle, style: QuestifyText.section.copyWith(color: questify.text, fontSize: 18)),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            for (final (i, tier) in StreakTier.ladder.indexed) ...[
                              if (i > 0)
                                Expanded(
                                  child: Container(
                                    height: 4,
                                    decoration: BoxDecoration(color: tier.flameColor, borderRadius: QuestifyRadius.brPill),
                                  ),
                                ),
                              Column(
                                children: [
                                  Container(
                                    width: 52,
                                    height: 52,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: tier.flameColor,
                                      border: Border.all(color: QuestifyColors.white, width: 3),
                                      boxShadow: const [BoxShadow(color: QuestifyColors.border, offset: Offset(0, 3))],
                                    ),
                                    child: Center(
                                      child: QuestifyFlame(size: tier.flameSize + 6, color: QuestifyColors.white),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(tier.label, style: QuestifyText.label.copyWith(color: questify.text)),
                                  Text(
                                    _dayLabel(t, i),
                                    style: QuestifyText.micro.copyWith(color: questify.muted, fontWeight: FontWeight.w700),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _equationChip(value: '${data.task.baseReward}', label: t.habitDetail.base, bg: questify.soft, fg: questify.text),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text('×', style: QuestifyText.section.copyWith(color: questify.muted)),
                      ),
                      Expanded(
                        child: _equationChip(value: _formatMultiplier(data.multiplier), label: t.habitDetail.streakWord, bg: QuestifyColors.orangeTint, fg: QuestifyColors.orangeText),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text('=', style: QuestifyText.section.copyWith(color: questify.muted)),
                      ),
                      Expanded(
                        child: _equationChip(value: '${data.payout}', label: t.habitDetail.coinsPerRun, bg: QuestifyColors.gold, fg: QuestifyColors.goldInk),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Expanded(
                        child: Text(t.habitDetail.last4Weeks, style: QuestifyText.section.copyWith(color: questify.text)),
                      ),
                      Text(
                        t.habitDetail.best(count: data.bestStreak),
                        style: QuestifyText.captionStrong.copyWith(color: questify.muted),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const _WeekdayHeader(),
                  const SizedBox(height: 8),
                  for (var week = 0; week < 4; week++) ...[
                    Row(
                      children: [
                        for (var day = 0; day < 7; day++) ...[
                          if (day > 0) const SizedBox(width: 8),
                          Expanded(
                            child: Container(
                              height: 30,
                              decoration: BoxDecoration(color: data.last28Days[week * 7 + day] ? QuestifyColors.orange : questify.soft, borderRadius: BorderRadius.circular(9)),
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (week < 3) const SizedBox(height: 8),
                  ],
                  const SizedBox(height: 24),
                  QuestifyButton(
                    label: data.doneToday ? t.habitDetail.doneTodayCoins(count: data.payout) : t.habitDetail.completeCoins(count: data.payout),
                    icon: QuestifyIcons.check,
                    variant: QuestifyButtonVariant.success,
                    onPressed: data.doneToday
                        ? null
                        : () async {
                            final confirmed = await confirmCompletion(context, taskTitle: data.task.title, coins: data.nextPayout);
                            if (!confirmed || !context.mounted) return;
                            final result = await controller.complete();
                            if (result.isFailure && context.mounted) showAppError(context, result.error!);
                          },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _dayLabel(Translations t, int tierIndex) => switch (tierIndex) {
    0 => t.habitDetail.day0,
    1 => t.habitDetail.day3,
    2 => t.habitDetail.day7,
    _ => t.habitDetail.day14,
  };

  String _formatMultiplier(double multiplier) => multiplier == multiplier.truncateToDouble() ? multiplier.toStringAsFixed(1) : '$multiplier';

  Widget _equationChip({required String value, required String label, required Color bg, required Color fg}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(color: bg, borderRadius: QuestifyRadius.brLg),
      child: Column(
        children: [
          Text(value, style: QuestifyText.number.copyWith(color: fg)),
          Text(
            label,
            style: QuestifyText.caption.copyWith(color: fg, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

/// Monday-first single-letter weekday header (localized via intl).
class _WeekdayHeader extends StatelessWidget {
  const _WeekdayHeader();

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    final locale = LocaleSettings.currentLocale.languageCode;
    // 2026-12-07 is a Monday; the narrow pattern gives M/T/W/T/F/S/S letters.
    final letters = [for (var i = 0; i < 7; i++) DateFormat('EEEEE', locale).format(DateTime(2026, 12, 7 + i))];
    return Row(
      children: [
        for (final (i, letter) in letters.indexed) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: Text(
              letter,
              textAlign: TextAlign.center,
              style: QuestifyText.microStrong.copyWith(color: questify.muted),
            ),
          ),
        ],
      ],
    );
  }
}
