import 'package:material_ui/material_ui.dart';

import 'questify_colors.dart';
import 'questify_tokens.dart';
import 'questify_typography.dart';

/// Semantic colours that flip between light and dark.
///
/// Read with `context.questify`.
@immutable
class QuestifyTheme extends ThemeExtension<QuestifyTheme> {
  const QuestifyTheme({
    required this.bg,
    required this.card,
    required this.soft,
    required this.field,
    required this.border,
    required this.text,
    required this.muted,
    required this.selected,
    required this.accentText,
    required this.warn,
    required this.switchTrackOff,
  });

  final Color bg;
  final Color card;
  final Color soft;
  final Color field;
  final Color border;
  final Color text;
  final Color muted;
  final Color selected;
  final Color accentText;
  final Color warn;
  final Color switchTrackOff;

  static const light = QuestifyTheme(
    bg: QuestifyColors.white,
    card: QuestifyColors.white,
    soft: QuestifyColors.soft,
    field: QuestifyColors.field,
    border: QuestifyColors.border,
    text: QuestifyColors.ink,
    muted: QuestifyColors.muted,
    selected: QuestifyColors.violetSelected,
    accentText: QuestifyColors.violetText,
    warn: QuestifyColors.red,
    switchTrackOff: Color(0xFFC9C6D6),
  );

  static const dark = QuestifyTheme(
    bg: QuestifyColors.darkBg,
    card: QuestifyColors.darkCard,
    soft: QuestifyColors.darkSoft,
    field: QuestifyColors.darkSoft,
    border: QuestifyColors.darkBorder,
    text: QuestifyColors.darkText,
    muted: QuestifyColors.darkMuted,
    selected: QuestifyColors.darkSelected,
    accentText: QuestifyColors.darkAccentText,
    warn: QuestifyColors.darkWarn,
    switchTrackOff: Color(0xFF4A4560),
  );

  @override
  QuestifyTheme copyWith({
    Color? bg,
    Color? card,
    Color? soft,
    Color? field,
    Color? border,
    Color? text,
    Color? muted,
    Color? selected,
    Color? accentText,
    Color? warn,
    Color? switchTrackOff,
  }) => QuestifyTheme(
    bg: bg ?? this.bg,
    card: card ?? this.card,
    soft: soft ?? this.soft,
    field: field ?? this.field,
    border: border ?? this.border,
    text: text ?? this.text,
    muted: muted ?? this.muted,
    selected: selected ?? this.selected,
    accentText: accentText ?? this.accentText,
    warn: warn ?? this.warn,
    switchTrackOff: switchTrackOff ?? this.switchTrackOff,
  );

  @override
  QuestifyTheme lerp(ThemeExtension<QuestifyTheme>? other, double t) {
    if (other is! QuestifyTheme) return this;
    return QuestifyTheme(
      bg: Color.lerp(bg, other.bg, t)!,
      card: Color.lerp(card, other.card, t)!,
      soft: Color.lerp(soft, other.soft, t)!,
      field: Color.lerp(field, other.field, t)!,
      border: Color.lerp(border, other.border, t)!,
      text: Color.lerp(text, other.text, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      selected: Color.lerp(selected, other.selected, t)!,
      accentText: Color.lerp(accentText, other.accentText, t)!,
      warn: Color.lerp(warn, other.warn, t)!,
      switchTrackOff: Color.lerp(switchTrackOff, other.switchTrackOff, t)!,
    );
  }
}

extension QuestifyThemeContext on BuildContext {
  QuestifyTheme get questify => Theme.of(this).extension<QuestifyTheme>() ?? QuestifyTheme.light;
}

/// `MaterialApp(theme: QuestifyThemeData.light(), darkTheme: QuestifyThemeData.dark())`
abstract final class QuestifyThemeData {
  static ThemeData light() => _build(Brightness.light, QuestifyTheme.light);
  static ThemeData dark() => _build(Brightness.dark, QuestifyTheme.dark);

  static ThemeData _build(Brightness b, QuestifyTheme questify) {
    final scheme = ColorScheme.fromSeed(seedColor: QuestifyColors.violet, brightness: b).copyWith(
      primary: QuestifyColors.violet,
      onPrimary: QuestifyColors.white,
      secondary: QuestifyColors.gold,
      onSecondary: QuestifyColors.goldInk,
      tertiary: QuestifyColors.orange,
      error: questify.warn,
      surface: questify.bg,
      onSurface: questify.text,
      onSurfaceVariant: questify.muted,
      outline: questify.border,
      outlineVariant: questify.border,
    );
    final inputBorder = OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(16)),
      borderSide: BorderSide(color: questify.border, width: 2),
    );
    return ThemeData(
      useMaterial3: true,
      brightness: b,
      colorScheme: scheme,
      scaffoldBackgroundColor: questify.bg,
      textTheme: QuestifyText.textTheme(questify.text, questify.muted),
      extensions: [questify],
      splashFactory: NoSplash.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: questify.bg,
        foregroundColor: questify.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: QuestifyText.pageTitle.copyWith(color: questify.text),
      ),
      dividerTheme: DividerThemeData(color: questify.border, thickness: 2, space: 2),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: questify.field,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: QuestifyText.body.copyWith(color: QuestifyColors.placeholder, fontWeight: FontWeight.w700),
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: inputBorder.copyWith(borderSide: const BorderSide(color: QuestifyColors.violet, width: 2)),
        errorBorder: inputBorder.copyWith(borderSide: BorderSide(color: questify.warn, width: 2)),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: const WidgetStatePropertyAll(QuestifyColors.white),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? QuestifyColors.violet : questify.switchTrackOff,
        ),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      sliderTheme: const SliderThemeData(
        thumbColor: QuestifyColors.white,
        overlayShape: RoundSliderOverlayShape(overlayRadius: 22),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: questify.bg,
        showDragHandle: true,
        dragHandleColor: QuestifyColors.borderStrong,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: QuestifyRadius.sheet)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: questify.bg,
        indicatorColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => QuestifyText.microStrong.copyWith(
            color: s.contains(WidgetState.selected) ? QuestifyColors.violet : questify.muted,
          ),
        ),
      ),
      materialTapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.standard,
    );
  }
}

/// Minimum tap target helper kept here so widgets don't each import tokens.
const BoxConstraints kQuestifyTapConstraints = BoxConstraints(minWidth: kQuestifyMinTap, minHeight: kQuestifyMinTap);
