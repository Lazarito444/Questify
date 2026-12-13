import 'dart:convert';

import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/completion.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/reward.dart';
import 'package:questify/domain/entities/task.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/enums/backup_mode.dart';
import 'package:questify/domain/repositories/completion_repository.dart';
import 'package:questify/domain/repositories/ledger_repository.dart';
import 'package:questify/domain/repositories/reward_repository.dart';
import 'package:questify/domain/repositories/task_repository.dart';
import 'package:questify/domain/repositories/user_settings_repository.dart';

/// One JSON backup/restore of the whole local dataset (PNG 11).
///
/// File picking and sharing stay in presentation; this service owns the
/// document shape: exports stamp `lastExportedAt`, merge skips ids that are
/// already present (coins stay), replace clears children before parents so
/// ledger/completion references always point at existing rows.
class BackupService {
  final TaskRepository _tasks;
  final RewardRepository _rewards;
  final CompletionRepository _completions;
  final LedgerRepository _ledger;
  final UserSettingsRepository _settings;

  /// Wires every repository the backup spans.
  BackupService(this._tasks, this._rewards, this._completions, this._ledger, this._settings);

  /// Backup document version written by [exportJson].
  static const documentVersion = 1;

  /// Serializes all tasks, rewards, completions, ledger entries and settings.
  Future<String> exportJson() async {
    final tasks = await _tasks.getAll();
    final rewards = await _rewards.getAll();
    final completions = await _completions.getAll();
    final entries = await _ledger.getHistory();
    final settings = await _settings.getCurrent();
    final now = DateTime.now().toUtc();
    await _settings.save(settings.copyWith(lastExportedAt: now));
    return jsonEncode({
      'app': 'questify',
      'version': documentVersion,
      'exportedAt': now.toIso8601String(),
      'tasks': tasks.map((t) => t.toJson()).toList(),
      'rewards': rewards.map((r) => r.toJson()).toList(),
      'completions': completions.map((c) => c.toJson()).toList(),
      'ledger': entries.map((e) => e.toJson()).toList(),
      'settings': settings.copyWith(lastExportedAt: now).toJson(),
    });
  }

  /// Restores a document written by [exportJson].
  ///
  /// Returns the number of imported records, or an `invalidBackup` failure
  /// when the source is not a readable Questify backup.
  Future<Result<int>> importJson(String source, BackupMode mode) async {
    final ParsedBackup parsed;
    try {
      parsed = _parse(source);
    } on FormatException {
      return Result.failure(const AppError(code: ErrorCodes.invalidBackup));
    } catch (_) {
      return Result.failure(const AppError(code: ErrorCodes.invalidBackup));
    }

    try {
      var imported = 0;
      if (mode == BackupMode.replace) {
        imported += await _replaceAll(parsed);
      } else {
        imported += await _mergeMissing(parsed);
      }
      return Result.success(imported);
    } catch (_) {
      return Result.failure(const AppError(code: ErrorCodes.invalidBackup));
    }
  }

  Future<int> _replaceAll(ParsedBackup parsed) async {
    for (final completion in await _completions.getAll()) {
      await _completions.delete(completion.id);
    }
    await _ledger.clearAll();
    for (final task in await _tasks.getAll()) {
      await _tasks.delete(task.id);
    }
    for (final reward in await _rewards.getAll()) {
      await _rewards.delete(reward.id);
    }
    final current = await _settings.getCurrent();

    var imported = 0;
    for (final task in parsed.tasks) {
      await _tasks.save(task);
      imported++;
    }
    for (final reward in parsed.rewards) {
      await _rewards.save(reward);
      imported++;
    }
    for (final completion in parsed.completions) {
      await _completions.save(completion);
      imported++;
    }
    for (final entry in parsed.ledger) {
      await _ledger.addEntry(entry);
      imported++;
    }
    if (parsed.settings != null) {
      await _settings.delete(current.id);
      await _settings.save(parsed.settings!);
      imported++;
    }
    return imported;
  }

  Future<int> _mergeMissing(ParsedBackup parsed) async {
    final taskIds = (await _tasks.getAll()).map((t) => t.id).toSet();
    final rewardIds = (await _rewards.getAll()).map((r) => r.id).toSet();
    final completionIds = (await _completions.getAll()).map((c) => c.id).toSet();
    final entryIds = (await _ledger.getHistory()).map((e) => e.id).toSet();

    var imported = 0;
    for (final task in parsed.tasks) {
      if (taskIds.contains(task.id)) continue;
      await _tasks.save(task);
      imported++;
    }
    for (final reward in parsed.rewards) {
      if (rewardIds.contains(reward.id)) continue;
      await _rewards.save(reward);
      imported++;
    }
    for (final completion in parsed.completions) {
      if (completionIds.contains(completion.id)) continue;
      await _completions.save(completion);
      imported++;
    }
    for (final entry in parsed.ledger) {
      if (entryIds.contains(entry.id)) continue;
      await _ledger.addEntry(entry);
      imported++;
    }
    return imported;
  }

  ParsedBackup _parse(String source) {
    final decoded = jsonDecode(source);
    if (decoded is! Map<String, dynamic>) throw const FormatException('backup root is not an object');
    if (decoded['app'] != 'questify') throw const FormatException('not a questify backup');
    final version = (decoded['version'] as num?)?.toInt() ?? 0;
    if (version < 1 || version > documentVersion) throw const FormatException('unsupported backup version');

    List<T> records<T>(String key, T Function(Map<String, dynamic>) fromJson) {
      final raw = decoded[key];
      if (raw == null) return const [];
      if (raw is! List) throw FormatException('backup "$key" is not a list');
      return raw.map((item) {
        if (item is! Map) throw const FormatException('backup record is not an object');
        return fromJson(item.cast<String, dynamic>());
      }).toList();
    }

    final rawSettings = decoded['settings'];
    return (
      tasks: records<Task>('tasks', Task.fromJson),
      rewards: records<Reward>('rewards', Reward.fromJson),
      completions: records<Completion>('completions', Completion.fromJson),
      ledger: records<LedgerEntry>('ledger', LedgerEntry.fromJson),
      settings: rawSettings is Map ? UserSettings.fromJson(rawSettings.cast<String, dynamic>()) : null,
    );
  }
}

/// Decoded backup document handed between parse and apply steps.
typedef ParsedBackup = ({
  List<Task> tasks,
  List<Reward> rewards,
  List<Completion> completions,
  List<LedgerEntry> ledger,
  UserSettings? settings,
});
