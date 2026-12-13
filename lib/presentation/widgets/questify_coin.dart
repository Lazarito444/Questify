import 'package:material_ui/material_ui.dart';

import '../logic/format.dart';
import '../theme/questify_colors.dart';
import '../theme/questify_tokens.dart';
import '../theme/questify_typography.dart';

/// The gold coin glyph.
class QuestifyCoin extends StatelessWidget {
  const QuestifyCoin({super.key, this.size = 20, this.withMark = false});

  final double size;

  /// Draw the inner currency mark (used at 24px and up).
  final bool withMark;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(size: Size.square(size), painter: _CoinPainter(withMark)),
  );
}

class _CoinPainter extends CustomPainter {
  _CoinPainter(this.withMark);
  final bool withMark;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24;
    final c = Offset(12 * s, 12 * s);
    canvas.drawCircle(c, 10 * s, Paint()..color = QuestifyColors.coinFace);
    canvas.drawCircle(
      c,
      10 * s,
      Paint()
        ..color = QuestifyColors.goldEdge
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2 * s,
    );
    if (!withMark) return;
    final mark = Path()
      ..moveTo(12 * s, 7 * s)
      ..lineTo(12 * s, 17 * s)
      ..moveTo(14.5 * s, 9.5 * s)
      ..lineTo(10.5 * s, 9.5 * s)
      ..arcToPoint(Offset(10.5 * s, 12.5 * s), radius: Radius.circular(1.5 * s), clockwise: false)
      ..lineTo(13.5 * s, 12.5 * s)
      ..arcToPoint(Offset(13.5 * s, 15.5 * s), radius: Radius.circular(1.5 * s))
      ..lineTo(9.5 * s, 15.5 * s);
    canvas.drawPath(
      mark,
      Paint()
        ..color = QuestifyColors.coinMark
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 1.8 * s,
    );
  }

  @override
  bool shouldRepaint(_CoinPainter old) => old.withMark != withMark;
}

enum QuestifyCoinChipStyle {
  /// Gold 3D pill — balance in the Today header.
  raised,

  /// Light gold pill — task rewards ("+40").
  soft,

  /// Plain inline — "+15 coins" in habit rows.
  inline,
}

/// Coin amount: balance pill, reward pill or inline label.
class QuestifyCoinChip extends StatelessWidget {
  const QuestifyCoinChip({super.key, required this.amount, this.style = QuestifyCoinChipStyle.raised, this.signed = false});

  final int amount;
  final QuestifyCoinChipStyle style;

  /// Prefix with "+" (rewards) instead of showing a balance.
  final bool signed;

  @override
  Widget build(BuildContext context) {
    final text = '${signed ? '+' : ''}${questifyFormatInt(amount)}';
    final label = signed ? '$text coins' : '$text coins balance';
    return Semantics(
      label: label,
      excludeSemantics: true,
      child: switch (style) {
        QuestifyCoinChipStyle.raised => Container(
          height: 36,
          padding: const EdgeInsets.only(left: 6, right: 12),
          decoration: const BoxDecoration(
            color: QuestifyColors.gold,
            borderRadius: QuestifyRadius.brPill,
            boxShadow: [BoxShadow(color: QuestifyColors.goldEdge, offset: Offset(0, QuestifyDepth.chip))],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const QuestifyCoin(size: 24, withMark: true),
              const SizedBox(width: 6),
              Text(text, style: QuestifyText.buttonSm.copyWith(color: QuestifyColors.goldInk)),
            ],
          ),
        ),
        QuestifyCoinChipStyle.soft => Container(
          height: 28,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          alignment: Alignment.center,
          decoration: const BoxDecoration(color: QuestifyColors.goldTint, borderRadius: QuestifyRadius.brPill),
          child: Text(text, style: QuestifyText.label.copyWith(color: const Color(0xFF7A5600))),
        ),
        QuestifyCoinChipStyle.inline => Text(
          '$text coins',
          style: QuestifyText.captionStrong.copyWith(color: QuestifyColors.goldText),
        ),
      },
    );
  }
}
