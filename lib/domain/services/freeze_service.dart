import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/enums/entry_type.dart';
import 'package:questify/domain/ports/id_generator.dart';
import 'package:questify/domain/repositories/ledger_repository.dart';
import 'package:questify/domain/repositories/user_settings_repository.dart';

/// Pure domain service that consumes streak-freeze charges.
///
/// A freeze is recorded as a zero-value [EntryType.freeze] ledger entry so
/// the ledger remains a complete audit trail of balance-affecting decisions.
class FreezeService {
  final UserSettingsRepository _settingsRepo;
  final LedgerRepository _ledgerRepo;
  final IdGenerator _ids;

  /// Wires the settings, ledger and identifier port used for freezes.
  FreezeService(this._settingsRepo, this._ledgerRepo, this._ids);

  /// Returns recent freeze entries, most recent first.
  Future<List<LedgerEntry>> getHistory({int? limit, int? offset}) => _ledgerRepo.getByType(EntryType.freeze, limit: limit, offset: offset);

  /// Consumes one charge and appends its freeze entry atomically.
  ///
  /// Returns [Result.failure] with [ErrorCodes.noFreezeCharges] when the user
  /// has no charges left; no entry is written in that case.
  Future<Result<UserSettings>> consumeCharge() async {
    final settings = await _settingsRepo.getCurrent();
    if (settings.freezeCharges <= 0) {
      return Result.failure(const AppError(code: ErrorCodes.noFreezeCharges));
    }

    final entry = LedgerEntry(
      id: _ids.generate(),
      entryType: EntryType.freeze,
      baseAmount: 0,
      finalAmount: 0,
      appliedMultiplier: 1.0,
      createdAt: DateTime.now().toUtc(),
    );
    return _settingsRepo.consumeFreezeCharge(settings, entry);
  }
}
