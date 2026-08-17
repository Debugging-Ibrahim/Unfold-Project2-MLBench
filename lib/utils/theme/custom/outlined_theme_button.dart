import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class UOutlinedThemeButton {
  UOutlinedThemeButton._();

  static final darkOutlinedThemeButton = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      elevation: 0,
      foregroundColor: UColors.textPrimary,
      side: const BorderSide(color: UColors.border),
      textStyle: const TextStyle(fontSize: 16, color: UColors.textPrimary, fontWeight: FontWeight.w600, fontFamily: 'Manrope'),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
  );
}
