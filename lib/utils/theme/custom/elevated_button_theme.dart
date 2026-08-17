import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class UElevatedButtonTheme {
  UElevatedButtonTheme._();

  static final darkElevatedThemeButton = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: UColors.background,
      backgroundColor: UColors.primary,
      disabledBackgroundColor: UColors.buttonDisabled,
      disabledForegroundColor: UColors.textMuted,
      side: const BorderSide(color: UColors.primary),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      textStyle: const TextStyle(fontSize: 16, color: UColors.background, fontWeight: FontWeight.w600, fontFamily: 'Manrope'),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}
