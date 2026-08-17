import 'package:flutter/material.dart';
import '../../utils/constants/colors.dart';

class UShadowStyle {
  UShadowStyle._();

  static final verticalProductShadow = BoxShadow(
    color: UColors.backgroundDeep.withValues(alpha: 0.4),
    blurRadius: 20,
    spreadRadius: 2,
    offset: const Offset(0, 4),
  );

  static final horizontalProductShadow = BoxShadow(
    color: UColors.backgroundDeep.withValues(alpha: 0.4),
    blurRadius: 20,
    spreadRadius: 2,
    offset: const Offset(0, 4),
  );
}
