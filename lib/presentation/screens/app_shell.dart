import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/providers.dart';
import 'package:questify/presentation/screens/calendar_screen.dart';
import 'package:questify/presentation/screens/ledger_screen.dart';
import 'package:questify/presentation/screens/quests_screen.dart';
import 'package:questify/presentation/screens/rewards_screen.dart';
import 'package:questify/presentation/theme/app_tokens.dart';
import 'package:questify/presentation/widgets/console_nav.dart';

/// Four-tab shell that keeps navigation state out of individual screens.
class AppShell extends ConsumerWidget {
  /// Creates the application shell.
  const AppShell({super.key});

  static const List<Widget> _screens = [
    QuestsScreen(),
    RewardsScreen(),
    CalendarScreen(),
    LedgerScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final index = ref.watch(selectedTabProvider);
    final items = [
      ConsoleNavItem(
        icon: Icons.route_outlined,
        activeIcon: Icons.route,
        label: t.nav.quests,
      ),
      ConsoleNavItem(
        icon: Icons.confirmation_number_outlined,
        activeIcon: Icons.confirmation_number,
        label: t.nav.rewards,
      ),
      ConsoleNavItem(
        icon: Icons.calendar_month_outlined,
        activeIcon: Icons.calendar_month,
        label: t.nav.calendar,
      ),
      ConsoleNavItem(
        icon: Icons.receipt_long_outlined,
        activeIcon: Icons.receipt_long,
        label: t.nav.ledger,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth > AppTokens.maxContentWidth ? AppTokens.maxContentWidth : constraints.maxWidth;
            return Center(
              child: SizedBox(
                width: width,
                height: constraints.maxHeight,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(AppTokens.radiusLg)),
                  child: ColoredBox(
                    color: AppTokens.paper,
                    child: IndexedStack(index: index, children: _screens),
                  ),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: ConsoleNav(
        index: index,
        items: items,
        onSelected: ref.read(selectedTabProvider.notifier).select,
      ),
    );
  }
}
