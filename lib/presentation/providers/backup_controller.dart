import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/enums/backup_mode.dart';
import 'package:questify/presentation/providers/app_settings_controller.dart';
import 'package:questify/presentation/providers/rewards_controller.dart';
import 'package:questify/presentation/providers/services_provider.dart';
import 'package:questify/presentation/providers/today_controller.dart';

/// Selected import mode on the Settings screen (Merge vs Replace all).
final importModeControllerProvider = NotifierProvider<ImportModeController, BackupMode>(ImportModeController.new);

/// Holds the Settings import-mode selection.
class ImportModeController extends Notifier<BackupMode> {
  @override
  BackupMode build() => BackupMode.merge;

  /// Selects merge or replace for the next import.
  void setMode(BackupMode mode) => state = mode;
}

/// File picking/sharing around [BackupService]; the service owns the JSON.
final backupControllerProvider = Provider<BackupController>((ref) => BackupController(ref));

/// Exports and imports Questify backup files.
class BackupController {
  /// Wires the controller to the provider graph.
  BackupController(this._ref);

  final Ref _ref;

  /// Exports the backup JSON through the platform save-file dialog.
  Future<Result<bool>> exportBackup() async {
    try {
      final json = await _ref.read(backupServiceProvider).exportJson();
      final stamp = DateTime.now().toUtc().toIso8601String().replaceAll(':', '-').split('.').first;
      final saved = await FilePicker.saveFile(
        fileName: 'questify-backup-$stamp.json',
        type: FileType.custom,
        allowedExtensions: ['json'],
        bytes: Uint8List.fromList(utf8.encode(json)),
      );
      if (saved == null) {
        return Result.failure(const AppError(code: ErrorCodes.invalidBackup, params: {'cancelled': true}));
      }
      await _ref.read(appSettingsControllerProvider.notifier).reload();
      return Result.success(true);
    } catch (_) {
      return Result.failure(const AppError(code: ErrorCodes.unknown));
    }
  }

  /// Picks a `.json` backup and restores it in the selected [mode].
  Future<Result<int>> importBackup(BackupMode mode) async {
    try {
      final picked = await FilePicker.pickFiles(type: FileType.custom, allowedExtensions: ['json'], withData: true);
      if (picked == null || picked.files.isEmpty) {
        return Result.failure(const AppError(code: ErrorCodes.invalidBackup, params: {'cancelled': true}));
      }
      final file = picked.files.single;
      final bytes = file.bytes ?? (file.path == null ? null : await File(file.path!).readAsBytes());
      if (bytes == null) return Result.failure(const AppError(code: ErrorCodes.invalidBackup));
      final source = utf8.decode(bytes);
      final result = await _ref.read(backupServiceProvider).importJson(source, mode);
      if (result.isSuccess) {
        await _ref.read(appSettingsControllerProvider.notifier).reload();
        _ref.invalidate(todayControllerProvider);
        _ref.invalidate(rewardsControllerProvider);
      }
      return result;
    } catch (_) {
      return Result.failure(const AppError(code: ErrorCodes.invalidBackup));
    }
  }
}
