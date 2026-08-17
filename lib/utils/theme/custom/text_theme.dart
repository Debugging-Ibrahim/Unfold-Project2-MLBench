import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class UTextTheme {
  UTextTheme._();

  /// -- Display / Headline font: Boldonse / Hogiva
  /// -- Body / UI font: Manrope

  static final darkTextTheme = TextTheme(
    // ── Headlines & Display — Boldonse / Hogiva ──
    headlineLarge: const TextStyle().copyWith(fontSize: 32, fontWeight: FontWeight.bold, fontFamily: 'Boldonse', color: UColors.textPrimary),
    headlineMedium: const TextStyle().copyWith(fontSize: 24, fontWeight: FontWeight.w600, fontFamily: 'Boldonse', color: UColors.textPrimary),
    headlineSmall: const TextStyle().copyWith(fontSize: 18, fontWeight: FontWeight.w600, fontFamily: 'Boldonse', color: UColors.textPrimary),

    // ── Titles — Manrope ──
    titleLarge: const TextStyle().copyWith(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'Manrope', color: UColors.textPrimary),
    titleMedium: const TextStyle().copyWith(fontSize: 16, fontWeight: FontWeight.w500, fontFamily: 'Manrope', color: UColors.textPrimary),
    titleSmall: const TextStyle().copyWith(fontSize: 16, fontWeight: FontWeight.w400, fontFamily: 'Manrope', color: UColors.textPrimary),

    // ── Body — Manrope ──
    bodyLarge: const TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.w500, fontFamily: 'Manrope', color: UColors.textPrimary),
    bodyMedium: const TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.normal, fontFamily: 'Manrope', color: UColors.textPrimary),
    bodySmall: const TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.w500, fontFamily: 'Manrope', color: UColors.textSecondary),

    // ── Labels — Manrope ──
    labelLarge: const TextStyle().copyWith(fontSize: 12, fontWeight: FontWeight.normal, fontFamily: 'Manrope', color: UColors.textPrimary),
    labelMedium: const TextStyle().copyWith(fontSize: 12, fontWeight: FontWeight.normal, fontFamily: 'Manrope', color: UColors.textMuted),
  );
}
