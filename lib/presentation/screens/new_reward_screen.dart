import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/icon_mapper.dart';
import 'package:questify/presentation/providers/reward_editor_controller.dart';
import 'package:questify/presentation/questify_ui.dart';
import 'package:questify/presentation/widgets/amount_entry_dialog.dart';
import 'package:questify/presentation/widgets/dashed_border.dart';
import 'package:questify/presentation/widgets/error_snackbar.dart';

/// New reward screen (PNG 12): live preview, icon/color picker, price
/// stepper and treat/goal type. Every change goes through the controller.
class NewRewardScreen extends ConsumerStatefulWidget {
  /// Creates the New reward screen.
  const NewRewardScreen({super.key});

  @override
  ConsumerState<NewRewardScreen> createState() => _NewRewardScreenState();
}

class _NewRewardScreenState extends ConsumerState<NewRewardScreen> {
  final _titleController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final questify = context.questify;
    final asyncState = ref.watch(rewardEditorControllerProvider);
    final controller = ref.read(rewardEditorControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: QuestifyCircleButton(icon: QuestifyIcons.close, semanticLabel: t.newReward.close, onPressed: () => Navigator.of(context).pop()),
        ),
        title: Text(t.newReward.title),
      ),
      body: asyncState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('$error')),
        data: (state) => Column(
          children: [
            Expanded(
              child: ListView(
                padding: QuestifySpace.screen,
                children: [
                  Text(t.newReward.preview, style: QuestifyText.microStrong.copyWith(color: questify.muted, letterSpacing: 1.2)),
                  const SizedBox(height: 8),
                  DashedBorder(
                    color: QuestifyColors.borderDashed,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      child: Row(
                        children: [
                          QuestifyIconTile(icon: iconPathFor(state.iconId), tone: state.tone, size: 48, iconSize: 26),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  state.title.trim().isEmpty ? t.newReward.previewName : state.title.trim(),
                                  style: QuestifyText.cardTitle.copyWith(color: questify.text),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  state.repeatable ? t.newReward.previewMetaRepeatable(price: questifyFormatInt(state.price)) : t.newReward.previewMetaOnce(price: questifyFormatInt(state.price)),
                                  style: QuestifyText.label.copyWith(color: QuestifyColors.goldText),
                                ),
                              ],
                            ),
                          ),
                          QuestifyButton(label: t.newReward.get, size: QuestifyButtonSize.small, expand: false, onPressed: null),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(t.newReward.name, style: QuestifyText.section.copyWith(color: questify.text, fontSize: 18)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _titleController,
                    autofocus: true,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(hintText: t.newReward.nameHint),
                    onChanged: controller.setTitle,
                  ),
                  const SizedBox(height: 20),
                  Text(t.newReward.iconColor, style: QuestifyText.section.copyWith(color: questify.text, fontSize: 18)),
                  const SizedBox(height: 10),
                  QuestifyIconPicker(
                    selectedId: state.iconId,
                    tone: state.tone,
                    onChanged: controller.setIconId,
                    sheetTitle: t.iconPicker.title,
                    searchHint: t.iconPicker.searchHint,
                    moreLabel: t.newReward.more,
                    iconsCountLabel: (count) => t.iconPicker.iconsCount(count: count),
                    noResultsLabel: (_) => t.iconPicker.noResults,
                    closeLabel: t.iconPicker.close,
                  ),
                  const SizedBox(height: 16),
                  QuestifyColorPicker(value: state.tone, onChanged: controller.setTone),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Text(t.newReward.price, style: QuestifyText.section.copyWith(color: questify.text, fontSize: 18)),
                      ),
                      QuestifyStepper(
                        coin: true,
                        minValueWidth: 104,
                        valueLabel: questifyFormatInt(state.price),
                        decrementLabel: t.newReward.decreasePrice,
                        incrementLabel: t.newReward.increasePrice,
                        valueSemanticLabel: t.common.enterAmount,
                        onValueTap: () async {
                          final entered = await showAmountEntry(context, title: t.newReward.price, initialValue: state.price);
                          if (entered != null) controller.setPriceCoins(entered);
                        },
                        onDecrement: state.canDecrementPrice ? controller.decrementPrice : null,
                        onIncrement: state.canIncrementPrice ? controller.incrementPrice : null,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    controller.paceLabel(t),
                    style: QuestifyText.caption.copyWith(color: questify.muted, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 20),
                  Text(t.newReward.type, style: QuestifyText.section.copyWith(color: questify.text, fontSize: 18)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: QuestifyOptionCard(
                          title: t.newReward.treat,
                          subtitle: t.newReward.treatHint,
                          selected: state.repeatable,
                          onTap: () => controller.setRepeatable(true),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: QuestifyOptionCard(
                          title: t.newReward.goal,
                          subtitle: t.newReward.goalHint,
                          selected: !state.repeatable,
                          onTap: () => controller.setRepeatable(false),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: QuestifyButton(
                label: t.newReward.addReward,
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
            ),
          ],
        ),
      ),
    );
  }
}
