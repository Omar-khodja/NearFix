import 'package:fixnear/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,

    colorScheme: const ColorScheme.dark(
      primary: AppColorsDark.primary,
      secondary: AppColorsDark.secondary,
      tertiary: AppColorsDark.tertiary,
      surface: AppColorsDark.background,
      surfaceContainer: AppColorsDark.neutral,
      onSurface: AppColorsDark.white,
      error: AppColorsDark.error,
    ),
    scaffoldBackgroundColor: AppColorsDark.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColorsDark.neutral,
      foregroundColor: AppColorsDark.white,
    ),
  );
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    colorScheme: const ColorScheme.light(
      primary: AppColorsLight.primary,
      secondary: AppColorsLight.secondary,
      tertiary: AppColorsLight.tertiary,
      surface: AppColorsLight.background,
      surfaceContainer: AppColorsLight.neutral,
      onSurface: AppColorsLight.black,
      error: AppColorsLight.error,
    ),
    scaffoldBackgroundColor: AppColorsLight.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColorsLight.neutral,
      foregroundColor: AppColorsLight.black,
    ),
  );
}
