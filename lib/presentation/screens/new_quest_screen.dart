import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/domain/common/logical_date.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/entities/task_schedule.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/quest_editor_controller.dart';
import 'package:questify/presentation/providers/repeat_controller.dart';
import 'package:questify/presentation/questify_ui.dart';
import 'package:questify/presentation/screens/repeat_screen.dart';
import 'package:questify/presentation/widgets/amount_entry_dialog.dart';
import 'package:questify/presentation/widgets/dashed_border.dart';
import 'package:questify/presentation/widgets/error_snackbar.dart';

/// New/Edit quest screen (PNG 09). The title field is local widget plumbing;
/// every other change goes through [QuestEditorController].
class NewQuestScreen extends ConsumerStatefulWidget {
  /// Creates the screen; pass [editTask] to edit an existing task.
  const NewQuestScreen({super.key, this.editTask});

  /// Task being edited, or null to create a new quest.
  final Task? editTask;

  @override
  ConsumerState<NewQuestScreen> createState() => _NewQuestScreenState();
}

class _NewQuestScreenState extends ConsumerState<NewQuestScreen> {
  final _titleController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _titleController.text = widget.editTask?.title ?? '';
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final questify = context.questify;
    final provider = questEditorControllerProvider(widget.editTask);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: QuestifyCircleButton(icon: QuestifyIcons.close, semanticLabel: t.newQuest.close, onPressed: () => Navigator.of(context).pop()),
        ),
        title: Text(state.isEditing ? t.newQuest.editTitle : t.newQuest.title),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: QuestifySpace.screen,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: QuestifyOptionCard(
                        title: t.newQuest.habit,
                        subtitle: t.newQuest.habitHint,
                        selected: state.type == TaskType.habit,
                        onTap: () => controller.setType(TaskType.habit),
                        leading: const QuestifyIconTile(icon: QuestifyIcons.flame, tone: QuestifyTone.orange, size: 38, iconSize: 22),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: QuestifyOptionCard(
                        title: t.newQuest.oneTime,
                        subtitle: t.newQuest.oneTimeHint,
                        selected: state.type == TaskType.oneTime,
                        onTap: () => controller.setType(TaskType.oneTime),
                        leading: const QuestifyIconTile(icon: QuestifyIcons.check, tone: QuestifyTone.blue, size: 38, iconSize: 22),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(t.newQuest.name, style: QuestifyText.section.copyWith(color: questify.text, fontSize: 18)),
                const SizedBox(height: 8),
                TextField(
                  controller: _titleController,
                  autofocus: true,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(hintText: t.newQuest.nameHint),
                  onChanged: controller.setTitle,
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Text(t.newQuest.baseReward, style: QuestifyText.section.copyWith(color: questify.text, fontSize: 18)),
                    ),
                    QuestifyStepper(
                      coin: true,
                      valueLabel: '${state.baseReward}',
                      decrementLabel: t.newQuest.decreaseReward,
                      incrementLabel: t.newQuest.increaseReward,
                      valueSemanticLabel: t.common.enterAmount,
                      onValueTap: () async {
                        final entered = await showAmountEntry(context, title: t.newQuest.baseReward, initialValue: state.baseReward);
                        if (entered != null) controller.setBaseReward(entered);
                      },
                      onDecrement: state.baseReward > 1 ? controller.decrementReward : null,
                      onIncrement: state.baseReward < 100 ? controller.incrementReward : null,
                    ),
                  ],
                ),
                if (state.type == TaskType.habit) ...[
                  const SizedBox(height: 20),
                  Text(t.newQuest.repeats, style: QuestifyText.section.copyWith(color: questify.text, fontSize: 18)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      for (final (preset, label) in [
                        (QuestRepeatPreset.daily, t.newQuest.daily),
                        (QuestRepeatPreset.weekdays, t.newQuest.weekdays),
                        (QuestRepeatPreset.weekly, t.newQuest.weekly),
                      ]) ...[
                        if (preset != QuestRepeatPreset.daily) const SizedBox(width: 8),
                        Expanded(
                          child: QuestifyBouncy(
                            onPressed: () => controller.setPreset(preset),
                            selected: state.preset == preset,
                            color: state.preset == preset ? QuestifyColors.violet : questify.card,
                            edgeColor: state.preset == preset ? QuestifyColors.violetEdge : questify.border,
                            borderColor: state.preset == preset ? null : questify.border,
                            borderWidth: state.preset == preset ? 0 : 2,
                            depth: QuestifyDepth.chip,
                            borderRadius: QuestifyRadius.brMd,
                            child: SizedBox(
                              height: 44,
                              child: Center(
                                child: Text(label, style: QuestifyText.label.copyWith(color: state.preset == preset ? QuestifyColors.white : questify.text)),
                              ),
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(width: 8),
                      Expanded(
                        child: DashedBorder(
                          color: state.preset == QuestRepeatPreset.custom ? QuestifyColors.violet : QuestifyColors.violetDashed,
                          child: QuestifyBouncy(
                            onPressed: () async {
                              final picked = await Navigator.of(context).push<TaskSchedule>(
                                MaterialPageRoute<TaskSchedule>(builder: (_) => RepeatScreen(initialSchedule: controller.effectiveSchedule())),
                              );
                              if (picked != null) controller.setCustomSchedule(picked);
                            },
                            selected: state.preset == QuestRepeatPreset.custom,
                            color: state.preset == QuestRepeatPreset.custom ? QuestifyColors.violetSelected : questify.bg,
                            edgeColor: Colors.transparent,
                            depth: 0,
                            borderRadius: QuestifyRadius.brMd,
                            child: SizedBox(
                              height: 44,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(t.newQuest.custom, style: QuestifyText.label.copyWith(color: QuestifyColors.violetText)),
                                  const SizedBox(width: 2),
                                  const QuestifyIcon(QuestifyIcons.chevronRight, size: 16, color: QuestifyColors.violetText, strokeWidth: 3),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    state.preset == QuestRepeatPreset.weekdays
                        ? t.newQuest.weekdaysHint
                        : state.preset == QuestRepeatPreset.custom
                        ? ref.read(repeatControllerProvider(state.customSchedule).notifier).describe(t).title
                        : t.newQuest.customHint,
                    style: QuestifyText.caption.copyWith(color: questify.muted, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 20),
                  QuestifyMultiplierLadder(
                    baseReward: state.baseReward,
                    title: t.newQuest.streakBonusTitle,
                    labels: [t.onboarding.ladderStart, t.onboarding.ladder3, t.onboarding.ladder7, t.newQuest.ladder14Plus],
                  ),
                ] else ...[
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Text(t.newQuest.dueDate, style: QuestifyText.section.copyWith(color: questify.text, fontSize: 18)),
                      ),
                      QuestifyButton(
                        label: state.dueLogicalDate.isEmpty ? t.newQuest.pickDueDate : DateFormat.yMMMd(LocaleSettings.currentLocale.languageCode).format(_asDate(state.dueLogicalDate)),
                        size: QuestifyButtonSize.small,
                        variant: QuestifyButtonVariant.secondary,
                        expand: false,
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: _asDate(state.dueLogicalDate.isNotEmpty ? state.dueLogicalDate : LogicalDate.today()),
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2100),
                          );
                          if (picked != null) controller.setDueDate(LogicalDate.of(picked));
                        },
                      ),
                      if (state.dueLogicalDate.isNotEmpty) IconButton(icon: const Icon(Icons.close), tooltip: t.common.close, onPressed: () => controller.setDueDate('')),
                    ],
                  ),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: Column(
              children: [
                QuestifyButton(
                  label: state.isEditing
                      ? t.newQuest.saveChanges
                      : state.type == TaskType.habit
                      ? t.newQuest.createHabit
                      : t.newQuest.createTask,
                  onPressed: state.canSubmit
                      ? () async {
                          final result = await controller.submit();
                          if (!context.mounted) return;
                          if (result.isSuccess) {
                            Navigator.of(context).pop();
                          } else {
                            showAppError(context, result.error!);
                          }
                        }
                      : null,
                ),
                if (state.isEditing) ...[
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (dialogContext) => AlertDialog(
                          title: Text(t.newQuest.deleteQuest),
                          content: Text(t.newQuest.deleteConfirm),
                          actions: [
                            TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(t.newQuest.keep)),
                            TextButton(
                              onPressed: () => Navigator.of(dialogContext).pop(true),
                              child: Text(t.common.delete, style: const TextStyle(color: QuestifyColors.red)),
                            ),
                          ],
                        ),
                      );
                      if (confirmed == true) {
                        await controller.delete();
                        // The editor sits above the deleted quest's detail
                        // screen; pop back to the shell, not to that detail.
                        if (context.mounted) Navigator.of(context).popUntil((route) => route.isFirst);
                      }
                    },
                    child: Text(t.newQuest.deleteQuest, style: QuestifyText.label.copyWith(color: QuestifyColors.red)),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  DateTime _asDate(String logicalDate) {
    final parsed = LogicalDate.parse(logicalDate);
    return parsed == null ? DateTime.now() : DateTime(parsed.year, parsed.month, parsed.day);
  }
}
