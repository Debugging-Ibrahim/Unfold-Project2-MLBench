import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class UCheckBoxTheme {
  UCheckBoxTheme._();

  static final darkCheckboxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    checkColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return UColors.background;
      } else {
        return UColors.textPrimary;
      }
    }),
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return UColors.primary;
      } else {
        return Colors.transparent;
      }
    }),
    side: const BorderSide(color: UColors.border, width: 1.5),
  );
}
