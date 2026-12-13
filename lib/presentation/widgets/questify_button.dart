import 'package:material_ui/material_ui.dart';

import '../theme/questify_colors.dart';
import '../theme/questify_theme.dart';
import '../theme/questify_tokens.dart';
import '../theme/questify_typography.dart';
import 'questify_icon.dart';

/// The signature "bouncy" surface: a fill sitting on a hard ledge that
/// collapses while pressed. Every button, chip and selectable card uses it.
class QuestifyBouncy extends StatefulWidget {
  const QuestifyBouncy({
    super.key,
    required this.child,
    required this.color,
    required this.edgeColor,
    this.onPressed,
    this.borderColor,
    this.borderWidth = 0,
    this.depth = QuestifyDepth.button,
    this.borderRadius = QuestifyRadius.brLg,
    this.padding = EdgeInsets.zero,
    this.semanticLabel,
    this.selected,
    this.toggled,
  });

  final Widget child;
  final Color color;

  /// Colour of the ledge under the surface.
  final Color edgeColor;
  final VoidCallback? onPressed;
  final Color? borderColor;
  final double borderWidth;
  final double depth;
  final BorderRadius borderRadius;
  final EdgeInsetsGeometry padding;
  final String? semanticLabel;

  /// For radio-like choices (segments, swatches, option cards).
  final bool? selected;

  /// For on/off toggles (check buttons, weekday chips).
  final bool? toggled;

  @override
  State<QuestifyBouncy> createState() => _QuestifyBouncyState();
}

class _QuestifyBouncyState extends State<QuestifyBouncy> {
  bool _down = false;
  bool _focused = false;

  bool get _enabled => widget.onPressed != null;

  void _set(bool v) {
    if (_down != v && mounted) setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    final depth = _enabled ? widget.depth : 0.0;
    final pressed = _down ? depth : 0.0;
    final border = widget.borderColor == null || widget.borderWidth == 0 ? null : Border.all(color: widget.borderColor!, width: widget.borderWidth);
    final focusRing = _focused ? [BoxShadow(color: QuestifyColors.violet.withValues(alpha: 0.45), spreadRadius: 3)] : const <BoxShadow>[];

    final surface = AnimatedPadding(
      duration: QuestifyMotion.press,
      curve: Curves.easeOut,
      padding: EdgeInsets.only(top: pressed, bottom: depth - pressed),
      child: AnimatedContainer(
        duration: QuestifyMotion.press,
        curve: Curves.easeOut,
        padding: widget.padding,
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: widget.borderRadius,
          border: border,
          boxShadow: [
            if (depth - pressed > 0) BoxShadow(color: widget.edgeColor, offset: Offset(0, depth - pressed)),
            ...focusRing,
          ],
        ),
        child: widget.child,
      ),
    );

    return Semantics(
      button: true,
      enabled: _enabled,
      selected: widget.selected,
      toggled: widget.toggled,
      label: widget.semanticLabel,
      child: FocusableActionDetector(
        enabled: _enabled,
        mouseCursor: _enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onShowFocusHighlight: (v) => setState(() => _focused = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onPressed?.call();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: _enabled ? (_) => _set(true) : null,
          onTapUp: _enabled ? (_) => _set(false) : null,
          onTapCancel: () => _set(false),
          onTap: widget.onPressed,
          child: ConstrainedBox(constraints: kQuestifyTapConstraints, child: surface),
        ),
      ),
    );
  }
}

enum QuestifyButtonVariant { primary, success, gold, info, secondary }

enum QuestifyButtonSize {
  large(56, QuestifyDepth.cta),
  medium(48, QuestifyDepth.button),
  small(44, QuestifyDepth.button);

  const QuestifyButtonSize(this.height, this.depth);
  final double height;
  final double depth;
}

/// Labelled 3D button. `large` = full-width CTA ("Create habit", "Add reward").
class QuestifyButton extends StatelessWidget {
  const QuestifyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = QuestifyButtonVariant.primary,
    this.size = QuestifyButtonSize.large,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final String? icon;
  final QuestifyButtonVariant variant;
  final QuestifyButtonSize size;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    final disabled = onPressed == null;
    final (Color fill, Color edge, Color fg, Color? border) = disabled
        ? (questify.soft, questify.soft, questify.muted, null)
        : switch (variant) {
            QuestifyButtonVariant.primary => (QuestifyColors.violet, QuestifyColors.violetEdge, QuestifyColors.white, null),
            QuestifyButtonVariant.success => (QuestifyColors.greenEdge, QuestifyColors.greenDeep, QuestifyColors.white, null),
            QuestifyButtonVariant.gold => (QuestifyColors.gold, QuestifyColors.goldEdge, QuestifyColors.goldInk, null),
            QuestifyButtonVariant.info => (QuestifyColors.blue, QuestifyColors.blueEdge, const Color(0xFF0B2A3B), null),
            QuestifyButtonVariant.secondary => (questify.card, questify.border, questify.text, questify.border),
          };
    final radius = size == QuestifyButtonSize.large ? QuestifyRadius.brLg : QuestifyRadius.brMd;
    final content = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[QuestifyIcon(icon!, size: 20, color: fg, strokeWidth: 2.6), const SizedBox(width: 10)],
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: (size == QuestifyButtonSize.large ? QuestifyText.button : QuestifyText.buttonSm).copyWith(color: fg),
          ),
        ),
      ],
    );
    return QuestifyBouncy(
      onPressed: onPressed,
      color: fill,
      edgeColor: edge,
      borderColor: border,
      borderWidth: border == null ? 0 : 2,
      depth: size.depth,
      borderRadius: radius,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: SizedBox(height: size.height - (border == null ? 0 : 4), child: content),
    );
  }
}

/// 44px round icon button (back, close, settings). [raised] adds the ledge.
class QuestifyCircleButton extends StatelessWidget {
  const QuestifyCircleButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.raised = false,
    this.background,
    this.foreground,
  });

  final String icon;
  final VoidCallback? onPressed;
  final String semanticLabel;
  final bool raised;
  final Color? background;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    final bg = background ?? (raised ? questify.card : questify.soft);
    return QuestifyBouncy(
      onPressed: onPressed,
      semanticLabel: semanticLabel,
      color: bg,
      edgeColor: raised ? questify.border : bg,
      depth: raised ? QuestifyDepth.chip : 0,
      borderRadius: QuestifyRadius.brPill,
      child: SizedBox.square(
        dimension: kQuestifyMinTap,
        child: Center(child: QuestifyIcon(icon, size: 20, color: foreground ?? questify.text, strokeWidth: 2.8)),
      ),
    );
  }
}
