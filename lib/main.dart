import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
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

/// Root widget: one theme, one locale source, one shell.
class QuestifyApp extends StatelessWidget {
  /// Creates the root widget.
  const QuestifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Questify',
      theme: AppTheme.light,
      locale: LocaleSettings.currentLocale.flutterLocale,
      supportedLocales: AppLocaleUtils.supportedLocales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: const AppShell(),
    );
  }
}
