import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questify/domain/entities/user_settings.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/services_provider.dart';

/// Holds the persisted [UserSettings] row (theme, locale, onboarding).
final appSettingsControllerProvider = AsyncNotifierProvider<AppSettingsController, UserSettings>(AppSettingsController.new);

/// Loads and mutates user settings; every write goes through the repository.
class AppSettingsController extends AsyncNotifier<UserSettings> {
  @override
  Future<UserSettings> build() async {
    final current = await ref.watch(userSettingsRepositoryProvider).getCurrent();
    // Stored locale wins over the device seed from main(), so slang strings
    // and MaterialApp locale agree after a restart.
    if (LocaleSettings.currentLocale.languageCode != current.localeCode) {
      await LocaleSettings.instance.setLocaleRaw(current.localeCode);
    }
    // Re-apply the daily reminder so it survives reboots/app updates.
    // Fire-and-forget: scheduling must never block settings from resolving.
    final t = LocaleSettings.instance.currentTranslations;
    unawaited(ref.read(reminderServiceProvider).sync(current, title: t.notification.title, body: t.notification.body));
    return current;
  }

  /// Persists the theme preference ('light', 'dark' or 'system').
  Future<void> setThemeMode(String themeMode) => _update((s) => s.copyWith(themeMode: themeMode));

  /// Persists the locale and switches slang's active locale to match.
  Future<void> setLocaleCode(String localeCode) async {
    await _update((s) => s.copyWith(localeCode: localeCode));
    await LocaleSettings.instance.setLocaleRaw(localeCode);
  }

  /// Marks onboarding as finished so the shell goes straight to Today.
  Future<void> markOnboardingCompleted() => _update((s) => s.copyWith(onboardingCompleted: true));

  /// Reloads after an external writer (backup export/import) changed the row.
  Future<void> reload() async {
    state = AsyncData(await ref.read(userSettingsRepositoryProvider).getCurrent());
  }

  Future<void> _update(UserSettings Function(UserSettings settings) change) async {
    final current = state.value;
    if (current == null) return;
    final updated = change(current);
    await ref.read(userSettingsRepositoryProvider).save(updated);
    state = AsyncData(updated);
  }
}
