import 'package:material_ui/material_ui.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/presentation/theme/app_tokens.dart';
import 'package:questify/presentation/widgets/coin_badge.dart';

/// One quest row: a numbered route entry with a rubber-stamp completion.
class QuestTile extends StatelessWidget {
  /// Quest to display.
  final Task task;

  /// Whether the quest is already logged for the selected day.
  final bool done;

  /// Localized streak text for habits.
  final String streakLabel;

  /// Localized best-streak text for habits.
  final String bestLabel;

  /// Localized "logged" marker.
  final String loggedLabel;

  /// Accessible label for the completion control.
  final String completeLabel;

  /// Localized task type name.
  final String typeLabel;

  /// Edit menu label.
  final String editLabel;

  /// Delete menu label.
  final String deleteLabel;

  /// Called when the completion seal is tapped.
  final VoidCallback onComplete;

  /// Called when edit is chosen.
  final VoidCallback onEdit;

  /// Called when delete is chosen.
  final VoidCallback onDelete;

  /// Creates a quest tile.
  const QuestTile({
    super.key,
    required this.task,
    required this.done,
    required this.streakLabel,
    required this.bestLabel,
    required this.loggedLabel,
    required this.completeLabel,
    required this.typeLabel,
    required this.editLabel,
    required this.deleteLabel,
    required this.onComplete,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reducedMotion = MediaQuery.maybeOf(context)?.accessibleNavigation ?? false;
    final duration = reducedMotion ? Duration.zero : AppTokens.motionShort;

    return Container(
      decoration: const BoxDecoration(
        color: AppTokens.paper,
        border: Border(bottom: BorderSide(color: AppTokens.line)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppTokens.space4,
          AppTokens.space3,
          AppTokens.space3,
          AppTokens.space3,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              button: true,
              label: completeLabel,
              child: InkWell(
                onTap: done ? null : onComplete,
                child: AnimatedContainer(
                  duration: duration,
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: done ? AppTokens.moss : AppTokens.surface,
                    border: Border.all(
                      color: done ? AppTokens.moss : AppTokens.ink,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  ),
                  child: AnimatedRotation(
                    turns: done ? -0.04 : 0,
                    duration: duration,
                    child: done
                        ? Center(
                            child: Text(
                              'OK',
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontSize: 13,
                                color: AppTokens.surface,
                              ),
                            ),
                          )
                        : const Icon(Icons.add, color: AppTokens.ink, size: 22),
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppTokens.space4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: done ? AppTokens.inkSoft : AppTokens.ink,
                    ),
                  ),
                  const SizedBox(height: AppTokens.space2),
                  Row(
                    children: [
                      Container(
                        width: 18,
                        height: 18,
                        color: task.type == TaskType.habit ? AppTokens.cobalt : AppTokens.brass,
                        child: Icon(
                          task.type == TaskType.habit ? Icons.repeat_rounded : Icons.flag,
                          size: 12,
                          color: task.type == TaskType.habit ? AppTokens.paper : AppTokens.ink,
                        ),
                      ),
                      const SizedBox(width: AppTokens.space2),
                      Text(typeLabel, style: theme.textTheme.labelSmall),
                    ],
                  ),
                  if (task.type == TaskType.habit) ...[
                    const SizedBox(height: AppTokens.space2),
                    Text(
                      '$streakLabel · $bestLabel',
                      style: theme.textTheme.labelSmall?.copyWith(fontSize: 10),
                    ),
                  ],
                  if (done) ...[
                    const SizedBox(height: AppTokens.space1),
                    Text(
                      loggedLabel,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppTokens.moss,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            CoinBadge(amount: task.baseReward, compact: true),
            PopupMenuButton<String>(
              tooltip: MaterialLocalizations.of(context).moreButtonTooltip,
              onSelected: (value) {
                if (value == 'edit') onEdit();
                if (value == 'delete') onDelete();
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: 'edit', child: Text(editLabel)),
                PopupMenuItem(value: 'delete', child: Text(deleteLabel)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
