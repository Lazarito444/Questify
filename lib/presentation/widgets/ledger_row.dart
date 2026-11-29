import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/presentation/theme/app_tokens.dart';

/// One append-only ledger entry with a signed amount.
class LedgerRow extends StatelessWidget {
  /// Entry to display.
  final LedgerEntry entry;

  /// Localized category label.
  final String typeLabel;

  /// Creates a ledger row.
  const LedgerRow({super.key, required this.entry, required this.typeLabel});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final positive = entry.finalAmount >= 0;
    final amountColor = positive ? AppTokens.moss : AppTokens.rust;
    final icon = switch (entry.entryType) {
      EntryType.taskCompletion => Icons.south_east,
      EntryType.shopPurchase => Icons.north_east,
      EntryType.freeze => Icons.ac_unit,
    };

    return Container(
      decoration: const BoxDecoration(
        color: AppTokens.paper,
        border: Border(bottom: BorderSide(color: AppTokens.line)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTokens.space4,
          vertical: AppTokens.space3,
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              color: positive ? AppTokens.cobalt : AppTokens.rust,
              child: Icon(icon, size: 18, color: AppTokens.paper),
            ),
            const SizedBox(width: AppTokens.space3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(typeLabel, style: theme.textTheme.titleMedium?.copyWith(fontSize: 15)),
                  Text(
                    DateFormat.yMMMd(locale).add_jm().format(entry.createdAt.toLocal()),
                    style: theme.textTheme.labelSmall?.copyWith(letterSpacing: 0.4),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTokens.space2,
                vertical: AppTokens.space1,
              ),
              color: positive ? AppTokens.moss.withValues(alpha: 0.12) : AppTokens.rust.withValues(alpha: 0.12),
              child: Text(
                '${positive ? '+' : ''}${entry.finalAmount}',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontFamily: AppTokens.monoFont,
                  color: amountColor,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
