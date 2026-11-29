import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/entities/completion.dart';
import 'package:questify/domain/services/completion_service.dart';
import 'package:questify/domain/services/task_service.dart';
import 'package:questify/presentation/providers/providers.dart';

/// One completion rendered in the selected-day panel.
class CalendarCompletion {
  /// Human-readable quest title.
  final String title;

  /// Instant at which the completion was recorded.
  final DateTime completedAt;

  /// Creates a calendar row.
  const CalendarCompletion({required this.title, required this.completedAt});
}

/// Immutable view state for the calendar screen.
class CalendarViewState {
  /// First day of the displayed month.
  final DateTime month;

  /// Logical dates with at least one completion in that month.
  final Set<String> activeDates;

  /// Date currently open in the detail panel, or null.
  final String? selectedDate;

  /// Completions on [selectedDate].
  final List<CalendarCompletion> selectedEntries;

  /// Last failed action, if any.
  final AppError? error;

  /// Creates a calendar view state.
  const CalendarViewState({
    required this.month,
    this.activeDates = const <String>{},
    this.selectedDate,
    this.selectedEntries = const [],
    this.error,
  });
}

/// Loads completion history and projects it onto a month grid.
final AsyncNotifierProvider<CalendarController, CalendarViewState> calendarControllerProvider = AsyncNotifierProvider<CalendarController, CalendarViewState>(
  CalendarController.new,
);

/// Presentation state holder for the calendar screen.
class CalendarController extends AsyncNotifier<CalendarViewState> {
  CompletionService get _completions => ref.read(completionServiceProvider);
  TaskService get _tasks => ref.read(taskServiceProvider);

  DateTime _currentMonth() {
    final now = DateTime.now();
    return DateTime(now.year, now.month);
  }

  @override
  Future<CalendarViewState> build() async {
    final month = _currentMonth();
    final today = ref.read(todayProvider);
    final activeDates = await _datesFor(month);
    final entries = await _entriesFor(today);
    return CalendarViewState(
      month: month,
      activeDates: activeDates,
      selectedDate: today,
      selectedEntries: entries,
    );
  }

  /// Moves the grid one month forward or backward.
  Future<void> shiftMonth(int delta) async {
    final current = state.value;
    final baseMonth = current?.month ?? _currentMonth();
    final month = DateTime(baseMonth.year, baseMonth.month + delta);
    final activeDates = await _datesFor(month);
    state = AsyncData(CalendarViewState(month: month, activeDates: activeDates));
  }

  /// Opens the detail panel for a logical date.
  Future<void> selectDate(String date) async {
    final current = state.value;
    final entries = await _entriesFor(date);
    final activeDates = current?.activeDates ?? await _datesFor(_currentMonth());
    state = AsyncData(
      CalendarViewState(
        month: current?.month ?? _currentMonth(),
        activeDates: activeDates,
        selectedDate: date,
        selectedEntries: entries,
      ),
    );
  }

  /// Reloads the current month after a completion was logged elsewhere.
  Future<void> refresh() async {
    final current = state.value;
    if (current == null) return;
    final activeDates = await _datesFor(current.month);
    final selected = current.selectedDate;
    final entries = selected == null ? <CalendarCompletion>[] : await _entriesFor(selected);
    state = AsyncData(
      CalendarViewState(
        month: current.month,
        activeDates: activeDates,
        selectedDate: selected,
        selectedEntries: entries,
        error: current.error,
      ),
    );
  }

  /// Dismisses the current error banner.
  void clearError() {
    final value = state.value;
    if (value != null) {
      state = AsyncData(
        CalendarViewState(
          month: value.month,
          activeDates: value.activeDates,
          selectedDate: value.selectedDate,
          selectedEntries: value.selectedEntries,
        ),
      );
    }
  }

  Future<Set<String>> _datesFor(DateTime month) {
    final formatter = DateFormat('yyyy-MM-dd');
    final from = formatter.format(DateTime(month.year, month.month));
    final to = formatter.format(DateTime(month.year, month.month + 1, 0));
    return _completions.activeDates(from, to);
  }

  Future<List<CalendarCompletion>> _entriesFor(String date) async {
    final completions = await _completions.forDate(date);
    final titles = await _titlesFor(completions);
    return [
      for (final completion in completions)
        CalendarCompletion(
          title: titles[completion.taskId] ?? completion.taskId,
          completedAt: completion.completedAt,
        ),
    ];
  }

  Future<Map<String, String>> _titlesFor(List<Completion> completions) async {
    if (completions.isEmpty) return const <String, String>{};
    final tasks = await _tasks.getAll();
    return {for (final task in tasks) task.id: task.title};
  }
}
