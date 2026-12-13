import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/questify_ui.dart';

/// Resolves a stored icon id to the SVG path the kit renders.
///
/// Habit glyphs (`run`, `water`, `meditate`, ...) live in [QuestifyIcons]; every
/// other id is looked up in the 32-icon reward library.
String iconPathFor(String iconId) => switch (iconId) {
  'run' => QuestifyIcons.run,
  'water' => QuestifyIcons.water,
  'meditate' => QuestifyIcons.meditate,
  'flame' => QuestifyIcons.flame,
  'check' => QuestifyIcons.check,
  'edit' => QuestifyIcons.edit,
  'moon' => QuestifyIcons.moon,
  'sun' => QuestifyIcons.sun,
  'book' => QuestifyIconLibrary.byId('book').path,
  _ => QuestifyIconLibrary.byId(iconId).path,
};

/// Rebuilds a [QuestifyTone] from stored ARGB values, or [fallback] when unset (0).
QuestifyTone toneFor(int colorValue, int tintValue, QuestifyTone fallback) {
  if (colorValue == 0 || tintValue == 0) return fallback;
  return QuestifyTone(Color(colorValue), Color(tintValue));
}
