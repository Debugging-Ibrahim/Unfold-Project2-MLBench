import 'package:flutter/material.dart';
import '../../utils/constants/sizes.dart';

class USpacesStyle {
  USpacesStyle._();

  static const EdgeInsetsGeometry paddingwithAppBarHeight = EdgeInsets.only(
    top: USizes.appBarHeight,
    left: USizes.defaultSpace,
    right: USizes.defaultSpace,
    bottom: USizes.defaultSpace,
  );
}
