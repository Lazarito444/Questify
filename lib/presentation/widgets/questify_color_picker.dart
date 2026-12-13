import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../logic/color_utils.dart';
import '../theme/questify_colors.dart';
import '../theme/questify_theme.dart';
import '../theme/questify_tokens.dart';
import '../theme/questify_typography.dart';

/// Six preset swatches + a rainbow "custom" swatch that opens a hue slider
/// and hex field. Emits a readable [QuestifyTone] (icon colour + tile tint).
class QuestifyColorPicker extends StatefulWidget {
  const QuestifyColorPicker({super.key, required this.value, required this.onChanged, this.presets = QuestifyTone.presets});

  final QuestifyTone value;
  final ValueChanged<QuestifyTone> onChanged;
  final List<QuestifyTone> presets;

  @override
  State<QuestifyColorPicker> createState() => _QuestifyColorPickerState();
}

class _QuestifyColorPickerState extends State<QuestifyColorPicker> {
  static const _names = ['Violet', 'Pink', 'Orange', 'Green', 'Teal', 'Blue'];

  late bool _custom = !widget.presets.contains(widget.value);
  late double _hue = HSLColor.fromColor(widget.value.color).hue;
  late final _hex = TextEditingController(text: QuestifyColorUtils.toHex(widget.value.color));
  bool _adjusted = false;
  bool _hexValid = true;

  @override
  void dispose() {
    _hex.dispose();
    super.dispose();
  }

  void _pickHue(double h) {
    final tone = QuestifyColorUtils.toneFromHue(h);
    setState(() {
      _hue = h;
      _adjusted = false;
      _hexValid = true;
      _hex.text = QuestifyColorUtils.toHex(tone.color);
    });
    widget.onChanged(tone);
  }

  void _typeHex(String s) {
    final c = QuestifyColorUtils.parseHex(s);
    setState(() => _hexValid = c != null);
    if (c == null) return;
    final r = QuestifyColorUtils.toneFrom(c);
    setState(() {
      _hue = HSLColor.fromColor(c).hue;
      _adjusted = r.adjusted;
    });
    widget.onChanged(r.tone);
  }

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final (i, t) in widget.presets.indexed)
              _Swatch(
                label: i < _names.length ? _names[i] : 'Color ${i + 1}',
                selected: !_custom && widget.value == t,
                fill: BoxDecoration(color: t.color, shape: BoxShape.circle),
                ringColor: t.color,
                onTap: () {
                  setState(() => _custom = false);
                  widget.onChanged(t);
                },
              ),
            _Swatch(
              label: 'Custom color',
              selected: _custom,
              ringColor: widget.value.color,
              fill: _custom
                  ? BoxDecoration(color: widget.value.color, shape: BoxShape.circle)
                  : const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: SweepGradient(colors: _rainbow),
                    ),
              child: _custom
                  ? null
                  : Container(
                      width: 18,
                      height: 18,
                      decoration: const BoxDecoration(color: QuestifyColors.white, shape: BoxShape.circle),
                      child: const Icon(Icons.add_rounded, size: 14, color: QuestifyColors.ink),
                    ),
              onTap: () {
                setState(() => _custom = true);
                _pickHue(_hue);
              },
            ),
          ],
        ),
        AnimatedSize(
          duration: QuestifyMotion.toggle,
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: !_custom
              ? const SizedBox(width: double.infinity)
              : Container(
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: questify.field,
                    borderRadius: QuestifyRadius.brLg,
                    border: Border.all(color: questify.border, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Hue',
                              style: QuestifyText.captionStrong.copyWith(fontWeight: FontWeight.w900, color: questify.text),
                            ),
                          ),
                          Text('${_hue.round()}°', style: QuestifyText.caption.copyWith(color: questify.muted)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      _HueSlider(value: _hue, onChanged: _pickHue),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Text(
                            'Hex',
                            style: QuestifyText.captionStrong.copyWith(fontWeight: FontWeight.w900, color: questify.text),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: _hex,
                              onChanged: _typeHex,
                              maxLength: 6,
                              autocorrect: false,
                              enableSuggestions: false,
                              textCapitalization: TextCapitalization.characters,
                              inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[0-9a-fA-F]'))],
                              style: const TextStyle(fontFamily: 'monospace', fontSize: 15, fontWeight: FontWeight.w700),
                              decoration: InputDecoration(
                                counterText: '',
                                isDense: true,
                                prefixText: '# ',
                                fillColor: questify.card,
                                errorText: _hexValid ? null : '',
                                errorStyle: const TextStyle(height: 0, fontSize: 0),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            width: 44,
                            height: 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: widget.value.tint,
                              borderRadius: QuestifyRadius.brSm,
                              border: Border.all(color: widget.value.color, width: 2),
                            ),
                            child: Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(color: widget.value.color, shape: BoxShape.circle),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Semantics(
                        liveRegion: true,
                        child: Text(
                          !_hexValid
                              ? 'Enter 6 hex digits, like 7C3AED.'
                              : _adjusted
                              ? 'Darkened to #${QuestifyColorUtils.toHex(widget.value.color)} so the icon stays readable.'
                              : 'Icon color on a light tint of the same hue.',
                          style: QuestifyText.micro.copyWith(fontWeight: FontWeight.w700, color: _hexValid ? questify.muted : questify.warn),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}

const _rainbow = [
  Color(0xFFFF0000),
  Color(0xFFFFFF00),
  Color(0xFF00FF00),
  Color(0xFF00FFFF),
  Color(0xFF0000FF),
  Color(0xFFFF00FF),
  Color(0xFFFF0000),
];

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.label,
    required this.selected,
    required this.fill,
    required this.ringColor,
    required this.onTap,
    this.child,
  });

  final String label;
  final bool selected;
  final BoxDecoration fill;
  final Color ringColor;
  final VoidCallback onTap;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: SizedBox.square(
          dimension: kQuestifyMinTap,
          child: Center(
            child: AnimatedContainer(
              duration: QuestifyMotion.toggle,
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: fill.copyWith(
                border: selected ? Border.all(color: QuestifyColors.white, width: 3) : null,
                boxShadow: selected ? [BoxShadow(color: ringColor, spreadRadius: 3)] : null,
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _HueSlider extends StatelessWidget {
  const _HueSlider({required this.value, required this.onChanged});

  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: 28,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(14)),
              gradient: LinearGradient(colors: _rainbow),
            ),
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 28,
              activeTrackColor: Colors.transparent,
              inactiveTrackColor: Colors.transparent,
              thumbShape: const _RingThumb(),
              overlayShape: SliderComponentShape.noOverlay,
              trackShape: const RectangularSliderTrackShape(),
            ),
            child: Slider(
              value: value.clamp(0, 359).toDouble(),
              max: 359,
              semanticFormatterCallback: (v) => 'Hue ${v.round()} degrees',
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

class _RingThumb extends SliderComponentShape {
  const _RingThumb();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => const Size(30, 30);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final c = context.canvas;
    c.drawCircle(center, 15, Paint()..color = QuestifyColors.white);
    c.drawCircle(
      center,
      13,
      Paint()
        ..color = QuestifyColors.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4,
    );
  }
}
