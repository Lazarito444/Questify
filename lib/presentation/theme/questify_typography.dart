import 'package:material_ui/material_ui.dart';

/// Type scale. Display = Baloo 2 (800), UI = Nunito.
///
/// Colours are left null so they inherit from [DefaultTextStyle] / theme.
/// Both families ship as bundled variable fonts (assets/fonts), so weights
/// are applied through [FontVariation] ('wght' axis) instead of downloads.
abstract final class QuestifyText {
  static TextStyle _baloo(double size, double height) => TextStyle(
    fontFamily: 'Baloo2',
    fontSize: size,
    height: height / size,
    fontWeight: FontWeight.w800,
    fontVariations: const [FontVariation('wght', 800)],
  );

  static TextStyle _nunito(double size, FontWeight w, [double? height]) => TextStyle(
    fontFamily: 'Nunito',
    fontSize: size,
    fontWeight: w,
    fontVariations: [FontVariation('wght', w.value.toDouble())],
    height: height == null ? null : height / size,
  );

  // Display (Baloo 2)
  static TextStyle get hero => _baloo(44, 50); // Habit detail "16-day streak"
  static TextStyle get screenTitle => _baloo(30, 36); // "Today", "Rewards"
  static TextStyle get pageTitle => _baloo(28, 34); // "New quest", "Settings"
  static TextStyle get sheetTitle => _baloo(22, 28);
  static TextStyle get section => _baloo(20, 26); // "Habits", "One-time tasks"
  static TextStyle get number => _baloo(22, 26); // stepper / coin values

  // UI (Nunito)
  static TextStyle get cardTitle => _nunito(16, FontWeight.w800, 20);
  static TextStyle get body => _nunito(16, FontWeight.w600, 22);
  static TextStyle get button => _nunito(17, FontWeight.w900);
  static TextStyle get buttonSm => _nunito(15, FontWeight.w900);
  static TextStyle get label => _nunito(14, FontWeight.w900);
  static TextStyle get caption => _nunito(13, FontWeight.w700, 18);
  static TextStyle get captionStrong => _nunito(13, FontWeight.w800);
  static TextStyle get micro => _nunito(12, FontWeight.w800);
  static TextStyle get microStrong => _nunito(12, FontWeight.w900);

  static TextTheme textTheme(Color ink, Color muted) {
    // Adapted for material_ui: GoogleFonts returns Flutter's TextTheme type,
    // material_ui has its own. Every slot is overridden below, so the base
    // theme only needs to exist.
    const base = TextTheme();
    return base.copyWith(
      displaySmall: hero.copyWith(color: ink),
      headlineLarge: screenTitle.copyWith(color: ink),
      headlineMedium: pageTitle.copyWith(color: ink),
      headlineSmall: sheetTitle.copyWith(color: ink),
      titleLarge: section.copyWith(color: ink),
      titleMedium: cardTitle.copyWith(color: ink),
      titleSmall: label.copyWith(color: ink),
      bodyLarge: body.copyWith(color: ink),
      bodyMedium: caption.copyWith(color: muted),
      bodySmall: micro.copyWith(color: muted),
      labelLarge: buttonSm,
      labelMedium: label.copyWith(color: ink),
      labelSmall: microStrong.copyWith(color: muted),
    );
  }
}
