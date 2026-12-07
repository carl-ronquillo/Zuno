import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';

const String _themeModeStorageKey = 'zuno.theme_mode';

/// Builds completely overridden Dark and Light [ThemeData] with zero default
/// Material shadows, ripples, or stock blue accents.
abstract final class ZunoTheme {
  static ThemeData dark() => _build(ZunoColors.dark);

  static ThemeData light() => _build(ZunoColors.light);

  static ThemeData _build(ZunoColors c) {
    final isDark = c.isDark;
    final colorScheme = ColorScheme(
      brightness: c.brightness,
      primary: c.accent,
      onPrimary: c.onAccent,
      secondary: c.surface2,
      onSecondary: c.text,
      error: c.accent,
      onError: c.onAccent,
      surface: c.surface1,
      onSurface: c.text,
      outline: c.line,
    );

    final textTheme = TextTheme(
      displayLarge: ZunoTextStyles.displayHero(c.text),
      displayMedium: ZunoTextStyles.displayLarge(c.text),
      displaySmall: ZunoTextStyles.displayMedium(c.text),
      headlineMedium: ZunoTextStyles.headingLarge(c.text),
      headlineSmall: ZunoTextStyles.headingMedium(c.text),
      titleLarge: ZunoTextStyles.headingMedium(c.text),
      titleMedium: ZunoTextStyles.bodyLarge(c.text)
          .copyWith(fontWeight: FontWeight.w600),
      bodyLarge: ZunoTextStyles.bodyLarge(c.text),
      bodyMedium: ZunoTextStyles.bodyMedium(c.text),
      bodySmall: ZunoTextStyles.bodyMedium(c.textSecondary)
          .copyWith(fontSize: 12),
      labelLarge: ZunoTextStyles.buttonLabel(c.text),
      labelMedium: ZunoTextStyles.labelMono(c.textSecondary),
      labelSmall: ZunoTextStyles.labelMono(c.textSecondary),
    );

    final border = OutlineInputBorder(
      borderRadius: ZunoRadius.smBorder,
      borderSide: BorderSide(color: c.line, width: ZunoSpacing.borderHairline),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: c.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: c.background,
      canvasColor: c.background,
      fontFamily: ZunoFonts.body,
      textTheme: textTheme,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: Colors.transparent,
      dividerColor: c.line,
      extensions: <ThemeExtension<Object?>>[c],
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        foregroundColor: c.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: ZunoTextStyles.headingLarge(c.text),
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light.copyWith(
                statusBarColor: Colors.transparent,
                systemNavigationBarColor: c.surface1,
              )
            : SystemUiOverlayStyle.dark.copyWith(
                statusBarColor: Colors.transparent,
                systemNavigationBarColor: c.surface1,
              ),
      ),
      cardTheme: CardThemeData(
        color: c.surface1,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: ZunoRadius.mdBorder,
          side: BorderSide(color: c.line, width: ZunoSpacing.borderHairline),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: c.line,
        thickness: ZunoSpacing.borderHairline,
        space: ZunoSpacing.borderHairline,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surface1,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: ZunoSpacing.s16,
          vertical: ZunoSpacing.s12,
        ),
        hintStyle: ZunoTextStyles.bodyMedium(c.textSecondary),
        labelStyle: ZunoTextStyles.labelMono(c.textSecondary),
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: c.text, width: 1.5),
        ),
        errorBorder: border.copyWith(
          borderSide: BorderSide(color: c.accent, width: 1.5),
        ),
        focusedErrorBorder: border.copyWith(
          borderSide: BorderSide(color: c.accent, width: 1.5),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surface1,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(ZunoRadius.lg),
          ),
          side: BorderSide(color: c.line, width: ZunoSpacing.borderHairline),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.surface1,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: ZunoRadius.mdBorder,
          side: BorderSide(color: c.line, width: ZunoSpacing.borderHairline),
        ),
      ),
    );
  }
}

/// Persisted ThemeMode controller (Dark is the default per docs/spec/03-design.md).
final class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    unawaited(_restore());
    return ThemeMode.dark;
  }

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_themeModeStorageKey);
    final restored = switch (saved) {
      'light' => ThemeMode.light,
      'system' => ThemeMode.system,
      _ => ThemeMode.dark,
    };
    if (state != restored) {
      state = restored;
    }
  }

  Future<void> setMode(ThemeMode mode) async {
    state = mode;
    final prefs = await SharedPreferences.getInstance();
    final raw = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.system => 'system',
      ThemeMode.dark => 'dark',
    };
    await prefs.setString(_themeModeStorageKey, raw);
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);
