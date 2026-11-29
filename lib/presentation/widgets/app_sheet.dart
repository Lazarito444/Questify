import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/theme/app_tokens.dart';

/// Shows a modal bottom sheet using the app's paper-slip styling.
///
/// Returns the value popped by the sheet, if any.
Future<T?> showAppSheet<T>(
  BuildContext context, {
  required String title,
  required Widget body,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) {
      final viewInsets = MediaQuery.viewInsetsOf(context);
      return Padding(
        padding: EdgeInsets.only(bottom: viewInsets.bottom),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppTokens.space5,
            0,
            AppTokens.space5,
            AppTokens.space6,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: AppTokens.space4),
                width: 32,
                height: 4,
                color: AppTokens.brass,
              ),
              Row(
                children: [
                  Container(width: 6, height: 26, color: AppTokens.cobalt),
                  const SizedBox(width: AppTokens.space3),
                  Expanded(
                    child: Text(title, style: Theme.of(context).textTheme.headlineMedium),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.space5),
              body,
            ],
          ),
        ),
      );
    },
  );
}
