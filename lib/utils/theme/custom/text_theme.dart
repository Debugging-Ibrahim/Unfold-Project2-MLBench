import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class UTextTheme {
  UTextTheme._();

  /// -- Headlines & Display font: Boldonse / Hogiva
  /// -- Body, Controls & UI font: Manrope
  /// -- Script Accents font: Caveat

  static final darkTextTheme = TextTheme(
    // ── Display — Boldonse & Hogiva ──
    displayLarge: const TextStyle().copyWith(fontSize: 42.0, fontWeight: FontWeight.normal, fontFamily: 'Hogiva', color: UColors.background, letterSpacing: 2.0),
    displayMedium: const TextStyle().copyWith(fontSize: 34.0, fontWeight: FontWeight.normal, fontFamily: 'Boldonse', color: UColors.softWhite, height: 1.5, letterSpacing: 0.8),
    displaySmall: const TextStyle().copyWith(fontSize: 26.0, fontWeight: FontWeight.normal, fontFamily: 'Boldonse', color: UColors.softWhite, letterSpacing: 0.5),

    // ── Headlines — Boldonse ──
    headlineLarge: const TextStyle().copyWith(fontSize: 32.0, fontWeight: FontWeight.normal, fontFamily: 'Boldonse', color: UColors.softWhite, letterSpacing: 1.0),
    headlineMedium: const TextStyle().copyWith(fontSize: 24.0, fontWeight: FontWeight.w600, fontFamily: 'Boldonse', color: UColors.softWhite),
    headlineSmall: const TextStyle().copyWith(fontSize: 18.0, fontWeight: FontWeight.w600, fontFamily: 'Boldonse', color: UColors.softWhite),

    // ── Titles — Manrope ──
    titleLarge: const TextStyle().copyWith(fontSize: 16.0, fontWeight: FontWeight.w700, fontFamily: 'Manrope', color: UColors.softWhite),
    titleMedium: const TextStyle().copyWith(fontSize: 15.0, fontWeight: FontWeight.w600, fontFamily: 'Manrope', color: UColors.softWhite),
    titleSmall: const TextStyle().copyWith(fontSize: 14.0, fontWeight: FontWeight.w500, fontFamily: 'Manrope', color: UColors.softWhite),

    // ── Body — Manrope ──
    bodyLarge: const TextStyle().copyWith(fontSize: 15.0, fontWeight: FontWeight.w500, fontFamily: 'Manrope', color: UColors.softWhite),
    bodyMedium: const TextStyle().copyWith(fontSize: 13.5, fontWeight: FontWeight.w400, fontFamily: 'Manrope', color: UColors.coolGray, height: 1.4),
    bodySmall: const TextStyle().copyWith(fontSize: 12.0, fontWeight: FontWeight.w400, fontFamily: 'Manrope', color: UColors.coolGray),

    // ── Labels — Manrope ──
    labelLarge: const TextStyle().copyWith(fontSize: 14.0, fontWeight: FontWeight.w700, fontFamily: 'Manrope', color: UColors.background),
    labelMedium: const TextStyle().copyWith(fontSize: 13.0, fontWeight: FontWeight.w600, fontFamily: 'Manrope', color: UColors.coolGray),
    labelSmall: const TextStyle().copyWith(fontSize: 11.0, fontWeight: FontWeight.w500, fontFamily: 'Manrope', color: UColors.slateGray),
  );
}

/// Extension on TextTheme for convenient access to Unfold script font styles
extension UTextThemeExtensions on TextTheme {
  TextStyle get scriptAccent => const TextStyle(
        fontFamily: 'Caveat',
        fontSize: 22.0,
        fontWeight: FontWeight.w700,
        color: UColors.background,
      );

  TextStyle get scriptAccentGold => const TextStyle(
        fontFamily: 'Caveat',
        fontSize: 22.0,
        fontWeight: FontWeight.w700,
        color: UColors.brightSun,
      );
}
