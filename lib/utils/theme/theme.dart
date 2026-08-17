import 'package:flutter/material.dart';
import '../constants/colors.dart';
import 'custom/appbar_theme.dart';
import 'custom/bottom_sheet_theme.dart';
import 'custom/checkbox_theme.dart';
import 'custom/chip_theme.dart';
import 'custom/elevated_button_theme.dart';
import 'custom/outlined_theme_button.dart';
import 'custom/text_field_theme.dart';
import 'custom/text_theme.dart';

class UAppTheme {
  UAppTheme._();

  /// Single Dark Theme for UnFold (Big Stone dark background)
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    primaryColor: UColors.brightSun,
    fontFamily: 'Manrope',
    brightness: Brightness.dark,
    textTheme: UTextTheme.darkTextTheme,
    chipTheme: UChipTheme.darkChipTheme,
    appBarTheme: UAppBarTheme.darkAppBarTheme,
    checkboxTheme: UCheckBoxTheme.darkCheckboxTheme,
    bottomSheetTheme: UBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: UElevatedButtonTheme.darkElevatedThemeButton,
    outlinedButtonTheme: UOutlinedThemeButton.darkOutlinedThemeButton,
    inputDecorationTheme: UTextFieldTheme.darkInputDecorationTheme,
    scaffoldBackgroundColor: UColors.background,

    // ── Global Text Cursor & Selection Handle Styling (Bright Sun #FCDB32) ──
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: UColors.brightSun,
      selectionColor: Color(0x66FCDB32), // Translucent Bright Sun selection
      selectionHandleColor: UColors.brightSun,
    ),

    // ── Global Progress & Activity Indicator Theme (Bright Sun #FCDB32) ──
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: UColors.brightSun,
      linearMinHeight: 4.0,
    ),

    // ── Global Color Scheme (Bright Sun primary / accent) ──
    colorScheme: const ColorScheme.dark(
      primary: UColors.brightSun,
      onPrimary: UColors.background,
      secondary: UColors.brightSun,
      onSecondary: UColors.background,
      surface: UColors.surface,
      onSurface: UColors.softWhite,
      error: UColors.error,
      onError: UColors.softWhite,
    ),
  );
}
