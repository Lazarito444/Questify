import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/today_controller.dart';
import 'package:questify/presentation/questify_ui.dart';
import 'package:questify/presentation/screens/habit_detail_screen.dart';
import 'package:questify/presentation/screens/new_quest_screen.dart';
import 'package:questify/presentation/screens/settings_screen.dart';
import 'package:questify/presentation/widgets/confirm_completion_dialog.dart';
import 'package:questify/presentation/widgets/error_snackbar.dart';

/// Today screen (PNG 06): progress card, due habits and one-time tasks.
/// Every mutation goes through [TodayController]; this widget only renders.
class TodayScreen extends ConsumerWidget {
  /// Creates the Today screen.
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final questify = context.questify;
    final view = ref.watch(todayControllerProvider);
    final controller = ref.read(todayControllerProvider.notifier);

    return view.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('$error'),
            const SizedBox(height: 16),
            QuestifyButton(label: t.common.retry, expand: false, onPressed: () => ref.invalidate(todayControllerProvider)),
          ],
        ),
      ),
      data: (data) => ListView(
        padding: QuestifySpace.screen,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(t.today.title, style: QuestifyText.screenTitle.copyWith(color: questify.text)),
                ),
              ),
              Semantics(
                label: t.today.bestStreak(count: data.bestStreak),
                child: Container(
                  height: 36,
                  padding: const EdgeInsets.only(left: 8, right: 12),
                  decoration: const BoxDecoration(color: QuestifyColors.flameChip, borderRadius: QuestifyRadius.brPill),
                  child: Row(
                    children: [
                      const QuestifyFlame(size: 20),
                      const SizedBox(width: 4),
                      Text('${data.bestStreak}', style: QuestifyText.buttonSm.copyWith(color: QuestifyColors.flameChipText)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              QuestifyCoinChip(amount: data.balance),
              const SizedBox(width: 8),
              QuestifyCircleButton(
                icon: QuestifyIcons.settings,
                semanticLabel: t.today.settings,
                onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const SettingsScreen())),
              ),
            ],
          ),
          const SizedBox(height: 16),
          QuestifyDailyProgressCard(
            done: data.doneCount,
            total: data.totalCount,
            earnedToday: data.earnedToday,
            headline: _headline(t, data),
            earnedLabel: t.today.earnedToday(count: data.earnedToday),
          ),
          if (data.totalCount == 0) ...[
            const SizedBox(height: 24),
            Text(t.today.emptyTitle, style: QuestifyText.section.copyWith(color: questify.text)),
            const SizedBox(height: 6),
            Text(t.today.emptyBody, style: QuestifyText.body.copyWith(color: questify.muted)),
            const SizedBox(height: 16),
            QuestifyButton(
              label: t.today.addFirst,
              expand: false,
              onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const NewQuestScreen())),
            ),
          ],
          if (data.habits.isNotEmpty) ...[
            QuestifySectionHeader(t.today.habits, trailing: t.today.habitsTrailing),
            const SizedBox(height: 10),
            for (final habit in data.habits) ...[
              QuestifyHabitCard(
                title: habit.task.title,
                icon: habit.iconPath,
                tone: habit.tone,
                streak: habit.task.consecutiveCompletions,
                baseReward: habit.task.baseReward,
                done: habit.doneToday,
                onChanged: (_) async {
                  if (habit.doneToday) return;
                  final confirmed = await confirmCompletion(context, taskTitle: habit.task.title, coins: controller.previewPayout(habit.task));
                  if (!confirmed || !context.mounted) return;
                  final result = await controller.complete(habit.task);
                  if (result.isFailure && context.mounted) showAppError(context, result.error!);
                },
                onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => HabitDetailScreen(taskId: habit.task.id))),
              ),
              const SizedBox(height: 10),
            ],
          ],
          if (data.oneTimeTasks.isNotEmpty) ...[
            const SizedBox(height: 6),
            QuestifySectionHeader(t.today.oneTime, trailing: t.today.oneTimeTrailing),
            const SizedBox(height: 10),
            for (final row in data.oneTimeTasks) ...[
              QuestifyTaskTile(
                title: row.task.title,
                subtitle: _oneTimeSubtitle(t, row),
                reward: row.task.baseReward,
                done: row.doneToday,
                onChanged: (_) async {
                  if (row.doneToday) return;
                  final confirmed = await confirmCompletion(context, taskTitle: row.task.title, coins: controller.previewPayout(row.task));
                  if (!confirmed || !context.mounted) return;
                  final result = await controller.complete(row.task);
                  if (result.isFailure && context.mounted) showAppError(context, result.error!);
                },
              ),
              const SizedBox(height: 10),
            ],
          ],
        ],
      ),
    );
  }

  String _headline(Translations t, TodayView data) {
    if (data.totalCount > 0 && data.doneCount == data.totalCount) return t.today.allDone;
    if (data.doneCount == 0) return t.today.getGoing;
    return t.today.leftToGo(count: data.totalCount - data.doneCount);
  }

  String _oneTimeSubtitle(Translations t, OneTimeRow row) {
    if (row.doneToday) return t.today.doneToday;
    final due = row.task.dueLogicalDate;
    if (due.isEmpty) return t.today.noDueDate;
    final parsed = DateTime.tryParse('${due}T00:00:00');
    if (parsed == null) return t.today.noDueDate;
    return t.today.due(date: DateFormat.yMMMd(LocaleSettings.currentLocale.languageCode).format(parsed));
  }
}
