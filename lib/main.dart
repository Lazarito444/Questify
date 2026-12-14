import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/app_settings_controller.dart';
import 'package:questify/presentation/screens/app_shell.dart';
import 'package:questify/presentation/theme/app_theme.dart';

/// Starts the app with its composition root and translation provider wired.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocaleSettings.instance.useDeviceLocale();
  runApp(
    ProviderScope(
      child: TranslationProvider(
        child: const QuestifyApp(),
      ),
    ),
  );
}

/// Root widget: theme mode and locale come from persisted user settings.
class QuestifyApp extends ConsumerWidget {
  /// Creates the root widget.
  const QuestifyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsControllerProvider).value;
    return MaterialApp(
      debugShowCheckedModeBanner: kDebugMode,
      title: 'Questify',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeModeOf(settings?.themeMode),
      locale: Locale(settings?.localeCode ?? LocaleSettings.currentLocale.languageCode),
      supportedLocales: AppLocaleUtils.supportedLocales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: const AppShell(),
    );
  }

  ThemeMode _themeModeOf(String? stored) => switch (stored) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };
}
