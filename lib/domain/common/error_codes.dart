/// Central registry of error codes used across domain services.
///
/// Every string constant corresponds to a key in the i18n translation files
/// under `error.*`. Referencing via this class prevents typos and keeps
/// codes discoverable.
class ErrorCodes {
  ErrorCodes._();

  /// Purchase rejected because the ledger balance is below the reward cost.
  static const insufficientBalance = 'insufficientBalance';

  /// Purchase rejected because the reward is still within its cooldown window.
  static const rewardOnCooldown = 'rewardOnCooldown';

  /// A one-time task cannot be completed twice.
  static const taskAlreadyCompleted = 'taskAlreadyCompleted';

  /// A habit was already logged for the current logical date.
  static const habitAlreadyCompletedToday = 'habitAlreadyCompletedToday';

  /// Fallback for failures that have no specific code.
  static const unknown = 'unknown';
}
