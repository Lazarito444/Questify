import 'package:questify/domain/common/result.dart';
import 'package:questify/domain/entities/ledger_entry.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/domain/repositories/repository.dart';

/// Repository interface for [UserSettings] persistence.
abstract class UserSettingsRepository implements Repository<UserSettings> {
  /// Returns the singleton settings row, creating it when absent.
  Future<UserSettings> getCurrent();

  /// Decrements a charge and appends [freezeEntry] in one transaction.
  ///
  /// Returns a failure without writing anything when no charge is available.
  Future<Result<UserSettings>> consumeFreezeCharge(
    UserSettings settings,
    LedgerEntry freezeEntry,
  );
}
