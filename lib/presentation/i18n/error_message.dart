import 'package:intl/intl.dart';
import 'package:questify/domain/common/app_error.dart';
import 'package:questify/domain/common/error_codes.dart';
import 'package:questify/presentation/i18n/translations.g.dart';

/// Formats a domain [AppError] into the message shown to the user.
///
/// The domain only supplies stable codes and raw values; choosing the words
/// and the locale-aware date format belongs here, never in a service.
String errorMessage(AppError error, {Translations? translations}) {
  final t = translations ?? LocaleSettings.instance.currentTranslations;
  final locale = LocaleSettings.currentLocale.languageCode;

  switch (error.code) {
    case ErrorCodes.insufficientBalance:
      return t.error.insufficientBalance(
        need: error.params['need'] ?? 0,
        have: error.params['have'] ?? 0,
      );
    case ErrorCodes.rewardOnCooldown:
      final availableAt = error.params['availableAt'];
      final formatted = availableAt is DateTime ? DateFormat.yMMMd(locale).add_Hm().format(availableAt.toLocal()) : '$availableAt';
      return t.error.rewardOnCooldown(availableAt: formatted);
    case ErrorCodes.taskAlreadyCompleted:
      return t.error.taskAlreadyCompleted;
    case ErrorCodes.habitAlreadyCompletedToday:
      return t.error.habitAlreadyCompletedToday;
    case ErrorCodes.noFreezeCharges:
      return t.error.noFreezeCharges;
    case ErrorCodes.invalidBaseReward:
      return t.error.invalidBaseReward(
        min: error.params['min'] ?? 1,
        max: error.params['max'] ?? 100,
      );
    case ErrorCodes.invalidRewardCost:
      return t.error.invalidRewardCost;
    case ErrorCodes.invalidBackup:
      return t.error.invalidBackup;
    case ErrorCodes.notificationsDenied:
      return t.error.notificationsDenied;
    case ErrorCodes.invalidTaskTitle:
      return t.newQuest.titleRequired;
    case ErrorCodes.invalidRewardTitle:
      return t.newReward.titleRequired;
    default:
      return t.error.unknown;
  }
}
