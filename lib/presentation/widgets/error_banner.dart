import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/theme/app_tokens.dart';

/// Inline, dismissible feedback for a failed action.
class ErrorBanner extends StatelessWidget {
  /// The already-translated message.
  final String message;

  /// Called when the reader dismisses the banner.
  final VoidCallback onDismiss;

  /// Creates an error banner.
  const ErrorBanner({super.key, required this.message, required this.onDismiss});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppTokens.space4),
        padding: const EdgeInsets.fromLTRB(
          AppTokens.space4,
          AppTokens.space3,
          AppTokens.space2,
          AppTokens.space3,
        ),
        decoration: const BoxDecoration(
          color: Color(0xFFF6E4DD),
          border: Border(
            left: BorderSide(color: AppTokens.rust, width: 4),
            bottom: BorderSide(color: AppTokens.line),
          ),
        ),
        child: Row(
          children: [
            const Icon(Icons.error_outline, color: AppTokens.rust, size: 20),
            const SizedBox(width: AppTokens.space3),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTokens.rust,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            IconButton(
              onPressed: onDismiss,
              icon: const Icon(Icons.close, size: 18),
              tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
            ),
          ],
        ),
      ),
    );
  }
}
