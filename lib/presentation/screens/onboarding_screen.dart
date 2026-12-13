import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/icon_mapper.dart';
import 'package:questify/presentation/providers/onboarding_controller.dart';
import 'package:questify/presentation/questify_ui.dart';

/// Five-step onboarding pager (PNG 01-05). All writes go to the controller.
class OnboardingScreen extends ConsumerStatefulWidget {
  /// Creates the onboarding screen.
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final questify = context.questify;
    final state = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  Text(t.app.name, style: QuestifyText.section.copyWith(color: QuestifyColors.violetText)),
                  const Spacer(),
                  if (!state.isLastPage)
                    TextButton(
                      onPressed: () => controller.skip(),
                      child: Text(t.onboarding.skip, style: QuestifyText.label.copyWith(color: questify.muted)),
                    )
                  else
                    const SizedBox(height: 44),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: controller.setPage,
                children: const [_Step1Card(), _Step2Card(), _Step3Card(), _Step4Card(), _Step5Card()],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Column(
                children: [
                  QuestifyPageDots(count: OnboardingState.pageCount, index: state.page),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      if (state.page > 0) ...[
                        QuestifyBouncy(
                          onPressed: () => _goTo(state.page - 1),
                          color: questify.card,
                          edgeColor: questify.border,
                          borderColor: questify.border,
                          borderWidth: 2,
                          borderRadius: QuestifyRadius.brMd,
                          semanticLabel: t.common.back,
                          child: SizedBox.square(
                            dimension: 44,
                            child: Center(child: QuestifyIcon(QuestifyIcons.back, size: 20, color: questify.text)),
                          ),
                        ),
                        const SizedBox(width: 12),
                      ],
                      Expanded(
                        child: QuestifyButton(
                          label: controller.primaryLabel(t),
                          variant: state.isLastPage ? QuestifyButtonVariant.success : QuestifyButtonVariant.primary,
                          onPressed: () async {
                            if (state.isLastPage) {
                              await controller.finish(t);
                            } else {
                              await _goTo(state.page + 1);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _goTo(int page) => _pageController.animateToPage(page, duration: QuestifyMotion.page, curve: Curves.easeOutCubic);
}

/// Shared page chrome: illustration card, then title and body (PNG layout).
class _StepPage extends StatelessWidget {
  const _StepPage({required this.cardColor, required this.card, required this.title, required this.body});

  final Color cardColor;
  final Widget card;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 340,
            decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(28)),
            child: card,
          ),
          const SizedBox(height: 24),
          Text(title, style: QuestifyText.pageTitle.copyWith(color: questify.text)),
          const SizedBox(height: 8),
          Text(
            body,
            style: QuestifyText.body.copyWith(color: questify.muted, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

/// PNG 01: big check tile with coin, streak, reward and done badges.
class _Step1Card extends StatelessWidget {
  const _Step1Card();

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return _StepPage(
      cardColor: QuestifyColors.violetTint,
      title: t.onboarding.step1Title,
      body: t.onboarding.step1Body,
      card: Stack(
        children: [
          Center(
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: QuestifyColors.violet,
                borderRadius: BorderRadius.circular(38),
                boxShadow: const [BoxShadow(color: QuestifyColors.violetEdge, offset: Offset(0, 6))],
              ),
              child: const Center(child: QuestifyIcon(QuestifyIcons.check, size: 76, color: QuestifyColors.white, strokeWidth: 3)),
            ),
          ),
          const Positioned(top: 20, left: 20, child: QuestifyCoinChip(amount: 15, signed: true)),
          Positioned(
            top: 34,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: const BoxDecoration(
                color: QuestifyColors.white,
                borderRadius: QuestifyRadius.brPill,
                boxShadow: [BoxShadow(color: QuestifyColors.border, offset: Offset(0, 3))],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const QuestifyFlame(size: 18),
                  const SizedBox(width: 5),
                  Text(t.onboarding.step1Days(count: 16), style: QuestifyText.label.copyWith(color: QuestifyColors.orangeText)),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 52,
            left: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: const BoxDecoration(
                color: QuestifyColors.white,
                borderRadius: QuestifyRadius.brPill,
                boxShadow: [BoxShadow(color: QuestifyColors.border, offset: Offset(0, 3))],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  QuestifyIcon(QuestifyIconLibrary.byId('gift').path, size: 18, color: QuestifyColors.violetText, strokeWidth: 2.4),
                  const SizedBox(width: 6),
                  Text(t.onboarding.step1Reward, style: QuestifyText.label.copyWith(color: QuestifyColors.violetText)),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 44,
            right: 28,
            child: Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(
                color: QuestifyColors.green,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: QuestifyColors.greenEdge, offset: Offset(0, 4))],
              ),
              child: const Center(child: QuestifyIcon(QuestifyIcons.check, size: 28, color: QuestifyColors.white, strokeWidth: 3)),
            ),
          ),
        ],
      ),
    );
  }
}

/// PNG 02: streak multiplier bars (labels localized through the controller data).
class _Step2Card extends StatelessWidget {
  const _Step2Card();

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final tiers = [
      (mult: '×1.0', label: t.onboarding.ladderStart, height: 74.0, color: const Color(0xFFFFD3B0), flame: 14.0, fg: QuestifyColors.orangeText),
      (mult: '×1.1', label: t.onboarding.ladder3, height: 118.0, color: const Color(0xFFFFB27A), flame: 18.0, fg: QuestifyColors.orangeText),
      (mult: '×1.25', label: t.onboarding.ladder7, height: 162.0, color: const Color(0xFFFF923F), flame: 22.0, fg: QuestifyColors.ink),
      (mult: '×1.5', label: t.onboarding.ladder14, height: 206.0, color: QuestifyColors.orangeEdge, flame: 28.0, fg: QuestifyColors.white),
    ];
    return _StepPage(
      cardColor: QuestifyColors.orangeSoft,
      title: t.onboarding.step2Title,
      body: t.onboarding.step2Body,
      card: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (final (i, tier) in tiers.indexed) ...[
              if (i > 0) const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    QuestifyFlame(size: tier.flame, color: tier.color == QuestifyColors.orangeEdge ? QuestifyColors.orangeEdge : tier.color),
                    const SizedBox(height: 6),
                    Container(
                      height: tier.height,
                      decoration: BoxDecoration(
                        color: tier.color,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(14), bottom: Radius.circular(6)),
                      ),
                      padding: const EdgeInsets.only(top: 10),
                      alignment: Alignment.topCenter,
                      child: Text(tier.mult, style: QuestifyText.label.copyWith(color: tier.fg)),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      tier.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: QuestifyText.microStrong.copyWith(color: QuestifyColors.orangeText),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// PNG 03: a habit row and a task row paying out today.
class _Step3Card extends StatelessWidget {
  const _Step3Card();

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    Widget row({required String icon, required QuestifyTone tone, required String name, required String subtitle, required Color checkColor, required Color checkEdge, required int payout}) {
      return Stack(
        clipBehavior: Clip.none,
        children: [
          QuestifyCard(
            child: Row(
              children: [
                QuestifyIconTile(icon: icon, tone: tone, size: 44, iconSize: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: QuestifyText.cardTitle),
                      Text(subtitle, style: QuestifyText.caption.copyWith(color: QuestifyColors.muted)),
                    ],
                  ),
                ),
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: checkColor,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: checkEdge, offset: const Offset(0, 4))],
                  ),
                  child: const Center(child: QuestifyIcon(QuestifyIcons.check, size: 22, color: QuestifyColors.white, strokeWidth: 3)),
                ),
              ],
            ),
          ),
          Positioned(top: -14, right: 10, child: QuestifyCoinChip(amount: payout, signed: true)),
        ],
      );
    }

    return _StepPage(
      cardColor: QuestifyColors.blueTint,
      title: t.onboarding.step3Title,
      body: t.onboarding.step3Body,
      card: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            row(
              icon: QuestifyIcons.run,
              tone: QuestifyTone.pink,
              name: t.onboarding.starterRun,
              subtitle: t.onboarding.step3HabitEveryDay,
              checkColor: QuestifyColors.green,
              checkEdge: QuestifyColors.greenEdge,
              payout: 15,
            ),
            const SizedBox(height: 22),
            row(
              icon: QuestifyIcons.device,
              tone: QuestifyTone.blue,
              name: t.onboarding.step3Passport,
              subtitle: t.onboarding.step3TaskOnce,
              checkColor: QuestifyColors.blue,
              checkEdge: QuestifyColors.blueEdge,
              payout: 40,
            ),
            const SizedBox(height: 26),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              decoration: const BoxDecoration(color: QuestifyColors.ink, borderRadius: QuestifyRadius.brPill),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const QuestifyCoin(size: 22),
                  const SizedBox(width: 8),
                  Text(t.onboarding.step3EarnedToday(count: 55), style: QuestifyText.section.copyWith(color: QuestifyColors.gold, fontSize: 18)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// PNG 04: coin balance with two claimable rewards.
class _Step4Card extends StatelessWidget {
  const _Step4Card();

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return _StepPage(
      cardColor: QuestifyColors.goldTint,
      title: t.onboarding.step4Title,
      body: t.onboarding.step4Body,
      card: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const QuestifyCoinChip(amount: 1226),
            const SizedBox(height: 24),
            QuestifyRewardTile(
              name: t.onboarding.step4Coffee,
              icon: QuestifyIconLibrary.byId('coffee').path,
              tone: QuestifyTone.orange,
              price: 80,
              balance: 1226,
              onRedeem: () {},
              getLabel: t.onboarding.step4Get,
              coinsLabel: t.common.coins(count: questifyFormatInt(80)),
            ),
            const SizedBox(height: 12),
            QuestifyRewardTile(
              name: t.onboarding.step4Trip,
              icon: QuestifyIconLibrary.byId('trip').path,
              tone: QuestifyTone.green,
              price: 2500,
              balance: 1226,
              onRedeem: () {},
              getLabel: t.onboarding.step4Get,
              coinsLabel: t.common.coins(count: questifyFormatInt(2500)),
            ),
          ],
        ),
      ),
    );
  }
}

