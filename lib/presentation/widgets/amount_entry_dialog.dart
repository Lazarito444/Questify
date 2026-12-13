import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/i18n/translations.g.dart';

/// Numeric keyboard dialog for typing an exact amount (stepper alternative).
///
/// Returns the entered value, or null when cancelled or empty/invalid.
Future<int?> showAmountEntry(BuildContext context, {required String title, required int initialValue}) {
  return showDialog<int?>(
    context: context,
    builder: (_) => _AmountEntryDialog(title: title, initialValue: initialValue),
  );
}

/// Dialog owning the text controller so it is disposed with the widget tree,
/// after the exit animation finishes (disposing on dialog return crashes).
class _AmountEntryDialog extends StatefulWidget {
  const _AmountEntryDialog({required this.title, required this.initialValue});

  final String title;
  final int initialValue;

  @override
  State<_AmountEntryDialog> createState() => _AmountEntryDialogState();
}

class _AmountEntryDialogState extends State<_AmountEntryDialog> {
  late final TextEditingController _controller = TextEditingController(text: '${widget.initialValue}');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() => Navigator.of(context).pop(int.tryParse(_controller.text));

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(hintText: t.common.enterAmount),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(t.common.cancel)),
        TextButton(onPressed: _submit, child: Text(t.common.confirm)),
      ],
    );
  }
}
