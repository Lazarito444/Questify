import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/enums/task_type.dart';
import 'package:questify/domain/repositories/repository.dart';

/// Repository interface for [Task] persistence.
abstract class TaskRepository implements Repository<Task> {
  /// Returns all tasks matching the given [type].
  Future<List<Task>> getByType(TaskType type);

  /// Atomically persists a task completion and its payout entry.
  ///
  /// Updates [task] state and inserts [payout] into the ledger inside a single
  /// transaction. Optionally updates [updatedSettings] (e.g. freeze charges).
  Future<void> completeTaskWithPayout(
    Task task,
    LedgerEntry payout, {
    UserSettings? updatedSettings,
  });
}
