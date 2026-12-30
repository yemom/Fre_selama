import 'package:flutter/material.dart';

/// Centralized design tokens for ፍሬ ሰላማ (Fre Selama).
/// Inspired by traditional Ethiopian Orthodox Tewahedo manuscripts & YeAlafat Zemare.
class AppTokens {
  AppTokens._();

  // Manuscript palette. Legacy names below keep feature code source-compatible.
  static const Color agedParchment = Color(0xFFE8D8B5);
  static const Color lightManuscript = Color(0xFFF5EBD4);
  static const Color palePaper = Color(0xFFEFE3CA);
  static const Color deepParchmentShadow = Color(0xFFD0BC94);
  static const Color primaryInk = Color(0xFF28231D);
  static const Color secondaryInk = Color(0xFF73533A);
  static const Color mutedInk = Color(0xFF887A65);
  static const Color primaryIndigo = Color(0xFF263C63);
  static const Color deepIndigo = Color(0xFF192A46);
  static const Color softIndigo = Color(0xFF526785);
  static const Color primaryVermilion = Color(0xFFB95135);
  static const Color deepVermilion = Color(0xFF8E392A);
  static const Color softVermilion = Color(0xFFD17A56);
  static const Color primaryGold = Color(0xFFC49A42);
  static const Color lightGold = Color(0xFFD8B96E);
  static const Color deepGold = Color(0xFF98702C);
  static const Color primaryTeal = Color(0xFF52766C);
  static const Color deepTeal = Color(0xFF395A51);

  // Official Fre Selama Sunday School Palette
  static const Color brandBurgundy = Color(0xFF7B111B);
  static const Color brandOrthodoxRed = Color(0xFF990F1B);
  static const Color brandDarkRed = Color(0xFF570D18);
  static const Color brandTraditionalGold = Color(0xFFE5B323);
  static const Color brandWarmGold = Color(0xFFC89B32);
  static const Color brandDeepForestGreen = Color(0xFF173F32);
  static const Color brandIvory = Color(0xFFFFF9EC);
  static const Color brandWarmParchment = Color(0xFFF1E4C9);
  static const Color brandDarkInk = Color(0xFF29231F);

  static const Color orthodoxGreen = primaryIndigo;
  static const Color orthodoxGreenDeep = deepIndigo;
  static const Color warmGold = primaryGold;
  static const Color warmGoldSoft = lightGold;
  static const Color mutedOlive = primaryTeal;
  static const Color traditionalBurgundy = primaryVermilion;

  // Light (Parchment / Ivory) Surfaces
  static const Color lightBackground = lightManuscript;
  static const Color lightSurface = Color(0xFFFFFAF1);
  static const Color lightSurfaceAlt = palePaper;
  static const Color lightBorder = deepParchmentShadow;
  static const Color lightTextPrimary = primaryInk;
  static const Color lightTextSecondary = secondaryInk;

  // Dark (Nighttime Reading) Surfaces
  static const Color darkBackground = Color(0xFF171714);
  static const Color darkSurface = Color(0xFF24221D);
  static const Color darkSurfaceAlt = Color(0xFF302B24);
  static const Color darkBorder = Color(0xFF484035);
  static const Color darkTextPrimary = Color(0xFFF0E4CC);
  static const Color darkTextSecondary = Color(0xFFB9AA8E);
  static const Color darkGreenAccent = Color(0xFF7088AD);

  // Typography
  static const List<String> ethiopicFallbackFonts = [
    'Noto Sans Ethiopic',
    'Noto Serif Ethiopic',
    'Kefa',
    'Abyssinica SIL',
  ];
  static const List<String> ethiopicReadingFallbackFonts = [
    'Noto Serif Ethiopic',
    'Noto Sans Ethiopic',
    'Kefa',
    'Abyssinica SIL',
  ];

  // Spacing & Radius
  static const double spaceXs = 4.0;
  static const double spaceSm = 8.0;
  static const double spaceMd = 16.0;
  static const double spaceLg = 24.0;
  static const double spaceXl = 32.0;

  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
}
