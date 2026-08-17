import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class UChipTheme {
  UChipTheme._();

  static final darkChipTheme = ChipThemeData(
    disabledColor: UColors.surfaceElevated,
    labelStyle: const TextStyle(color: UColors.textPrimary, fontFamily: 'Manrope'),
    selectedColor: UColors.primary,
    backgroundColor: UColors.surface,
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    checkmarkColor: UColors.background,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: const BorderSide(color: UColors.border),
    ),
  );
}
