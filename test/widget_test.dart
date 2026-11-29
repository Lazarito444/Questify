import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:questify/data/database/app_database.dart';
import 'package:questify/main.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/providers.dart';
import 'package:questify/presentation/widgets/console_nav.dart';

void main() {
  testWidgets('renders the quest route shell', (WidgetTester tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: TranslationProvider(child: const QuestifyApp()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Today\'s route'), findsOneWidget);
    expect(find.byType(ConsoleNav), findsOneWidget);
  });
}
