import 'package:flutter/widgets.dart';

/// Spacing, radii, depths and motion. Values match the canvas in px.
abstract final class QuestifySpace {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 24.0;

  /// Screen gutter used on every artboard.
  static const gutter = 20.0;
  static const screen = EdgeInsets.fromLTRB(20, 16, 20, 16);
}

abstract final class QuestifyRadius {
  static const sm = Radius.circular(10);
  static const md = Radius.circular(14);
  static const lg = Radius.circular(18);
  static const xl = Radius.circular(24);
  static const sheet = Radius.circular(28);
  static const pill = Radius.circular(999);

  static const brSm = BorderRadius.all(sm);
  static const brMd = BorderRadius.all(md);
  static const brLg = BorderRadius.all(lg);
  static const brXl = BorderRadius.all(xl);
  static const brPill = BorderRadius.all(pill);
}

/// "Bouncy" ledge depth: the hard shadow offset under 3D surfaces.
abstract final class QuestifyDepth {
  static const chip = 3.0;
  static const card = 3.0;
  static const button = 4.0;
  static const cta = 5.0;
}

abstract final class QuestifyMotion {
  static const press = Duration(milliseconds: 90);
  static const toggle = Duration(milliseconds: 180);
  static const page = Duration(milliseconds: 280);
  static const curve = Curves.easeOutBack;
}

/// Minimum touch target used throughout the design.
const double kQuestifyMinTap = 44;
