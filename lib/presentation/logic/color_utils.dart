import 'dart:math' as math;

import 'package:flutter/painting.dart';

import '../theme/questify_colors.dart';

/// Colour maths behind the custom reward colour picker.
abstract final class QuestifyColorUtils {
  /// Parses `RRGGBB` or `#RRGGBB`. Returns null when invalid.
  static Color? parseHex(String input) {
    final s = input.trim().replaceFirst('#', '');
    if (!RegExp(r'^[0-9a-fA-F]{6}$').hasMatch(s)) return null;
    return Color(0xFF000000 | int.parse(s, radix: 16));
  }

  static String toHex(Color c) {
    final v = c.toARGB32() & 0xFFFFFF;
    return v.toRadixString(16).padLeft(6, '0').toUpperCase();
  }

  /// WCAG 2.x contrast ratio.
  static double contrast(Color a, Color b) {
    final la = a.computeLuminance();
    final lb = b.computeLuminance();
    return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
  }

  /// Builds an icon colour + tile tint from any colour, darkening the icon
  /// colour until it reaches [minContrast] on the tint (the canvas uses 4.5).
  static ({QuestifyTone tone, bool adjusted}) toneFrom(Color source, {double minContrast = 4.5}) {
    final hsl = HSLColor.fromColor(source);
    final tile = HSLColor.fromAHSL(1, hsl.hue, hsl.saturation.clamp(0.40, 0.85).toDouble(), 0.93).toColor();
    var fg = source;
    var l = hsl.lightness;
    var adjusted = false;
    while (contrast(fg, tile) < minContrast && l > 0.05) {
      l -= 0.02;
      fg = hsl.withLightness(l).toColor();
      adjusted = true;
    }
    return (tone: QuestifyTone(fg, tile), adjusted: adjusted);
  }

  /// Tone for a hue picked on the slider (fixed saturation, readable shade).
  static QuestifyTone toneFromHue(double hue) => toneFrom(HSLColor.fromAHSL(1, hue % 360, 0.70, 0.34).toColor()).tone;
}
