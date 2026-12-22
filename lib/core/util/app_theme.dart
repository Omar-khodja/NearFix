import 'package:fixnear/core/util/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    colorScheme: const ColorScheme.dark(
      primary: AppColorsDark.primary,
      onPrimary: AppColorsDark.surface,

      secondary: AppColorsDark.secondary,
      onSecondary: AppColorsDark.surface,

      tertiary: AppColorsDark.accent,
      onTertiary: AppColorsDark.surface,

      surface: AppColorsDark.neutral,
      onSurface: AppColorsDark.textPrimary,

      surfaceContainer: AppColorsDark.surfaceContainer,

      outline: AppColorsDark.outline,
      outlineVariant: AppColorsDark.borderSubtle,

      error: AppColorsDark.error,
      onError: AppColorsDark.white,
    ),

    scaffoldBackgroundColor: AppColorsDark.neutral,

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColorsDark.neutral,
      foregroundColor: AppColorsDark.textPrimary,
      elevation: 0,
      centerTitle: false,
    ),



 

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColorsDark.primary,
        foregroundColor: AppColorsDark.surface,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

 
    dividerTheme: const DividerThemeData(
      color: AppColorsDark.borderSubtle,
      thickness: 1,
    ),

    iconTheme: const IconThemeData(color: AppColorsDark.textPrimary),

    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColorsDark.textPrimary),
      bodyMedium: TextStyle(color: AppColorsDark.textPrimary),
      bodySmall: TextStyle(color: AppColorsDark.textMuted),
      titleLarge: TextStyle(
        color: AppColorsDark.textPrimary,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(color: AppColorsDark.textPrimary),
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
