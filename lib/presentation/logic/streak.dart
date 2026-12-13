import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// One step of the streak multiplier ladder.
///
/// Streaks count consecutive *scheduled* occurrences (see the RRULE note on
/// the canvas), so a day the habit isn't scheduled never breaks a streak.
@immutable
class StreakTier {
  const StreakTier({
    required this.minStreak,
    required this.multiplier,
    required this.label,
    required this.flameSize,
    required this.flameColor,
    required this.chipBg,
    required this.chipFg,
  });

  final int minStreak;
  final double multiplier;
  final String label;

  /// Flame glyph size inside a [QuestifyStreakChip] (grows with the tier).
  final double flameSize;
  final Color flameColor;
  final Color chipBg;
  final Color chipFg;

  /// Ladder from the canvas: ×1.0 → ×1.1 at 3 → ×1.25 at 7 → ×1.5 at 14.
  static const ladder = <StreakTier>[
    StreakTier(
      minStreak: 0,
      multiplier: 1.0,
      label: '×1.0',
      flameSize: 10,
      flameColor: Color(0xFFA9A6B8),
      chipBg: Color(0xFFF1F0F5),
      chipFg: Color(0xFF5E5B70),
    ),
    StreakTier(
      minStreak: 3,
      multiplier: 1.1,
      label: '×1.1',
      flameSize: 12,
      flameColor: Color(0xFFFFA51F),
      chipBg: Color(0xFFFFF3DA),
      chipFg: Color(0xFF8A5800),
    ),
    StreakTier(
      minStreak: 7,
      multiplier: 1.25,
      label: '×1.25',
      flameSize: 14,
      flameColor: Color(0xFFFF7A1A),
      chipBg: Color(0xFFFFEBDC),
      chipFg: Color(0xFFA84A00),
    ),
    StreakTier(
      minStreak: 14,
      multiplier: 1.5,
      label: '×1.5',
      flameSize: 16,
      flameColor: Color(0xFFFF4B1F),
      chipBg: Color(0xFFFFE3DA),
      chipFg: Color(0xFFB3260A),
    ),
  ];

  static StreakTier forStreak(int streak) => ladder.lastWhere((t) => streak >= t.minStreak, orElse: () => ladder.first);

  /// Coins paid for one completion. Rounded half-up, as on the canvas
  /// (5 × 1.1 = 5.5 → 6).
  static int reward(int base, int streak) => (base * forStreak(streak).multiplier).round();

  bool get isMax => identical(this, ladder.last);
}