/// PNG 05: starter habit picker grid wired to the controller selection.
class _Step5Card extends ConsumerWidget {
  const _Step5Card();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final questify = context.questify;
    final state = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);
    return _StepPage(
      cardColor: QuestifyColors.greenTint,
      title: t.onboarding.step5Title,
      body: t.onboarding.step5Body,
      card: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 2.1,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            for (final starter in starterHabits)
              Builder(
                builder: (context) {
                  final selected = state.selectedStarterIds.contains(starter.id);
                  return QuestifyBouncy(
                    onPressed: () => controller.toggleStarter(starter.id),
                    color: questify.card,
                    edgeColor: selected ? QuestifyColors.greenEdge : questify.border,
                    borderColor: selected ? QuestifyColors.greenEdge : questify.border,
                    borderWidth: selected ? 3 : 2,
                    borderRadius: QuestifyRadius.brLg,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        QuestifyIconTile(icon: iconPathFor(starter.iconId), tone: starter.tone, size: 38, iconSize: 22),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(starter.title(t), style: QuestifyText.label.copyWith(color: questify.text, fontSize: 13), maxLines: 2),
                        ),
                        if (selected) const QuestifyIcon(QuestifyIcons.check, size: 18, color: QuestifyColors.greenText, strokeWidth: 3),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
