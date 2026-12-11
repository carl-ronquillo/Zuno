import 'package:material_ui/material_ui.dart';

/// Strict spacing scale from docs/spec/03-design.md.
/// Use these tokens everywhere instead of raw layout numbers.
abstract final class ZunoSpacing {
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s24 = 24;
  static const double s32 = 32;
  static const double s48 = 48;

  static const double minTapTarget = 48;
  static const double borderHairline = 1;
}

/// Refined corner radii for crisp, accessible tactile surfaces.
abstract final class ZunoRadius {
  static const double sm = 10; // buttons, inputs, chips
  static const double md = 14; // cards
  static const double lg = 22; // sheets, modals

  static const BorderRadius smBorder = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdBorder = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgBorder = BorderRadius.all(Radius.circular(lg));
}

/// Bundled font family names registered in pubspec.yaml.
abstract final class ZunoFonts {
  static const String display = 'Doto';
  static const String heading = 'BarlowCondensed';
  static const String body = 'IBMPlexSans';
  static const String mono = 'IBMPlexMono';
}

/// Raw brand palette constants from docs/spec/03-design.md.
abstract final class ZunoPalette {
  // Brand
  static const Color obsidian = Color(0xFF111217);
  static const Color iceGrey = Color(0xFFDFE5EB);
  static const Color racingRed = Color(0xFFEF233C);
  static const Color racingRedPressed = Color(0xFFC81C32);
  static const Color lightRedText = Color(0xFFC41A30);
  static const Color pureWhite = Color(0xFFFFFFFF);

  // Dark surfaces and text
  static const Color darkSurface1 = Color(0xFF181A21);
  static const Color darkSurface2 = Color(0xFF1F222B);
  static const Color darkLine = Color(0xFF2B2F3A);
  static const Color darkTextSecondary = Color(0xFF9AA3B2);

  // Light surfaces and text
  static const Color lightSurface1 = Color(0xFFEDF0F4);
  static const Color lightSurface2 = Color(0xFFF7F8FA);
  static const Color lightLine = Color(0xFFC2CAD4);
  static const Color lightTextSecondary = Color(0xFF4A5262);

  // Functional (sparingly)
  static const Color caution = Color(0xFFF2B84B);
  static const Color positive = Color(0xFF4FD1A1);
  static const Color lightCautionText = Color(0xFF7A5200);
  static const Color lightPositiveText = Color(0xFF0E6B4B);
}

/// Theme extension carrying all semantic color tokens for Dark and Light modes.
@immutable
final class ZunoColors extends ThemeExtension<ZunoColors> {
  const ZunoColors({
    required this.brightness,
    required this.background,
    required this.surface1,
    required this.surface2,
    required this.line,
    required this.text,
    required this.textSecondary,
    required this.accent,
    required this.accentPressed,
    required this.accentText,
    required this.onAccent,
    required this.caution,
    required this.positive,
    required this.dotIdle,
  });

  static const ZunoColors dark = ZunoColors(
    brightness: Brightness.dark,
    background: ZunoPalette.obsidian,
    surface1: ZunoPalette.darkSurface1,
    surface2: ZunoPalette.darkSurface2,
    line: ZunoPalette.darkLine,
    text: ZunoPalette.iceGrey,
    textSecondary: ZunoPalette.darkTextSecondary,
    accent: ZunoPalette.racingRed,
    accentPressed: ZunoPalette.racingRedPressed,
    accentText: ZunoPalette.racingRed,
    onAccent: ZunoPalette.pureWhite,
    caution: ZunoPalette.caution,
    positive: ZunoPalette.positive,
    dotIdle: ZunoPalette.darkLine,
  );

  static const ZunoColors light = ZunoColors(
    brightness: Brightness.light,
    background: ZunoPalette.iceGrey,
    surface1: ZunoPalette.lightSurface1,
    surface2: ZunoPalette.lightSurface2,
    line: ZunoPalette.lightLine,
    text: ZunoPalette.obsidian,
    textSecondary: ZunoPalette.lightTextSecondary,
    accent: ZunoPalette.racingRed,
    accentPressed: ZunoPalette.racingRedPressed,
    accentText: ZunoPalette.lightRedText,
    onAccent: ZunoPalette.pureWhite,
    caution: ZunoPalette.lightCautionText,
    positive: ZunoPalette.lightPositiveText,
    dotIdle: ZunoPalette.lightLine,
  );

