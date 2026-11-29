import 'package:material_ui/material_ui.dart';

/// Visual constants for the "field console" identity.
///
/// The app is a pocket instrument panel: deep painted metal around warm paper
/// cards, brass tokens, and rubber-stamped completions. Nothing here is a
/// decorative accent; every colour and radius maps to one of those materials.
abstract final class AppTokens {
  /// Painted metal shell behind every screen.
  static const Color console = Color(0xFF172B36);

  /// Raised painted metal used by the nav bar and tabs.
  static const Color consoleRaised = Color(0xFF24455A);

  /// Primary text colour, identical to [console] by design.
  static const Color ink = console;

  /// Secondary text on paper.
  static const Color inkSoft = Color(0xFF53636B);

  /// Warm paper sheet that fills the content area.
  static const Color paper = Color(0xFFF4EFE2);

  /// Lighter paper for raised slips and sheets.
  static const Color surface = Color(0xFFFFFAED);

  /// Recessed paper used for un-punched stations.
  static const Color slot = Color(0xFFE4DAC6);

  /// Warm hairline for rules and perforations.
  static const Color line = Color(0xFFCFC5B1);

  /// Electric cobalt used for route marks and primary actions.
  static const Color cobalt = Color(0xFF2C54D0);

  /// Brass token colour, also the active nav marker.
  static const Color brass = Color(0xFFF0B33D);

  /// Darker brass for pressed tokens.
  static const Color brassDeep = Color(0xFFC98920);

  /// Rubber-stamp green for completions.
  static const Color moss = Color(0xFF2F8068);

  /// Destructive red, reserved for delete actions.
  static const Color rust = Color(0xFFB4472E);

  /// Pure white for text on dark fills.
  static const Color white = Color(0xFFFFFFFF);

  /// Display and body face: geometric, slightly mechanical.
  static const String displayFont = 'SpaceGrotesk';

  /// Utility face for labels, figures and station codes.
  static const String monoFont = 'IBMPlexMono';

  /// Base spacing unit.
  static const double space1 = 4;

  /// Two-unit spacing.
  static const double space2 = 8;

  /// Three-unit spacing.
  static const double space3 = 12;

  /// Four-unit spacing.
  static const double space4 = 16;

  /// Six-unit spacing.
  static const double space5 = 24;

  /// Eight-unit spacing.
  static const double space6 = 32;

  /// Twelve-unit spacing for section breaks.
  static const double space7 = 48;

  /// Tight radius for controls; the paper itself stays mostly square.
  static const double radiusSm = 4;

  /// Default radius for slips and sheets.
  static const double radiusMd = 8;

  /// Radius of the paper sheet inside the metal shell.
  static const double radiusLg = 24;

  /// Short, intentional transition duration.
  static const Duration motionShort = Duration(milliseconds: 160);

  /// Slightly longer transition for stamps and sheets.
  static const Duration motionMedium = Duration(milliseconds: 240);

  /// Maximum content width so the console stays readable on wide screens.
  static const double maxContentWidth = 560;
}
