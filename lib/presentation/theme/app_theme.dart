import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/questify_ui.dart';

/// App themes from the copied questify_ui kit (light/dark semantic tokens).
abstract final class AppTheme {
  /// Light theme ("Bright & Bouncy").
  static ThemeData get light => QuestifyThemeData.light();

  /// Dark theme.
  static ThemeData get dark => QuestifyThemeData.dark();
}
