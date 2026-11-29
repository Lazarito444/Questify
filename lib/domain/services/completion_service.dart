import 'package:questify/domain/entities/completion.dart';
import 'package:questify/domain/repositories/completion_repository.dart';

/// Pure domain service exposing completion history for calendar views.
class CompletionService {
  final CompletionRepository _completionRepo;

  /// Wires the repository holding the completion history.
  CompletionService(this._completionRepo);

  /// Returns completions recorded on [logicalDate] (`YYYY-MM-DD`).
  Future<List<Completion>> forDate(String logicalDate) => _completionRepo.getByDate(logicalDate);

  /// Returns a page of completions in the inclusive logical-date range.
  Future<List<Completion>> forRange(
    String from,
    String to, {
    int? limit,
    int? offset,
  }) => _completionRepo.getByDateRange(from, to, limit: limit, offset: offset);

  /// Returns the distinct dates with at least one completion in the range.
  ///
  /// This is the minimal projection a calendar needs to mark active days.
  Future<Set<String>> activeDates(String from, String to) async {
    final completions = await _completionRepo.getByDateRange(from, to);
    return completions.map((c) => c.logicalDate).toSet();
  }

  /// Returns a page of completions for a single task, most recent first.
  Future<List<Completion>> forTask(String taskId, {int? limit, int? offset}) => _completionRepo.getByTask(taskId, limit: limit, offset: offset);
}
