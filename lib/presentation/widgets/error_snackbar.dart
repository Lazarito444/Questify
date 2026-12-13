import 'package:material_ui/material_ui.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/presentation/i18n/error_message.dart';

/// Shows a domain failure as a localized snackbar.
///
/// Widgets pass the [AppError] their controller returned; wording and
/// formatting live in [errorMessage], never in the widget.
void showAppError(BuildContext context, AppError error) {
  final message = errorMessage(error);
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

/// Shows a plain localized confirmation/info message.
void showAppMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
