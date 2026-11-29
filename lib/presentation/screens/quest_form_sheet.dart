import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/quests_controller.dart';
import 'package:questify/presentation/theme/app_tokens.dart';
import 'package:questify/presentation/widgets/app_sheet.dart';
import 'package:questify/presentation/widgets/console_tabs.dart';

/// Shows the create/edit form for a quest.
Future<void> showQuestForm(
  BuildContext context, {
  Task? existing,
}) async {
  await showAppSheet<void>(
    context,
    title: existing == null ? context.t.quests.newQuest : context.t.quests.editQuest,
    body: QuestFormSheet(existing: existing),
  );
}

/// Form that sends quest values to [QuestController].
class QuestFormSheet extends ConsumerStatefulWidget {
  /// Quest being edited, or null when creating a new one.
  final Task? existing;

  /// Creates a quest form.
  const QuestFormSheet({super.key, this.existing});

  @override
  ConsumerState<QuestFormSheet> createState() => _QuestFormSheetState();
}

class _QuestFormSheetState extends ConsumerState<QuestFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _reward;
  late TaskType _type;

  @override
  void initState() {
    super.initState();
    final task = widget.existing;
    _title = TextEditingController(text: task?.title ?? '');
    _reward = TextEditingController(text: task == null ? '10' : '${task.baseReward}');
    _type = task?.type ?? TaskType.habit;
  }

  @override
  void dispose() {
    _title.dispose();
    _reward.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final theme = Theme.of(context);

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _title,
            autofocus: true,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(labelText: t.quests.titleLabel),
            validator: (value) => (value == null || value.trim().isEmpty) ? t.quests.titleRequired : null,
          ),
          const SizedBox(height: AppTokens.space4),
          Text(t.quests.typeLabel, style: theme.textTheme.labelMedium),
          const SizedBox(height: AppTokens.space1),
          ConsoleTabs(
            tabs: [
              (TaskType.habit, t.quests.habit),
              (TaskType.oneTime, t.quests.oneTime),
            ],
            current: _type,
            onChanged: (value) => setState(() => _type = value),
          ),
          const SizedBox(height: AppTokens.space4),
          TextFormField(
            controller: _reward,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: t.quests.rewardLabel,
              helperText: t.quests.rewardHint,
            ),
            validator: (value) {
              final amount = int.tryParse(value ?? '');
              return (amount == null || amount < 1 || amount > 100) ? t.quests.rewardHint : null;
            },
          ),
          const SizedBox(height: AppTokens.space5),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(t.common.cancel),
              ),
              const SizedBox(width: AppTokens.space2),
              FilledButton(
                onPressed: _submit,
                child: Text(t.common.save),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    await ref
        .read(questControllerProvider.notifier)
        .save(
          existing: widget.existing,
          title: _title.text,
          type: _type,
          baseReward: int.parse(_reward.text),
        );
    if (mounted) Navigator.of(context).pop();
  }
}
