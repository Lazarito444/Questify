import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/theme/app_tokens.dart';

/// Builds the single theme used by every screen.
abstract final class AppTheme {
  /// The light field-console theme.
  static ThemeData get light {
    final colors = const ColorScheme(
      brightness: Brightness.light,
      primary: AppTokens.cobalt,
      onPrimary: AppTokens.paper,
      primaryContainer: AppTokens.brass,
      onPrimaryContainer: AppTokens.ink,
      secondary: AppTokens.moss,
      onSecondary: AppTokens.paper,
      secondaryContainer: AppTokens.slot,
      onSecondaryContainer: AppTokens.ink,
      surface: AppTokens.paper,
      onSurface: AppTokens.ink,
      error: AppTokens.rust,
      onError: AppTokens.paper,
      onSurfaceVariant: AppTokens.inkSoft,
      outline: AppTokens.line,
      outlineVariant: AppTokens.line,
      shadow: AppTokens.ink,
      scrim: AppTokens.ink,
      inverseSurface: AppTokens.console,
      onInverseSurface: AppTokens.paper,
      inversePrimary: AppTokens.brass,
      surfaceTint: AppTokens.cobalt,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colors,
      scaffoldBackgroundColor: AppTokens.console,
      canvasColor: AppTokens.paper,
      textTheme: _textTheme(),
      splashFactory: InkRipple.splashFactory,
      dividerTheme: const DividerThemeData(
        color: AppTokens.line,
        space: 1,
        thickness: 1,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppTokens.console,
        foregroundColor: AppTokens.paper,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppTokens.console,
          foregroundColor: AppTokens.paper,
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(horizontal: AppTokens.space4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
          ),
          textStyle: const TextStyle(
            fontFamily: AppTokens.displayFont,
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppTokens.ink,
          side: const BorderSide(color: AppTokens.console, width: 1.5),
          minimumSize: const Size(64, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: AppTokens.ink,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppTokens.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppTokens.space4,
          vertical: AppTokens.space3,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
          borderSide: const BorderSide(color: AppTokens.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
          borderSide: const BorderSide(color: AppTokens.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
          borderSide: const BorderSide(color: AppTokens.cobalt, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
          borderSide: const BorderSide(color: AppTokens.rust),
        ),
        labelStyle: const TextStyle(color: AppTokens.inkSoft),
        hintStyle: const TextStyle(color: AppTokens.inkSoft),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppTokens.paper,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: AppTokens.paper,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppTokens.radiusLg),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppTokens.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          side: const BorderSide(color: AppTokens.line),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppTokens.surface,
        selectedColor: AppTokens.brass,
        side: const BorderSide(color: AppTokens.line),
        labelStyle: const TextStyle(
          fontFamily: AppTokens.displayFont,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppTokens.ink,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
        ),
        padding: const EdgeInsets.symmetric(horizontal: AppTokens.space3),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppTokens.console,
        contentTextStyle: TextStyle(color: AppTokens.paper),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static TextTheme _textTheme() {
    final base = Typography.material2021().black;

    TextStyle sans(TextStyle? source, FontWeight weight, double size, double height, double spacing, Color color) {
      return (source ?? const TextStyle()).copyWith(
        fontFamily: AppTokens.displayFont,
        fontWeight: weight,
        fontVariations: [ui.FontVariation('wght', weight.value.toDouble())],
        fontSize: size,
        height: height,
        letterSpacing: spacing,
        color: color,
      );
    }

    TextStyle mono(TextStyle? source, FontWeight weight, double size, double spacing, Color color) {
      return (source ?? const TextStyle()).copyWith(
        fontFamily: AppTokens.monoFont,
        fontWeight: weight,
        fontSize: size,
        letterSpacing: spacing,
        color: color,
      );
    }

    return base.copyWith(
      displayLarge: sans(base.displayLarge, FontWeight.w700, 42, 0.98, -2.0, AppTokens.ink),
      headlineLarge: sans(base.headlineLarge, FontWeight.w700, 30, 1.05, -1.0, AppTokens.ink),
      headlineMedium: sans(base.headlineMedium, FontWeight.w700, 22, 1.12, -0.4, AppTokens.ink),
      titleLarge: sans(base.titleLarge, FontWeight.w700, 20, 1.2, -0.2, AppTokens.ink),
      titleMedium: sans(base.titleMedium, FontWeight.w600, 16, 1.3, 0, AppTokens.ink),
      bodyLarge: sans(base.bodyLarge, FontWeight.w400, 16, 1.45, 0, AppTokens.ink),
      bodyMedium: sans(base.bodyMedium, FontWeight.w400, 14, 1.45, 0, AppTokens.inkSoft),
      labelLarge: sans(base.labelLarge, FontWeight.w700, 14, 1.2, 0.3, AppTokens.ink),
      labelMedium: sans(base.labelMedium, FontWeight.w600, 12, 1.2, 0, AppTokens.inkSoft),
      labelSmall: mono(base.labelSmall, FontWeight.w700, 10, 1.5, AppTokens.inkSoft),
    );
  }
}
