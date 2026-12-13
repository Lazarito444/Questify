import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// Raw palette, 1:1 with the Questify design canvas.
///
/// Naming: `x` = fill, `xEdge` = the darker 3D "ledge" under a bouncy
/// surface, `xText` = shade that passes 4.5:1 on white / its tint,
/// `xTint` = light background of the same hue.
abstract final class QuestifyColors {
  // Brand / primary
  static const violet = Color(0xFF6A3DF0);
  static const violetEdge = Color(0xFF4B22C4);
  static const violetText = Color(0xFF5B2FE0);
  static const violetTint = Color(0xFFEFE9FF);
  static const violetSelected = Color(0xFFF4F0FF);
  static const violetOnDark = Color(0xFFE9E2FF);
  static const violetRingTrack = Color(0xFF8B67F5);
  static const violetDashed = Color(0xFFB9A6F7);

  // Coins
  static const gold = Color(0xFFFFC233);
  static const goldEdge = Color(0xFFE09B00);
  static const goldInk = Color(0xFF3B2A00);
  static const goldText = Color(0xFF8A6500);
  static const goldTint = Color(0xFFFFF4D1);
  static const coinFace = Color(0xFFFFE08A);
  static const coinMark = Color(0xFFB37A00);

  // Streak / flame
  static const orange = Color(0xFFFF7A1A);
  static const orangeEdge = Color(0xFFD95A00);
  static const orangeText = Color(0xFFA84A00);
  static const orangeTint = Color(0xFFFFEBDC);
  static const orangeSoft = Color(0xFFFFF6EF);
  static const flameChip = Color(0xFFFFF1E6);
  static const flameChipText = Color(0xFFB4470A);

  // Success (habit done)
  static const green = Color(0xFF1FA855);
  static const greenEdge = Color(0xFF15803D);
  static const greenTint = Color(0xFFE2F7EA);
  static const greenText = Color(0xFF137A39);

  /// Ledge under [greenEdge] when it is used as a button fill with white text
  /// (bright [green] + white text is only 3.1:1).
  static const greenDeep = Color(0xFF0E5E2C);

  // Info (one-time tasks)
  static const blue = Color(0xFF1CB0F6);
  static const blueEdge = Color(0xFF0A8BC7);
  static const blueText = Color(0xFF0A6E9E);
  static const blueTint = Color(0xFFE3F5FE);
  static const blueSoft = Color(0xFFF3F8FF);
  static const blueBorder = Color(0xFFBFDDF7);
  static const blueMuted = Color(0xFF5A6B80);

  // Accents used by habit / reward tiles
  static const pink = Color(0xFFE8336B);
  static const pinkText = Color(0xFFC42A5C);
  static const pinkTint = Color(0xFFFFE6EE);
  static const red = Color(0xFFB3260A);
  static const redTint = Color(0xFFFFE3DA);
  static const teal = Color(0xFF0F766E);
  static const tealTint = Color(0xFFDDF5F2);

  // Neutrals (light)
  static const ink = Color(0xFF1F1B2E);
  static const muted = Color(0xFF5E5B70);
  static const muted2 = Color(0xFF6B6880);
  static const placeholder = Color(0xFF8A879B);
  static const border = Color(0xFFE8E6F0);
  static const borderStrong = Color(0xFFD9D6E6);
  static const borderDashed = Color(0xFFC9C4DE);
  static const soft = Color(0xFFF1F0F5);
  static const field = Color(0xFFF7F7FA);
  static const divider = Color(0xFFEFEDF5);
  static const white = Color(0xFFFFFFFF);

  // Neutrals (dark) — from the Settings artboard's dark preview
  static const darkBg = Color(0xFF15131D);
  static const darkCard = Color(0xFF1F1C2B);
  static const darkSoft = Color(0xFF2A2639);
  static const darkBorder = Color(0xFF36314A);
  static const darkText = Color(0xFFF4F2FA);
  static const darkMuted = Color(0xFFABA7BF);
  static const darkSelected = Color(0xFF2C2547);
  static const darkAccentText = Color(0xFFB9A3FF);
  static const darkWarn = Color(0xFFFF9A80);
}

/// A fill + readable foreground pair used for icon tiles, swatches, chips.
@immutable
class QuestifyTone {
  const QuestifyTone(this.color, this.tint);

  /// Foreground (icon stroke / text). Meets 4.5:1 on [tint].
  final Color color;

  /// Background tile.
  final Color tint;

  static const violet = QuestifyTone(QuestifyColors.violetText, QuestifyColors.violetTint);
  static const pink = QuestifyTone(QuestifyColors.pinkText, QuestifyColors.pinkTint);
  static const orange = QuestifyTone(QuestifyColors.orangeText, QuestifyColors.orangeTint);
  static const green = QuestifyTone(QuestifyColors.greenText, QuestifyColors.greenTint);
  static const teal = QuestifyTone(QuestifyColors.teal, QuestifyColors.tealTint);
  static const blue = QuestifyTone(QuestifyColors.blueText, QuestifyColors.blueTint);
  static const red = QuestifyTone(QuestifyColors.red, QuestifyColors.redTint);
  static const gold = QuestifyTone(QuestifyColors.goldText, QuestifyColors.goldTint);

  /// Preset swatches offered by the reward colour picker, in canvas order.
  static const presets = <QuestifyTone>[violet, pink, orange, green, teal, blue];

  @override
  bool operator ==(Object other) => other is QuestifyTone && other.color == color && other.tint == tint;

  @override
  int get hashCode => Object.hash(color, tint);
}
