import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/questify_ui.dart';

/// Asks before a completion is recorded, guarding against misclicks on the
/// check buttons (completions are permanent once written).
///
/// Returns true only when the user explicitly confirms.
Future<bool> confirmCompletion(BuildContext context, {required String taskTitle, required int coins}) async {
  final t = context.t;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(t.completion.confirmTitle),
      content: Text(t.completion.confirmBody(title: taskTitle, coins: coins)),
      actions: [
        TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(t.common.cancel)),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(
            t.completion.confirmAction,
            style: const TextStyle(color: QuestifyColors.greenText, fontWeight: FontWeight.w900),
          ),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
