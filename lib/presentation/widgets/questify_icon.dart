import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../logic/color_utils.dart';
import '../theme/questify_theme.dart';

/// Renders a 24×24 path from [QuestifyIcons] / [QuestifyIconLibrary].
class QuestifyIcon extends StatelessWidget {
  const QuestifyIcon(
    this.path, {
    super.key,
    this.size = 24,
    this.color,
    this.strokeWidth = 2.3,
    this.fill = false,
    this.semanticLabel,
  });

  final String path;
  final double size;
  final Color? color;
  final double strokeWidth;

  /// Fill glyph (flame, home) instead of a stroked one.
  final bool fill;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = color ?? IconTheme.of(context).color ?? context.questify.text;
    final hex = '#${QuestifyColorUtils.toHex(c)}';
    final alpha = c.a.toStringAsFixed(3);
    final paint = fill
        ? 'fill="$hex" fill-opacity="$alpha"'
        : 'fill="none" stroke="$hex" stroke-opacity="$alpha" stroke-width="$strokeWidth" '
              'stroke-linecap="round" stroke-linejoin="round"';
    final svg = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="$path" $paint/></svg>';
    final icon = SvgPicture.string(svg, width: size, height: size);
    return semanticLabel == null ? ExcludeSemantics(child: icon) : Semantics(label: semanticLabel, image: true, child: icon);
  }
}
