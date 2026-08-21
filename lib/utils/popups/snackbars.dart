import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../constants/colors.dart';

/// USnackbars: Centralized theme-aligned snackbar utility for UnFold.
/// Displays clean, elegant snackbar notifications styled with Big Stone & Bright Sun design tokens.
class USnackbars {
  USnackbars._();

  /// Display a theme-aligned Error Snackbar
  static void showError({
    String title = 'Error',
    required String message,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 4),
      margin: const EdgeInsets.all(16.0),
      borderRadius: 20.0,
      backgroundColor: UColors.background, // Big Stone #141D38
      colorText: UColors.softWhite,
      borderColor: UColors.error.withValues(alpha: 0.5),
      borderWidth: 1.2,
      boxShadows: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.45),
          blurRadius: 16.0,
          offset: const Offset(0, 6),
        ),
      ],
      icon: const Icon(
        Iconsax.warning_2,
        color: UColors.error,
        size: 24.0,
      ),
      titleText: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Manrope',
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
          color: UColors.brightSun,
        ),
      ),
      messageText: Text(
        message,
        style: const TextStyle(
          fontFamily: 'Manrope',
          fontSize: 13.0,
          fontWeight: FontWeight.w500,
          color: UColors.softWhite,
        ),
      ),
    );
  }

  /// Display a theme-aligned Success Snackbar
  static void showSuccess({
    String title = 'Success',
    required String message,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(16.0),
      borderRadius: 20.0,
      backgroundColor: UColors.background, // Big Stone #141D38
      colorText: UColors.softWhite,
      borderColor: UColors.brightSun.withValues(alpha: 0.4),
      borderWidth: 1.2,
      boxShadows: [
        BoxShadow(
          color: UColors.brightSun.withValues(alpha: 0.2),
          blurRadius: 16.0,
          offset: const Offset(0, 4),
        ),
      ],
      icon: const Icon(
        Iconsax.tick_circle,
        color: UColors.brightSun,
        size: 24.0,
      ),
      titleText: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Manrope',
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
          color: UColors.brightSun,
        ),
      ),
      messageText: Text(
        message,
        style: const TextStyle(
          fontFamily: 'Manrope',
          fontSize: 13.0,
          fontWeight: FontWeight.w500,
          color: UColors.softWhite,
        ),
      ),
    );
  }

  /// Display a theme-aligned Warning / Info Snackbar
  static void showWarning({
    String title = 'Notice',
    required String message,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(16.0),
      borderRadius: 20.0,
      backgroundColor: UColors.background, // Big Stone #141D38
      colorText: UColors.softWhite,
      borderColor: UColors.dustyBlue.withValues(alpha: 0.4),
      borderWidth: 1.2,
      boxShadows: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.35),
          blurRadius: 14.0,
          offset: const Offset(0, 4),
        ),
      ],
      icon: const Icon(
        Iconsax.info_circle,
        color: UColors.dustyBlue,
        size: 24.0,
      ),
      titleText: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Manrope',
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
          color: UColors.brightSun,
        ),
      ),
      messageText: Text(
        message,
        style: const TextStyle(
          fontFamily: 'Manrope',
          fontSize: 13.0,
          fontWeight: FontWeight.w500,
          color: UColors.softWhite,
        ),
      ),
    );
  }

  /// Alias for showWarning / Info Snackbar
  static void showInfo({
    String title = 'Information',
    required String message,
  }) {
    showWarning(title: title, message: message);
  }
}
