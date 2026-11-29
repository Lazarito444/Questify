import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/domain/repositories/ledger_repository.dart';
import 'package:questify/presentation/providers/providers.dart';

/// Ledger slice selected by the user.
enum LedgerFilter {
  /// Every entry.
  all,

  /// Task payouts only.
  earned,

  /// Reward purchases only.
  spent,

  /// Streak freezes only.
  freezes,
}

/// Immutable view state for the ledger screen.
class LedgerViewState {
  /// Entries in the selected slice, newest first.
  final List<LedgerEntry> entries;

  /// Selected slice.
  final LedgerFilter filter;

  /// Number of rows already fetched.
  final int offset;

  /// Whether another page may exist.
  final bool hasMore;

  /// Last failed action, if any.
  final AppError? error;

  /// Creates a ledger view state.
  const LedgerViewState({
    this.entries = const [],
    this.filter = LedgerFilter.all,
    this.offset = 0,
    this.hasMore = false,
    this.error,
  });
}

/// Loads ledger pages without ever fetching the whole table.
final AsyncNotifierProvider<LedgerController, LedgerViewState> ledgerControllerProvider = AsyncNotifierProvider<LedgerController, LedgerViewState>(
  LedgerController.new,
);

/// Presentation state holder for the ledger screen.
class LedgerController extends AsyncNotifier<LedgerViewState> {
  /// Rows requested per page.
  static const int pageSize = 20;

  LedgerRepository get _ledger => ref.watch(ledgerRepositoryProvider);

  @override
  Future<LedgerViewState> build() async {
    final entries = await _fetch(LedgerFilter.all, 0);
    return LedgerViewState(
      entries: entries,
      hasMore: entries.length == pageSize,
    );
  }

  /// Changes the slice and restarts pagination.
  Future<void> setFilter(LedgerFilter filter) async {
    final entries = await _fetch(filter, 0);
    state = AsyncData(
      LedgerViewState(
        entries: entries,
        filter: filter,
        hasMore: entries.length == pageSize,
      ),
    );
  }

  /// Appends the next page of the current slice.
  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore) return;
    final next = await _fetch(current.filter, current.offset);
    state = AsyncData(
      LedgerViewState(
        entries: [...current.entries, ...next],
        filter: current.filter,
        offset: current.offset + next.length,
        hasMore: next.length == pageSize,
      ),
    );
  }

  /// Dismisses the current error banner.
  void clearError() {
    final value = state.value;
    if (value != null) {
      state = AsyncData(
        LedgerViewState(
          entries: value.entries,
          filter: value.filter,
          offset: value.offset,
          hasMore: value.hasMore,
        ),
      );
    }
  }

  Future<List<LedgerEntry>> _fetch(LedgerFilter filter, int offset) async {
    switch (filter) {
      case LedgerFilter.all:
        final rows = await _ledger.getHistory(limit: pageSize, offset: offset);
        return rows.reversed.toList();
      case LedgerFilter.earned:
        return _ledger.getByType(
          EntryType.taskCompletion,
          limit: pageSize,
          offset: offset,
        );
      case LedgerFilter.spent:
        return _ledger.getByType(
          EntryType.shopPurchase,
          limit: pageSize,
          offset: offset,
        );
      case LedgerFilter.freezes:
        return _ledger.getByType(
          EntryType.freeze,
          limit: pageSize,
          offset: offset,
        );
    }
  }
}
