import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/sizes.dart';

class UTextFieldTheme {
  UTextFieldTheme._();

  static final darkInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 2,
    prefixIconColor: UColors.textMuted,
    suffixIconColor: UColors.textMuted,
    filled: true,
    fillColor: UColors.surface,
    labelStyle: const TextStyle().copyWith(fontSize: USizes.fontSizeMd, color: UColors.textSecondary, fontFamily: 'Manrope'),
    hintStyle: const TextStyle().copyWith(fontSize: USizes.fontSizeMd, color: UColors.textMuted, fontFamily: 'Manrope'),
    errorStyle: const TextStyle().copyWith(fontStyle: FontStyle.normal, color: UColors.error, fontFamily: 'Manrope'),
    floatingLabelStyle: const TextStyle().copyWith(color: UColors.primary, fontFamily: 'Manrope'),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: UColors.border),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: UColors.border),
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1.5, color: UColors.primary),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: UColors.error),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 2, color: UColors.error),
    ),
  );
}
