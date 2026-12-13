import 'package:material_ui/material_ui.dart';

/// Dashed rounded-rectangle border used by the PNG "+ Add" tiles.
class DashedBorder extends StatelessWidget {
  /// Creates a dashed border around [child].
  const DashedBorder({super.key, required this.child, required this.color, this.radius = const Radius.circular(16), this.strokeWidth = 2, this.dash = 7, this.gap = 5});

  /// Content inside the dashed outline.
  final Widget child;

  /// Dash colour.
  final Color color;

  /// Corner radius of the outline.
  final Radius radius;

  /// Stroke width of the dashes.
  final double strokeWidth;

  /// Dash length along the path.
  final double dash;

  /// Gap between dashes.
  final double gap;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _DashedBorderPainter(color: color, radius: radius, strokeWidth: strokeWidth, dash: dash, gap: gap),
    child: child,
  );
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({required this.color, required this.radius, required this.strokeWidth, required this.dash, required this.gap});

  final Color color;
  final Radius radius;
  final double strokeWidth;
  final double dash;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    rect.deflate(strokeWidth / 2);
    final path = Path()..addRRect(RRect.fromRectAndRadius(rect, radius));
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = color;
    canvas.drawPath(_dashedPath(path), paint);
  }

  /// Walks the rounded-rect path emitting short line segments.
  Path _dashedPath(Path source) {
    final result = Path();
    for (final metric in source.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final segmentLength = (distance + dash).clamp(0.0, metric.length);
        result.addPath(metric.extractPath(distance, segmentLength), Offset.zero);
        distance += dash + gap;
      }
    }
    return result;
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius || oldDelegate.strokeWidth != strokeWidth || oldDelegate.dash != dash || oldDelegate.gap != gap;
}
