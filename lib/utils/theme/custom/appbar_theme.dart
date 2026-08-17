import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class UAppBarTheme {
  UAppBarTheme._();

  static const darkAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    iconTheme: IconThemeData(color: UColors.textPrimary, size: 24),
    actionsIconTheme: IconThemeData(color: UColors.textPrimary, size: 24),
    titleTextStyle: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      fontFamily: 'Boldonse',
      color: UColors.textPrimary,
    ),
  );
}
