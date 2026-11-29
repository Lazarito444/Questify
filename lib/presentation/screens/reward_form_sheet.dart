import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/rewards_controller.dart';
import 'package:questify/presentation/theme/app_tokens.dart';
import 'package:questify/presentation/widgets/app_sheet.dart';

/// Shows the create/edit form for a reward.
Future<void> showRewardForm(
  BuildContext context, {
  Reward? existing,
}) async {
  await showAppSheet<void>(
    context,
    title: existing == null ? context.t.rewards.newReward : context.t.rewards.title,
    body: RewardFormSheet(existing: existing),
  );
}

/// Form that sends reward values to [RewardController].
class RewardFormSheet extends ConsumerStatefulWidget {
  /// Reward being edited, or null when creating a new one.
  final Reward? existing;

  /// Creates a reward form.
  const RewardFormSheet({super.key, this.existing});

  @override
  ConsumerState<RewardFormSheet> createState() => _RewardFormSheetState();
}

class _RewardFormSheetState extends ConsumerState<RewardFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _cost;
  late final TextEditingController _cooldown;

  @override
  void initState() {
    super.initState();
    final reward = widget.existing;
    _title = TextEditingController(text: reward?.title ?? '');
    _cost = TextEditingController(text: reward == null ? '50' : '${reward.cost}');
    _cooldown = TextEditingController(
      text: reward?.cooldownSeconds == null ? '' : '${reward!.cooldownSeconds! ~/ 3600}',
    );
  }

  @override
  void dispose() {
    _title.dispose();
    _cost.dispose();
    _cooldown.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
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
            decoration: InputDecoration(labelText: t.rewards.titleLabel),
            validator: (value) => (value == null || value.trim().isEmpty) ? t.rewards.titleRequired : null,
          ),
          const SizedBox(height: AppTokens.space4),
          TextFormField(
            controller: _cost,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: t.rewards.costLabel,
              helperText: t.rewards.costHint,
            ),
            validator: (value) {
              final cost = int.tryParse(value ?? '');
              return (cost == null || cost < 1) ? t.rewards.costHint : null;
            },
          ),
          const SizedBox(height: AppTokens.space4),
          TextFormField(
            controller: _cooldown,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: t.rewards.cooldownLabel,
              helperText: t.rewards.cooldownHint,
            ),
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
    final hours = int.tryParse(_cooldown.text);
    await ref
        .read(rewardControllerProvider.notifier)
        .save(
          existing: widget.existing,
          title: _title.text,
          cost: int.parse(_cost.text),
          cooldownHours: (hours != null && hours > 0) ? hours : null,
        );
    if (mounted) Navigator.of(context).pop();
  }
}
