import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/logical_date.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/rewards_controller.dart';
import 'package:questify/presentation/providers/services_provider.dart';
import 'package:questify/presentation/questify_ui.dart';

/// Price steps offered by the New reward stepper (PNG 12).
const rewardPriceSteps = [10, 25, 50, 80, 100, 150, 200, 300, 400, 500, 750, 1000, 1500, 2000, 2500, 5000];

/// Immutable form state for the New reward screen.
@immutable
class RewardEditorState {
  /// Name field contents.
  final String title;

  /// Selected icon library id.
  final String iconId;

  /// Selected tone (icon colour + tile tint).
  final QuestifyTone tone;

  /// Index into [rewardPriceSteps].
  final int priceIndex;

  /// Treat (repeatable) vs goal (one-time, archived after purchase).
  final bool repeatable;

  /// Coins earned today, for the pace hint; loaded by the controller.
  final int earnedToday;

  /// Creates the form state; defaults match the PNG 12 preview.
  const RewardEditorState({
    this.title = '',
    this.iconId = 'coffee',
    this.tone = QuestifyTone.orange,
    this.priceIndex = 3,
    this.repeatable = true,
    this.earnedToday = 0,
  });

  /// Currently selected price in coins.
  int get price => rewardPriceSteps[priceIndex.clamp(0, rewardPriceSteps.length - 1)];

  /// Whether the form may be submitted (a name is required).
  bool get canSubmit => title.trim().isNotEmpty;

  /// Whether the price can step down.
  bool get canDecrementPrice => priceIndex > 0;

  /// Whether the price can step up.
  bool get canIncrementPrice => priceIndex < rewardPriceSteps.length - 1;

  /// Returns a copy with the given fields replaced.
  RewardEditorState copyWith({String? title, String? iconId, QuestifyTone? tone, int? priceIndex, bool? repeatable, int? earnedToday}) => RewardEditorState(
    title: title ?? this.title,
    iconId: iconId ?? this.iconId,
    tone: tone ?? this.tone,
    priceIndex: priceIndex ?? this.priceIndex,
    repeatable: repeatable ?? this.repeatable,
    earnedToday: earnedToday ?? this.earnedToday,
  );
}

/// Form controller for the New reward screen.
final rewardEditorControllerProvider = AsyncNotifierProvider.autoDispose<RewardEditorController, RewardEditorState>(RewardEditorController.new);

/// Owns every New reward mutation; the screen only reads state and calls these.
class RewardEditorController extends AsyncNotifier<RewardEditorState> {
  @override
  Future<RewardEditorState> build() async {
    final today = LogicalDate.today();
    final entries = await ref.watch(ledgerRepositoryProvider).getHistory();
    final earned = entries.where((e) => e.entryType == EntryType.taskCompletion && LogicalDate.of(e.createdAt.toLocal()) == today).fold<int>(0, (sum, e) => sum + e.finalAmount);
    return RewardEditorState(earnedToday: earned);
  }

  /// Updates the name field.
  void setTitle(String title) => _set(state.value!.copyWith(title: title));

  /// Selects an icon library id.
  void setIconId(String iconId) => _set(state.value!.copyWith(iconId: iconId));

  /// Selects a colour tone.
  void setTone(QuestifyTone tone) => _set(state.value!.copyWith(tone: tone));

  /// Steps the price up one step.
  void incrementPrice() {
    final s = state.value!;
    if (s.canIncrementPrice) _set(s.copyWith(priceIndex: s.priceIndex + 1));
  }

  /// Steps the price down one step.
  void decrementPrice() {
    final s = state.value!;
    if (s.canDecrementPrice) _set(s.copyWith(priceIndex: s.priceIndex - 1));
  }

  /// Sets the price from keyboard entry, snapping to the nearest step.
  void setPriceCoins(int coins) {
    var bestIndex = 0;
    var bestDistance = (rewardPriceSteps.first - coins).abs();
    for (var i = 1; i < rewardPriceSteps.length; i++) {
      final distance = (rewardPriceSteps[i] - coins).abs();
      if (distance < bestDistance) {
        bestDistance = distance;
        bestIndex = i;
      }
    }
    _set(state.value!.copyWith(priceIndex: bestIndex));
  }

  /// Selects treat (repeatable) vs goal (one-time).
  void setRepeatable(bool repeatable) => _set(state.value!.copyWith(repeatable: repeatable));

  /// Localized pace hint: days of quests at today's earning pace.
  String paceLabel(Translations t) {
    final s = state.value!;
    final perDay = s.earnedToday;
    if (perDay <= 0) return t.newReward.paceUnknown;
    final days = (s.price / perDay).ceil();
    final formattedPerDay = questifyFormatInt(perDay);
    return days <= 1 ? t.newReward.paceOneDay(perDay: formattedPerDay) : t.newReward.paceDays(days: days, perDay: formattedPerDay);
  }

  /// Builds the [Reward] this form describes, ready for [RewardService.save].
  Reward buildReward() {
    final s = state.value!;
    return Reward(
      id: ref.read(idGeneratorProvider).generate(),
      title: s.title.trim(),
      cost: s.price,
      iconId: s.iconId,
      colorValue: s.tone.color.toARGB32(),
      tintValue: s.tone.tint.toARGB32(),
      repeatable: s.repeatable,
    );
  }

  /// Persists the form through the reward service and refreshes the shop.
  Future<Result<Reward>> submit() async {
    if (!state.value!.canSubmit) return Result.failure(const AppError(code: ErrorCodes.invalidRewardTitle));
    final result = await ref.read(rewardServiceProvider).save(buildReward());
    if (result.isSuccess) ref.invalidate(rewardsControllerProvider);
    return result;
  }

  void _set(RewardEditorState next) => state = AsyncData(next);
}
