import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/questify_colors.dart';
import '../theme/questify_tokens.dart';
import '../theme/questify_typography.dart';

/// Circular progress ring with round caps.
class QuestifyProgressRing extends StatelessWidget {
  const QuestifyProgressRing({
    super.key,
    required this.progress,
    this.size = 76,
    this.stroke = 10,
    this.color = QuestifyColors.gold,
    this.track = QuestifyColors.violetRingTrack,
    this.center,
  });

  final double progress;
  final double size;
  final double stroke;
  final Color color;
  final Color track;
  final Widget? center;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: progress.clamp(0, 1).toDouble()),
      duration: QuestifyMotion.page,
      curve: Curves.easeOutCubic,
      builder: (_, v, child) => CustomPaint(painter: _RingPainter(v, stroke, color, track), child: child),
      child: center == null ? null : Center(child: center),
    ),
  );
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.value, this.stroke, this.color, this.track);
  final double value;
  final double stroke;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final r = rect.deflate(stroke / 2);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(r, 0, math.pi * 2, false, base..color = track);
    if (value > 0) canvas.drawArc(r, -math.pi / 2, math.pi * 2 * value, false, base..color = color);
  }

  @override
  bool shouldRepaint(_RingPainter o) => o.value != value || o.color != color || o.track != track || o.stroke != stroke;
}

/// Violet "x/y" card at the top of Today.
class QuestifyDailyProgressCard extends StatelessWidget {
  const QuestifyDailyProgressCard({super.key, required this.done, required this.total, required this.earnedToday, this.headline, this.earnedLabel});

  final int done;
  final int total;
  final int earnedToday;

  /// Localized headline override; defaults to the canvas English logic.
  final String? headline;

  /// Localized "+N coins earned today" override.
  final String? earnedLabel;

  String get _headline {
    if (total > 0 && done == total) return 'All done. Legend!';
    if (done == 0) return 'Let’s get going';
    return '${total - done} left to go';
  }

  @override
  Widget build(BuildContext context) {
    final effectiveHeadline = headline ?? _headline;
    final effectiveEarned = earnedLabel ?? '+$earnedToday coins earned today';
    return Semantics(
      container: true,
      label: '$done of $total complete. $effectiveHeadline. $effectiveEarned.',
      excludeSemantics: true,
      child: Container(
        margin: const EdgeInsets.only(bottom: QuestifyDepth.cta),
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: QuestifyColors.violet,
          borderRadius: QuestifyRadius.brXl,
          boxShadow: [BoxShadow(color: QuestifyColors.violetEdge, offset: Offset(0, QuestifyDepth.cta))],
        ),
        child: Row(
          children: [
            QuestifyProgressRing(
              progress: total == 0 ? 0 : done / total,
              center: Text('$done/$total', style: QuestifyText.section.copyWith(color: QuestifyColors.white)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(effectiveHeadline, style: QuestifyText.section.copyWith(color: QuestifyColors.white, height: 1.2)),
                  const SizedBox(height: 2),
                  Text(
                    effectiveEarned,
                    style: QuestifyText.caption.copyWith(color: QuestifyColors.violetOnDark, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