  final Brightness brightness;
  final Color background;
  final Color surface1;
  final Color surface2;
  final Color line;
  final Color text;
  final Color textSecondary;
  final Color accent;
  final Color accentPressed;
  final Color accentText;
  final Color onAccent;
  final Color caution;
  final Color positive;
  final Color dotIdle;

  bool get isDark => brightness == Brightness.dark;

  static ZunoColors of(BuildContext context) {
    final ext = Theme.of(context).extension<ZunoColors>();
    assert(ext != null, 'ZunoColors extension is missing from ThemeData.');
    return ext ?? dark;
  }

  @override
  ZunoColors copyWith({
    Brightness? brightness,
    Color? background,
    Color? surface1,
    Color? surface2,
    Color? line,
    Color? text,
    Color? textSecondary,
    Color? accent,
    Color? accentPressed,
    Color? accentText,
    Color? onAccent,
    Color? caution,
    Color? positive,
    Color? dotIdle,
  }) {
    return ZunoColors(
      brightness: brightness ?? this.brightness,
      background: background ?? this.background,
      surface1: surface1 ?? this.surface1,
      surface2: surface2 ?? this.surface2,
      line: line ?? this.line,
      text: text ?? this.text,
      textSecondary: textSecondary ?? this.textSecondary,
      accent: accent ?? this.accent,
      accentPressed: accentPressed ?? this.accentPressed,
      accentText: accentText ?? this.accentText,
      onAccent: onAccent ?? this.onAccent,
      caution: caution ?? this.caution,
      positive: positive ?? this.positive,
      dotIdle: dotIdle ?? this.dotIdle,
    );
  }

  @override
  ZunoColors lerp(ThemeExtension<ZunoColors>? other, double t) {
    if (other is! ZunoColors) {
      return this;
    }
    return ZunoColors(
      brightness: t < 0.5 ? brightness : other.brightness,
      background: Color.lerp(background, other.background, t) ?? background,
      surface1: Color.lerp(surface1, other.surface1, t) ?? surface1,
      surface2: Color.lerp(surface2, other.surface2, t) ?? surface2,
      line: Color.lerp(line, other.line, t) ?? line,
      text: Color.lerp(text, other.text, t) ?? text,
      textSecondary:
          Color.lerp(textSecondary, other.textSecondary, t) ?? textSecondary,
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      accentPressed:
          Color.lerp(accentPressed, other.accentPressed, t) ?? accentPressed,
      accentText: Color.lerp(accentText, other.accentText, t) ?? accentText,
      onAccent: Color.lerp(onAccent, other.onAccent, t) ?? onAccent,
      caution: Color.lerp(caution, other.caution, t) ?? caution,
      positive: Color.lerp(positive, other.positive, t) ?? positive,
      dotIdle: Color.lerp(dotIdle, other.dotIdle, t) ?? dotIdle,
    );
  }
}

/// Typography styles restricted to the 12/14/16/20/24/32/48 sp scale.
abstract final class ZunoTextStyles {
  static TextStyle displayHero(Color color) => TextStyle(
    fontFamily: ZunoFonts.display,
    fontSize: 48,
    fontWeight: FontWeight.w700,
    height: 1.05,
    letterSpacing: 2,
    color: color,
  );

  static TextStyle displayLarge(Color color) => TextStyle(
    fontFamily: ZunoFonts.display,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.1,
    letterSpacing: 1.5,
    color: color,
  );

  static TextStyle displayMedium(Color color) => TextStyle(
    fontFamily: ZunoFonts.display,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 1.15,
    letterSpacing: 1,
    color: color,
  );

  static TextStyle headingLarge(Color color) => TextStyle(
    fontFamily: ZunoFonts.heading,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.15,
    letterSpacing: 0.6,
    color: color,
  );

  static TextStyle headingMedium(Color color) => TextStyle(
    fontFamily: ZunoFonts.heading,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0.4,
    color: color,
  );

  static TextStyle bodyLarge(Color color) => TextStyle(
    fontFamily: ZunoFonts.body,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: color,
  );

  static TextStyle bodyMedium(Color color) => TextStyle(
    fontFamily: ZunoFonts.body,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: color,
  );

  static TextStyle labelMono(Color color) => TextStyle(
    fontFamily: ZunoFonts.mono,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.3,
    letterSpacing: 0.6,
    color: color,
  );

  static TextStyle buttonLabel(Color color) => TextStyle(
    fontFamily: ZunoFonts.body,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0.4,
    color: color,
  );
}
