import 'package:flutter/material.dart';
import 'package:foodie_admin/core/constant/app_colors.dart';

class AppTheme {
  AppTheme._();

  // ================= LIGHT =================
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.light.background,
    extensions: [AppColors.light],
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.light.primary,
      onPrimary: Colors.white,
      secondary: AppColors.light.secondary,
      onSecondary: Colors.black,
      error: AppColors.light.error,
      onError: Colors.white,
      surface: AppColors.light.surface,
      onSurface: AppColors.light.textPrimary,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.light.primary,
      foregroundColor: Colors.white,
      elevation: 0,
    ),

    cardColor: AppColors.light.surface,

    textTheme: TextTheme(
      bodyLarge: TextStyle(color: AppColors.light.textPrimary),
      bodyMedium: TextStyle(color: AppColors.light.textSecondary),
    ),
  );

  // ================= DARK =================
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.dark.background,
    extensions: [AppColors.dark],
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.dark.primary,
      onPrimary: Colors.white,
      secondary: AppColors.dark.secondary,
      onSecondary: Colors.black,
      error: AppColors.dark.error,
      onError: Colors.white,
      surface: AppColors.dark.surface,
      onSurface: AppColors.dark.textPrimary,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.dark.surface,
      foregroundColor: Colors.white,
      elevation: 0,
    ),

    cardColor: AppColors.dark.surface,

    textTheme: TextTheme(
      bodyLarge: TextStyle(color: AppColors.dark.textPrimary),
      bodyMedium: TextStyle(color: AppColors.dark.textSecondary),
    ),
  );

}
