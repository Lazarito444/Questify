import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/ledger_controller.dart';
import 'package:questify/presentation/providers/providers.dart';
import 'package:questify/presentation/theme/app_tokens.dart';
import 'package:questify/presentation/widgets/coin_badge.dart';
import 'package:questify/presentation/widgets/console_tabs.dart';
import 'package:questify/presentation/widgets/empty_state.dart';
import 'package:questify/presentation/widgets/ledger_row.dart';
import 'package:questify/presentation/widgets/screen_header.dart';

/// Append-only coin history with paginated loading.
class LedgerScreen extends ConsumerWidget {
  /// Creates the ledger screen.
  const LedgerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final state = ref.watch(ledgerControllerProvider);
    final balance = ref.watch(balanceProvider).value ?? 0;

    return ListView(
      padding: const EdgeInsets.only(bottom: AppTokens.space7),
      children: [
        ScreenHeader(
          eyebrow: t.ledger.eyebrow,
          title: t.ledger.title,
          subtitle: t.ledger.subtitle,
          trailing: CoinBadge(amount: balance),
        ),
        ConsoleTabs(
          tabs: [
            (LedgerFilter.all, t.ledger.filterAll),
            (LedgerFilter.earned, t.ledger.filterEarned),
            (LedgerFilter.spent, t.ledger.filterSpent),
            (LedgerFilter.freezes, t.ledger.filterFreeze),
          ],
          current: state.value?.filter ?? LedgerFilter.all,
          onChanged: ref.read(ledgerControllerProvider.notifier).setFilter,
        ),
        if (state.isLoading && state.value == null)
          const Padding(
            padding: EdgeInsets.all(AppTokens.space7),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (state.value?.entries.isEmpty ?? true)
          EmptyState(
            icon: Icons.receipt_long_outlined,
            title: t.ledger.emptyTitle,
            body: t.ledger.emptyBody,
          )
        else
          Column(
            children: [
              for (final entry in state.value!.entries) LedgerRow(entry: entry, typeLabel: _typeLabel(t, entry.entryType)),
              if (state.value!.hasMore)
                Padding(
                  padding: const EdgeInsets.all(AppTokens.space4),
                  child: OutlinedButton(
                    onPressed: () => ref.read(ledgerControllerProvider.notifier).loadMore(),
                    child: Text(t.ledger.loadMore),
                  ),
                ),
            ],
          ),
      ],
    );
  }

  String _typeLabel(Translations t, EntryType type) {
    return switch (type) {
      EntryType.taskCompletion => t.ledger.earned,
      EntryType.shopPurchase => t.ledger.spent,
      EntryType.freeze => t.ledger.freeze,
    };
  }
}
