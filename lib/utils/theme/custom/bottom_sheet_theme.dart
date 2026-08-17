import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class UBottomSheetTheme {
  UBottomSheetTheme._();

  static final darkBottomSheetTheme = BottomSheetThemeData(
    showDragHandle: true,
    backgroundColor: UColors.backgroundDeep,
    modalBackgroundColor: UColors.backgroundDeep,
    dragHandleColor: UColors.border,
    constraints: const BoxConstraints(minWidth: double.infinity),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
  );
}
