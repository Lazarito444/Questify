import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/theme/app_tokens.dart';

/// A quiet invitation to act when a screen has no content yet.
class EmptyState extends StatelessWidget {
  /// Icon representing the missing content.
  final IconData icon;

  /// Short statement of what is missing.
  final String title;

  /// One sentence telling the reader what to do next.
  final String body;

  /// Optional action label.
  final String? actionLabel;

  /// Called when the action is tapped.
  final VoidCallback? onAction;

  /// Creates an empty state.
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTokens.space5,
        vertical: AppTokens.space7,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              border: Border.all(color: AppTokens.line, width: 2),
            ),
            child: Icon(icon, color: AppTokens.inkSoft, size: 34),
          ),
          const SizedBox(height: AppTokens.space4),
          Text(title, style: theme.textTheme.titleLarge, textAlign: TextAlign.center),
          const SizedBox(height: AppTokens.space2),
          Text(body, style: theme.textTheme.bodyMedium, textAlign: TextAlign.center),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: AppTokens.space5),
            FilledButton(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ),
    );
  }
}
