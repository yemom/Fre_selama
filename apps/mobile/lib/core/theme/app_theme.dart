import 'package:flutter/material.dart';
import 'app_tokens.dart';

class AppTheme {
  AppTheme._();

  static ThemeData light() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppTokens.orthodoxGreen,
      onPrimary: Colors.white,
      secondary: AppTokens.warmGold,
      onSecondary: AppTokens.lightTextPrimary,
      tertiary: AppTokens.traditionalBurgundy,
      onTertiary: Colors.white,
      error: AppTokens.traditionalBurgundy,
      onError: Colors.white,
      surface: AppTokens.lightSurface,
      onSurface: AppTokens.lightTextPrimary,
      surfaceContainerHighest: AppTokens.lightSurfaceAlt,
      outline: AppTokens.lightBorder,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: Colors.transparent,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppTokens.orthodoxGreen,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: AppTokens.lightSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          side: const BorderSide(color: AppTokens.lightBorder),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppTokens.lightSurface.withValues(alpha: 0.88),
        indicatorColor: AppTokens.orthodoxGreen.withValues(alpha: 0.14),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 11.5,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected
                ? AppTokens.orthodoxGreen
                : AppTokens.lightTextSecondary,
            fontFamilyFallback: AppTokens.ethiopicFallbackFonts,
          );
        }),
      ),
      textTheme: _buildTextTheme(
        AppTokens.lightTextPrimary,
        AppTokens.lightTextSecondary,
      ),
      dividerColor: AppTokens.lightBorder,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppTokens.orthodoxGreen,
          foregroundColor: AppTokens.lightBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppTokens.lightSurface,
        prefixIconColor: AppTokens.orthodoxGreen,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          borderSide: const BorderSide(color: AppTokens.lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          borderSide: const BorderSide(color: AppTokens.lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          borderSide: const BorderSide(
            color: AppTokens.orthodoxGreen,
            width: 1.5,
          ),
        ),
      ),
    );
  }

  static ThemeData dark() {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppTokens.darkGreenAccent,
      onPrimary: Colors.white,
      secondary: AppTokens.warmGold,
      onSecondary: AppTokens.darkBackground,
      tertiary: AppTokens.traditionalBurgundy,
      onTertiary: Colors.white,
      error: Color(0xFFD96B6B),
      onError: Colors.black,
      surface: AppTokens.darkSurface,
      onSurface: AppTokens.darkTextPrimary,
      surfaceContainerHighest: AppTokens.darkSurfaceAlt,
      outline: AppTokens.darkBorder,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: Colors.transparent,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppTokens.warmGoldSoft,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: AppTokens.darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          side: const BorderSide(color: AppTokens.darkBorder),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppTokens.darkSurface.withValues(alpha: 0.9),
        indicatorColor: AppTokens.warmGold.withValues(alpha: 0.2),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 11.5,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected
                ? AppTokens.warmGoldSoft
                : AppTokens.darkTextSecondary,
            fontFamilyFallback: AppTokens.ethiopicFallbackFonts,
          );
        }),
      ),
      textTheme: _buildTextTheme(
        AppTokens.darkTextPrimary,
        AppTokens.darkTextSecondary,
      ),
      dividerColor: AppTokens.darkBorder,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppTokens.orthodoxGreen,
          foregroundColor: AppTokens.darkTextPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppTokens.darkSurface,
        prefixIconColor: AppTokens.warmGoldSoft,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          borderSide: const BorderSide(color: AppTokens.darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          borderSide: const BorderSide(color: AppTokens.darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          borderSide: const BorderSide(color: AppTokens.warmGold, width: 1.5),
        ),
      ),
    );
  }

  static TextTheme _buildTextTheme(Color primary, Color secondary) {
    return TextTheme(
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 1.35,
        color: primary,
        fontFamilyFallback: AppTokens.ethiopicFallbackFonts,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 1.35,
        color: primary,
        fontFamilyFallback: AppTokens.ethiopicFallbackFonts,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: primary,
        fontFamilyFallback: AppTokens.ethiopicFallbackFonts,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        height: 1.65,
        color: primary,
        fontFamilyFallback: AppTokens.ethiopicFallbackFonts,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.55,
        color: primary,
        fontFamilyFallback: AppTokens.ethiopicFallbackFonts,
      ),
      bodySmall: TextStyle(
        fontSize: 12.5,
        height: 1.4,
        color: secondary,
        fontFamilyFallback: AppTokens.ethiopicFallbackFonts,
      ),
    );
  }
}
