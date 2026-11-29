import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/theme/app_tokens.dart';

/// Coin amount rendered as a brass token with tabular figures.
class CoinBadge extends StatelessWidget {
  /// Amount to display.
  final int amount;

  /// Uses the compact layout for dense rows.
  final bool compact;

  /// Creates a coin badge.
  const CoinBadge({super.key, required this.amount, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelMedium?.copyWith(
      fontFamily: AppTokens.monoFont,
      fontSize: compact ? 11 : 13,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      color: AppTokens.ink,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return Semantics(
      label: '$amount',
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? AppTokens.space2 : AppTokens.space3,
          vertical: compact ? AppTokens.space1 : AppTokens.space2,
        ),
        decoration: BoxDecoration(
          color: AppTokens.brass,
          border: Border.all(color: AppTokens.ink, width: 2),
          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.toll, size: compact ? 14 : 17, color: AppTokens.ink),
            SizedBox(width: compact ? 4 : AppTokens.space2),
            Text('$amount', style: style),
          ],
        ),
      ),
    );
  }
}
