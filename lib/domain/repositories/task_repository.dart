import 'package:questify/domain/entities/completion.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/domain/repositories/repository.dart';

/// Repository interface for [Task] persistence.
abstract class TaskRepository implements Repository<Task> {
  /// Returns all tasks matching the given [type].
  Future<List<Task>> getByType(TaskType type, {int? limit, int? offset});

  /// Atomically persists a task completion, its payout and history record.
  ///
  /// Updates [task] state, inserts [payout] into the ledger and records
  /// [completion] for the calendar inside a single transaction. Optionally
  /// updates [updatedSettings] (e.g. freeze charges).
  Future<void> completeTaskWithPayout(
    Task task,
    LedgerEntry payout,
    Completion completion, {
    UserSettings? updatedSettings,
  });
}
