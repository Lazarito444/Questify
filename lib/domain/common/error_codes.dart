/// Central registry of error codes used across domain services.
///
/// Every string constant corresponds to a key in the i18n translation files
/// under `error.*`. Referencing via this class prevents typos and keeps
/// codes discoverable.
class ErrorCodes {
  ErrorCodes._();

  static const insufficientBalance = 'insufficientBalance';
  static const rewardOnCooldown = 'rewardOnCooldown';
  static const taskAlreadyCompleted = 'taskAlreadyCompleted';
  static const habitAlreadyCompletedToday = 'habitAlreadyCompletedToday';
  static const unknown = 'unknown';
}
