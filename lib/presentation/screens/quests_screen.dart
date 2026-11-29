import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/presentation/i18n/error_message.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/calendar_controller.dart';
import 'package:questify/presentation/providers/providers.dart';
import 'package:questify/presentation/providers/quests_controller.dart';
import 'package:questify/presentation/screens/quest_form_sheet.dart';
import 'package:questify/presentation/theme/app_tokens.dart';
import 'package:questify/presentation/widgets/coin_badge.dart';
import 'package:questify/presentation/widgets/console_tabs.dart';
import 'package:questify/presentation/widgets/day_rail.dart';
import 'package:questify/presentation/widgets/empty_state.dart';
import 'package:questify/presentation/widgets/error_banner.dart';
import 'package:questify/presentation/widgets/quest_tile.dart';
import 'package:questify/presentation/widgets/screen_header.dart';

/// Daily route of quests and habits with the balance and seven-day rail.
class QuestsScreen extends ConsumerWidget {
  /// Creates the quests screen.
  const QuestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final state = ref.watch(questControllerProvider);
    final today = ref.watch(todayProvider);
    final balance = ref.watch(balanceProvider).value ?? 0;
    final freezes = ref.watch(settingsProvider).value?.freezeCharges ?? 0;
    final activeDates = ref.watch(lastSevenDaysProvider).value ?? const <String>{};

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(bottom: AppTokens.space4),
            children: [
              ScreenHeader(
                eyebrow: t.quests.eyebrow,
                title: t.quests.title,
                subtitle: t.quests.subtitle,
                trailing: CoinBadge(amount: balance),
              ),
              _BalanceStrip(balance: balance, freezes: freezes),
              const SizedBox(height: AppTokens.space4),
              DayRail(
                today: today,
                activeDates: activeDates,
                label: t.header.lastSevenDays,
                activeLabel: t.calendar.legendActive,
                inactiveLabel: t.common.none,
                onDaySelected: (date) => _openDay(ref, date),
              ),
              ConsoleTabs(
                tabs: [
                  (QuestFilter.all, t.quests.filterAll),
                  (QuestFilter.habits, t.quests.filterHabits),
                  (QuestFilter.oneTime, t.quests.filterOneTime),
                ],
                current: state.value?.filter ?? QuestFilter.all,
                onChanged: ref.read(questControllerProvider.notifier).setFilter,
              ),
              if (state.hasError)
                ErrorBanner(
                  message: errorMessage(const AppError(code: ErrorCodes.unknown)),
                  onDismiss: () => ref.invalidate(questControllerProvider),
                ),
              if (state.value?.error case final AppError error)
                ErrorBanner(
                  message: errorMessage(error),
                  onDismiss: () => ref.read(questControllerProvider.notifier).clearError(),
                ),
              if (state.isLoading)
                const Padding(
                  padding: EdgeInsets.all(AppTokens.space7),
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                _questList(
                  context,
                  ref,
                  state.value?.completedTaskIds ?? const <String>{},
                  state.value?.tasks ?? const [],
                ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppTokens.space4,
              AppTokens.space2,
              AppTokens.space4,
              AppTokens.space2,
            ),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => showQuestForm(context),
                icon: const Icon(Icons.add, size: 20),
                label: Text(t.quests.add),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _questList(
    BuildContext context,
    WidgetRef ref,
    Set<String> completedTaskIds,
    List<Task> tasks,
  ) {
    final t = context.t;
    if (tasks.isEmpty) {
      return EmptyState(
        icon: Icons.route_outlined,
        title: t.quests.emptyTitle,
        body: t.quests.emptyBody,
        actionLabel: t.quests.add,
        onAction: () => showQuestForm(context),
      );
    }

    return Column(
      children: [
        for (final task in tasks)
          Padding(
            padding: const EdgeInsets.only(bottom: AppTokens.space2),
            child: QuestTile(
              task: task,
              done: completedTaskIds.contains(task.id),
              streakLabel: t.quests.streak(n: task.consecutiveCompletions),
              bestLabel: t.quests.best(n: task.maxStreakReached),
              loggedLabel: t.quests.logged,
              completeLabel: t.quests.complete,
              typeLabel: task.type == TaskType.habit ? t.quests.habit : t.quests.oneTime,
              editLabel: t.common.edit,
              deleteLabel: t.common.delete,
              onComplete: () => ref.read(questControllerProvider.notifier).complete(task),
              onEdit: () => showQuestForm(context, existing: task),
              onDelete: () => _confirmDelete(context, ref, task),
            ),
          ),
      ],
    );
  }

  Future<void> _openDay(WidgetRef ref, String date) async {
    await ref.read(calendarControllerProvider.notifier).selectDate(date);
    ref.read(selectedTabProvider.notifier).select(2);
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref, Task task) async {
    final t = context.t;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTokens.surface,
        title: Text(t.common.delete),
        content: Text(t.quests.deleteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(t.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(t.common.delete),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(questControllerProvider.notifier).delete(task.id);
    }
  }
}

class _BalanceStrip extends StatelessWidget {
  final int balance;
  final int freezes;

  const _BalanceStrip({required this.balance, required this.freezes});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppTokens.space4),
      padding: const EdgeInsets.all(AppTokens.space4),
      decoration: const BoxDecoration(
        color: AppTokens.surface,
        border: Border(
          left: BorderSide(color: AppTokens.brass, width: 4),
          top: BorderSide(color: AppTokens.line),
          right: BorderSide(color: AppTokens.line),
          bottom: BorderSide(color: AppTokens.line),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.header.balance,
                  style: theme.textTheme.labelSmall?.copyWith(color: AppTokens.inkSoft),
                ),
                const SizedBox(height: AppTokens.space1),
                Text(
                  '$balance',
                  style: theme.textTheme.displayLarge?.copyWith(
                    color: AppTokens.ink,
                    fontSize: 36,
                    fontFamily: AppTokens.monoFont,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTokens.space3,
              vertical: AppTokens.space2,
            ),
            decoration: const BoxDecoration(
              border: Border(left: BorderSide(color: AppTokens.line)),
            ),
            child: Column(
              children: [
                const Icon(Icons.ac_unit, color: AppTokens.cobalt, size: 18),
                const SizedBox(height: 2),
                Text(
                  '$freezes',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: AppTokens.ink,
                    fontFamily: AppTokens.monoFont,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                Text(
                  t.header.freezes,
                  style: theme.textTheme.labelSmall?.copyWith(fontSize: 8),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
