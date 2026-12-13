import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/main.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/database_provider.dart';
import 'package:questify/presentation/questify_ui.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await LocaleSettings.instance.setLocale(AppLocale.en);
  });

  testWidgets('onboarding skip lands on empty Today, then a created habit shows up', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
        child: TranslationProvider(child: const QuestifyApp()),
      ),
    );
    await tester.pumpAndSettle();

    // Onboarding step 1 (PNG 01).
    expect(find.text('Turn your day into a quest'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    // Empty Today state.
    expect(find.text('Nothing due today'), findsOneWidget);

    // Open New quest (PNG 09) via the shell "+" button (kit QuestifyBouncy, SVG icon).
    await tester.tap(find.byWidgetPredicate((w) => w is QuestifyBouncy && w.semanticLabel == 'Add quest'));
    await tester.pumpAndSettle();
    expect(find.text('New quest'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'e.g. Morning run'), 'Test habit');
    await tester.pump();

    // Type the base reward via the tappable coin pill dialog.
    await tester.tap(find.byWidgetPredicate((w) => w is QuestifyBouncy && w.semanticLabel == 'Enter amount'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, '25');
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(find.text('25'), findsWidgets);

    await tester.tap(find.text('Create habit'));
    await tester.pumpAndSettle();

    // Back on Today with the new habit listed.
    expect(find.text('Test habit'), findsOneWidget);
    expect(find.text('Today'), findsWidgets);

    // Misclick protection: tapping the check asks first; Cancel keeps it open.
    await tester.tap(find.bySemanticsLabel('Test habit'));
    await tester.pumpAndSettle();
    expect(find.text('Complete quest?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('+0 coins earned today'), findsOneWidget);

    // Confirming records the completion (+25 coins: typed base reward, streak 1).
    await tester.tap(find.bySemanticsLabel('Test habit'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Complete'));
    await tester.pumpAndSettle();
    expect(find.text('+25 coins earned today'), findsOneWidget);

    // Deleting from the editor (opened via habit detail) returns to Today,
    // not to the deleted habit's detail screen.
    await tester.tap(find.text('Test habit'));
    await tester.pumpAndSettle();
    expect(find.text('Delete quest'), findsNothing);
    await tester.tap(find.bySemanticsLabel('Edit quest'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete quest'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Test habit'), findsNothing);
    expect(find.text('Nothing due today'), findsOneWidget);

    // Language opens a sheet; picking Español switches the UI.
    await tester.tap(find.byWidgetPredicate((w) => w is QuestifyCircleButton && w.semanticLabel == 'Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Language'), findsWidgets);
    await tester.tap(find.text('Español'));
    await tester.pumpAndSettle();
    expect(find.text('Ajustes'), findsOneWidget);
  });
}
