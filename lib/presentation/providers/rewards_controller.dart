import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/domain/services/reward_service.dart';
import 'package:questify/presentation/providers/ledger_controller.dart';
import 'package:questify/presentation/providers/providers.dart';

/// One reward plus the derived facts the voucher needs to render.
class RewardRow {
  /// Reward being shown.
  final Reward reward;

  /// Whether the reward is inside its cooldown window.
  final bool onCooldown;

  /// Cooldown expiry, present only while [onCooldown] is true.
  final DateTime? availableAt;

  /// Coins still needed to afford the reward, zero when affordable.
  final int missingCoins;

  /// Creates a reward row.
  const RewardRow({
    required this.reward,
    required this.onCooldown,
    required this.availableAt,
    required this.missingCoins,
  });
}

/// Immutable view state for the rewards screen.
class RewardViewState {
  /// Rewards available to display.
  final List<RewardRow> rows;

  /// Last failed action, if any.
  final AppError? error;

  /// Creates a reward view state.
  const RewardViewState({this.rows = const [], this.error});

  /// Returns a copy with the supplied fields replaced.
  RewardViewState copyWith({
    List<RewardRow>? rows,
    AppError? error,
    bool clearError = false,
  }) {
    return RewardViewState(
      rows: rows ?? this.rows,
      error: clearError ? null : error ?? this.error,
    );
  }
}

/// Loads rewards and delegates purchases to [RewardService].
final AsyncNotifierProvider<RewardController, RewardViewState> rewardControllerProvider = AsyncNotifierProvider<RewardController, RewardViewState>(
  RewardController.new,
);

/// Presentation state holder for the rewards screen.
class RewardController extends AsyncNotifier<RewardViewState> {
  RewardService get _rewards => ref.read(rewardServiceProvider);

  @override
  Future<RewardViewState> build() => _viewState();

  /// Creates or updates a reward from form values.
  Future<void> save({
    required String title,
    required int cost,
    int? cooldownHours,
    Reward? existing,
  }) async {
    final reward = Reward(
      id: existing?.id ?? ref.read(idGeneratorProvider).generate(),
      title: title.trim(),
      cost: cost,
      cooldownSeconds: cooldownHours == null ? null : cooldownHours * 3600,
      nextAvailableAt: existing?.nextAvailableAt,
    );
    final result = await _rewards.save(reward);
    if (result.isFailure) {
      _fail(result.error!);
      return;
    }
    await _refresh();
  }

  /// Attempts to redeem [reward].
  Future<void> purchase(Reward reward) async {
    final result = await _rewards.purchase(reward);
    if (result.isFailure) {
      _fail(result.error!);
      return;
    }
    await _refresh();
  }

  /// Removes a reward.
  Future<void> delete(String id) async {
    await _rewards.delete(id);
    await _refresh();
  }

  /// Dismisses the current error banner.
  void clearError() {
    final value = state.value;
    if (value != null) state = AsyncData(value.copyWith(clearError: true));
  }

  Future<RewardViewState> _viewState() async {
    final balanceFuture = ref.watch(balanceProvider.future);
    final rewards = await _rewards.getAll();
    final balance = await balanceFuture;
    final now = DateTime.now().toUtc();

    return RewardViewState(
      rows: rewards.map((reward) {
        final onCooldown = _rewards.isOnCooldown(reward, now: now);
        return RewardRow(
          reward: reward,
          onCooldown: onCooldown,
          availableAt: onCooldown ? reward.nextAvailableAt : null,
          missingCoins: reward.cost > balance ? reward.cost - balance : 0,
        );
      }).toList(),
    );
  }

  Future<void> _refresh() async {
    state = AsyncData(await _viewState());
    ref.invalidate(balanceProvider);
    ref.invalidate(ledgerControllerProvider);
  }

  void _fail(AppError error) {
    final value = state.value ?? const RewardViewState();
    state = AsyncData(value.copyWith(error: error));
  }
}
