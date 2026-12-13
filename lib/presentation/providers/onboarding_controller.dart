import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/domain/common/logical_date.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/entities/task_schedule.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/app_settings_controller.dart';
import 'package:questify/presentation/providers/services_provider.dart';
import 'package:questify/presentation/providers/today_controller.dart';
import 'package:questify/presentation/questify_ui.dart';

/// One starter habit offered on onboarding step 5 (PNG 05).
typedef StarterHabit = ({String id, String Function(Translations t) title, String iconId, QuestifyTone tone, int baseReward});

/// Starter habits in grid order; two are preselected as in the PNG.
const starterHabits = <StarterHabit>[
  (id: 'run', title: _runTitle, iconId: 'run', tone: QuestifyTone.pink, baseReward: 10),
  (id: 'water', title: _waterTitle, iconId: 'water', tone: QuestifyTone.blue, baseReward: 5),
  (id: 'read', title: _readTitle, iconId: 'book', tone: QuestifyTone.violet, baseReward: 8),
  (id: 'meditate', title: _meditateTitle, iconId: 'meditate', tone: QuestifyTone.green, baseReward: 6),
  (id: 'bed', title: _bedTitle, iconId: 'moon', tone: QuestifyTone.violet, baseReward: 6),
  (id: 'journal', title: _journalTitle, iconId: 'edit', tone: QuestifyTone.orange, baseReward: 5),
];

String _runTitle(Translations t) => t.onboarding.starterRun;
String _waterTitle(Translations t) => t.onboarding.starterWater;
String _readTitle(Translations t) => t.onboarding.starterRead;
String _meditateTitle(Translations t) => t.onboarding.starterMeditate;
String _bedTitle(Translations t) => t.onboarding.starterBed;
String _journalTitle(Translations t) => t.onboarding.starterJournal;

/// Onboarding pager + starter-selection state.
@immutable
class OnboardingState {
  /// Current page index (0..4).
  final int page;

  /// Starter habit ids currently switched on.
  final Set<String> selectedStarterIds;

  /// Creates the initial state: page 1 with Morning run + Drink 2L water on.
  const OnboardingState({this.page = 0, this.selectedStarterIds = const {'run', 'water'}});

  /// Total onboarding pages.
  static const pageCount = 5;

  /// Whether the current page is the last one.
  bool get isLastPage => page == pageCount - 1;

  /// Returns a copy with the given fields replaced.
  OnboardingState copyWith({int? page, Set<String>? selectedStarterIds}) => OnboardingState(page: page ?? this.page, selectedStarterIds: selectedStarterIds ?? this.selectedStarterIds);
}

/// Onboarding flow controller.
final onboardingControllerProvider = NotifierProvider.autoDispose<OnboardingController, OnboardingState>(OnboardingController.new);

/// Owns onboarding paging, starter selection and the finish/skip writes.
class OnboardingController extends Notifier<OnboardingState> {
  @override
  OnboardingState build() => const OnboardingState();

  /// Moves the pager to [page] (clamped to the valid range).
  void setPage(int page) => state = state.copyWith(page: page.clamp(0, OnboardingState.pageCount - 1));

  /// Toggles a starter habit on step 5.
  void toggleStarter(String id) {
    final next = {...state.selectedStarterIds};
    next.contains(id) ? next.remove(id) : next.add(id);
    state = state.copyWith(selectedStarterIds: next);
  }

  /// Localized primary-button label for the current page.
  String primaryLabel(Translations t) {
    if (state.page == 0) return t.onboarding.showMeHow;
    if (state.page == 3) return t.onboarding.almostThere;
    if (state.isLastPage) {
      final count = state.selectedStarterIds.length;
      if (count == 0) return t.onboarding.startNone;
      if (count == 1) return t.onboarding.startOne;
      return t.onboarding.startMany(count: count);
    }
    return t.onboarding.next;
  }

  /// Creates the selected starter habits and closes onboarding.
  Future<void> finish(Translations t) async {
    final today = LogicalDate.today();
    final ids = ref.read(idGeneratorProvider);
    final taskService = ref.read(taskServiceProvider);
    for (final starter in starterHabits) {
      if (!state.selectedStarterIds.contains(starter.id)) continue;
      await taskService.save(
        Task(
          id: ids.generate(),
          title: starter.title(t),
          type: TaskType.habit,
          baseReward: starter.baseReward,
          consecutiveCompletions: 0,
          maxStreakReached: 0,
          lastCompletedLogicalDate: '',
          iconId: starter.iconId,
          colorValue: starter.tone.color.toARGB32(),
          tintValue: starter.tone.tint.toARGB32(),
          schedule: TaskSchedule(anchorDate: today),
        ),
      );
    }
    await ref.read(appSettingsControllerProvider.notifier).markOnboardingCompleted();
    ref.invalidate(todayControllerProvider);
  }

  /// Closes onboarding without creating starter habits.
  Future<void> skip() async {
    await ref.read(appSettingsControllerProvider.notifier).markOnboardingCompleted();
    ref.invalidate(todayControllerProvider);
  }
}
