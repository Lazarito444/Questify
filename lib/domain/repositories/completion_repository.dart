import 'package:questify/domain/entities/completion.dart';
import 'package:questify/domain/repositories/repository.dart';

/// Repository interface for completion history used by calendar views.
abstract class CompletionRepository implements Repository<Completion> {
  /// Returns completions recorded on [logicalDate] (`YYYY-MM-DD`).
  Future<List<Completion>> getByDate(String logicalDate);

  /// Returns completions in the inclusive logical-date range.
  Future<List<Completion>> getByDateRange(
    String from,
    String to, {
    int? limit,
    int? offset,
  });

  /// Returns completions for [taskId], most recent date first.
  Future<List<Completion>> getByTask(String taskId, {int? limit, int? offset});
}
