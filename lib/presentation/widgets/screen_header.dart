import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/theme/app_tokens.dart';

/// Page header built as an enamelled plate, not a generic app bar.
class ScreenHeader extends StatelessWidget {
  /// Short uppercase label above the title.
  final String eyebrow;

  /// Page title.
  final String title;

  /// One-sentence explanation of the page.
  final String subtitle;

  /// Optional control aligned with the title row.
  final Widget? trailing;

  /// Creates a screen header.
  const ScreenHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        AppTokens.space5,
        AppTokens.space6,
        AppTokens.space5,
        AppTokens.space5,
      ),
      decoration: const BoxDecoration(
        color: AppTokens.console,
        border: Border(bottom: BorderSide(color: AppTokens.brass, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(width: 22, height: 8, color: AppTokens.brass),
              const SizedBox(width: AppTokens.space2),
              Text(
                eyebrow.toUpperCase(),
                style: theme.textTheme.labelSmall?.copyWith(color: AppTokens.brass),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.space4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.displayLarge?.copyWith(
                    fontSize: 38,
                    color: AppTokens.paper,
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: AppTokens.space3),
          Text(
            subtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppTokens.paper.withValues(alpha: 0.72),
            ),
          ),
        ],
      ),
    );
  }
}

/// Small brass rule that separates sections without another card.
class SectionLabel extends StatelessWidget {
  /// Label text.
  final String text;

  /// Optional trailing action.
  final Widget? trailing;

  /// Creates a section label.
  const SectionLabel({super.key, required this.text, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppTokens.space5,
        AppTokens.space5,
        AppTokens.space5,
        AppTokens.space2,
      ),
      child: Row(
        children: [
          Container(width: 14, height: 3, color: AppTokens.brass),
          const SizedBox(width: AppTokens.space2),
          Text(text.toUpperCase(), style: Theme.of(context).textTheme.labelSmall),
          const Spacer(),
          ?trailing,
        ],
      ),
    );
  }
}
