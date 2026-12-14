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

  /// A streak-freeze charge was requested but none remain.
  static const noFreezeCharges = 'noFreezeCharges';

  /// A task reward fell outside the allowed `1..100` range.
  static const invalidBaseReward = 'invalidBaseReward';

  /// A reward cost was not a positive amount.
  static const invalidRewardCost = 'invalidRewardCost';

  /// An imported backup was not a readable Questify backup file.
  static const invalidBackup = 'invalidBackup';

  /// A quest was saved without a title (presentation editors validate this).
  static const invalidTaskTitle = 'invalidTaskTitle';

  /// A reward was saved without a title (presentation editors validate this).
  static const invalidRewardTitle = 'invalidRewardTitle';

  /// Notifications were denied at OS level, so the reminder cannot be enabled.
  static const notificationsDenied = 'notificationsDenied';

  /// Fallback for failures that have no specific code.
  static const unknown = 'unknown';
}
