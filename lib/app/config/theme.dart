import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import 'colors.dart';

/// {@template theme data}
/// to define theme of application
///
/// {@endtemplate theme data}
class AppThemeData {
  static bool isDark =
      SchedulerBinding.instance.window.platformBrightness == Brightness.dark;

  static const _darkFillColor = Colors.white;

  static final Color _lightFocusColor = Colors.black.withOpacity(0.12);
  static final Color _darkFocusColor = Colors.white.withOpacity(0.12);

  /// light theme
  static ThemeData lightThemeData = _themeData(
    lightColorScheme,
    _lightFocusColor,
  );

  /// dark theme
  static ThemeData darkThemeData = _themeData(darkColorScheme, _darkFocusColor);

  /// Set theme of application
  static ThemeData _themeData(ColorScheme colorScheme, Color focusColor) {
    return ThemeData(
      colorScheme: colorScheme,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colorScheme.primary,
        selectionColor: colorScheme.primary,
        selectionHandleColor: colorScheme.primary,
      ),
      primaryColor: colorScheme.primary,
      primaryColorLight: colorScheme.primary,
      primaryColorDark: colorScheme.primary,
      scaffoldBackgroundColor: colorScheme.background,
      shadowColor: const Color(0xFF000000),
      //primaryColor: const Color(0xFF030303),
      appBarTheme: AppBarTheme(
        color: const Color(0xFFFEBE10),
        //backgroundColor: colorScheme.background,
        foregroundColor: colorScheme.onBackground,
        actionsIconTheme: const IconThemeData.fallback().copyWith(
          color: const Color(0xFF000000),
        ),
        //titleTextStyle: const TextStyle(fontSize: 18, fontWeight: _semiBold),
        elevation: 0,
        iconTheme: IconThemeData(color: colorScheme.onBackground),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: const Color(0xFF000000),
        selectedItemColor: const Color(0xFFFEBE10),
        unselectedItemColor: const Color(0xFFFFFFFF).withOpacity(0.6),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        elevation: 0,
      ),
      iconTheme: IconThemeData(color: colorScheme.onPrimary, size: 24),
      canvasColor: colorScheme.background,
      highlightColor: Colors.transparent,
      focusColor: focusColor,
      /* tooltipTheme: TooltipThemeData(
        textStyle:
            ,
      ),*/
      cardColor: colorScheme.background,

      //dividerColor: base.disabledColor,
      snackBarTheme: SnackBarThemeData(
        elevation: 0,
        shape: const BeveledRectangleBorder(),
        backgroundColor: colorScheme.onBackground,
      ),

      fontFamily: 'Montserrat',
    );
  }

  /// light theme
  static const ColorScheme lightColorScheme = ColorScheme(
    primary: ColorsApp.secondary,
    //primaryContainer: Color(0xFF1CDEC9),
    secondary: ColorsApp.secondary,
    //secondaryContainer: Color(0xFF451B6F),
    background: ColorsApp.background,
    surface: ColorsApp.surface,
    onBackground: ColorsApp.backgroundDark, // White with 0.05 opacity
    error: ColorsApp.error,
    onError: ColorsApp.error,
    onPrimary: ColorsApp.primary,
    onSecondary: ColorsApp.secondary,
    onSurface: ColorsApp.surface,
    brightness: Brightness.light,
  );

  /// dark theme
  static const ColorScheme darkColorScheme = ColorScheme(
    primary: ColorsApp.primaryDark,
    //primaryContainer: Color(0xFF1CDEC9),
    secondary: ColorsApp.secondaryDark,
    //secondaryContainer: Color(0xFF451B6F),
    background: ColorsApp.backgroundDark,
    surface: ColorsApp.surfaceDark,
    onBackground: ColorsApp.backgroundDark, // White with 0.05 opacity
    error: ColorsApp.error,
    onError: ColorsApp.error,
    onPrimary: ColorsApp.primaryDark,
    onSecondary: ColorsApp.secondaryDark,
    onSurface: ColorsApp.surfaceDark,
    brightness: Brightness.dark,
  );

  static const defaultTextColor = Color(0xFF000000);
}
