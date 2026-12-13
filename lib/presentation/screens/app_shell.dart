import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/app_settings_controller.dart';
import 'package:questify/presentation/questify_ui.dart';
import 'package:questify/presentation/screens/new_quest_screen.dart';
import 'package:questify/presentation/screens/onboarding_screen.dart';
import 'package:questify/presentation/screens/rewards_screen.dart';
import 'package:questify/presentation/screens/today_screen.dart';

/// Root shell: onboarding until finished, then Today / Rewards with a
/// raised center "+" that opens the New quest screen (PNG 06/08).
class AppShell extends ConsumerStatefulWidget {
  /// Creates the app shell.
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(appSettingsControllerProvider);
    return settings.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, _) => Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('$error'),
              const SizedBox(height: 16),
              QuestifyButton(label: context.t.common.retry, expand: false, onPressed: () => ref.invalidate(appSettingsControllerProvider)),
            ],
          ),
        ),
      ),
      data: (data) => data.onboardingCompleted ? _buildMain(context) : const OnboardingScreen(),
    );
  }

  Widget _buildMain(BuildContext context) {
    final t = context.t;
    final questify = context.questify;
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _tab, children: const [TodayScreen(), RewardsScreen()]),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: questify.bg,
          border: Border(top: BorderSide(color: questify.border, width: 2)),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            NavigationBar(
              selectedIndex: _tab,
              onDestinationSelected: (i) => setState(() => _tab = i),
              destinations: [
                NavigationDestination(
                  icon: QuestifyIcon(QuestifyIcons.home, color: questify.muted, fill: true, size: 26),
                  selectedIcon: const QuestifyIcon(QuestifyIcons.home, color: QuestifyColors.violet, fill: true, size: 26),
                  label: t.nav.today,
                ),
                NavigationDestination(
                  icon: QuestifyIcon(QuestifyIconLibrary.byId('gift').path, color: questify.muted, size: 26),
                  selectedIcon: QuestifyIcon(QuestifyIconLibrary.byId('gift').path, color: QuestifyColors.violet, size: 26),
                  label: t.nav.rewards,
                ),
              ],
            ),
            Positioned(
              top: -22,
              left: 0,
              right: 0,
              child: Center(
                child: QuestifyBouncy(
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const NewQuestScreen())),
                  color: QuestifyColors.violet,
                  edgeColor: QuestifyColors.violetEdge,
                  depth: 5,
                  borderRadius: QuestifyRadius.brPill,
                  semanticLabel: t.nav.addQuest,
                  child: const SizedBox.square(
                    dimension: 60,
                    child: Center(child: QuestifyIcon(QuestifyIcons.plus, size: 28, color: QuestifyColors.white, strokeWidth: 3)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
