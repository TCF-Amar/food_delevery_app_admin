import 'package:flutter/material.dart';

/// Custom theme extension for centralized, context-aware color access.
/// Use with `context.colors.someColor` for theme-resilient colors.
class AppColors extends ThemeExtension<AppColors> {
  // Brand colors
  final Color primary;
  final Color onPrimary; // Text/icons on primary
  final Color primaryVariant; // Darker/lighter variant of primary
  final Color secondary;
  final Color onSecondary; // Text/icons on secondary
  final Color secondaryVariant;

  // Background & surface
  final Color background;
  final Color onBackground; // Text/icons on background
  final Color surface;
  final Color onSurface; // Text/icons on surface

  // Text colors
  final Color textPrimary;
  final Color textSecondary;

  // Status colors
  final Color success;
  final Color error;
  final Color onError; // Text/icons on error
  final Color warning;

  // Utility colors
  final Color border;
  final Color shadow;
  final Color divider;
  final Color transparent;
  final Color white;
  final Color black;
  final Color grey;

  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.primaryVariant,
    required this.secondary,
    required this.onSecondary,
    required this.secondaryVariant,
    required this.background,
    required this.onBackground,
    required this.surface,
    required this.onSurface,
    required this.textPrimary,
    required this.textSecondary,
    required this.success,
    required this.error,
    required this.onError,
    required this.warning,
    required this.border,
    required this.shadow,
    required this.divider,
    required this.transparent,
    required this.white,
    required this.black,
    required this.grey,
  });

  @override
  AppColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryVariant,
    Color? secondary,
    Color? onSecondary,
    Color? secondaryVariant,
    Color? background,
    Color? onBackground,
    Color? surface,
    Color? onSurface,
    Color? textPrimary,
    Color? textSecondary,
    Color? success,
    Color? error,
    Color? onError,
    Color? warning,
    Color? border,
    Color? shadow,
    Color? divider,
    Color? transparent,
    Color? white,
    Color? black,
    Color? grey,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryVariant: primaryVariant ?? this.primaryVariant,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      secondaryVariant: secondaryVariant ?? this.secondaryVariant,
      background: background ?? this.background,
      onBackground: onBackground ?? this.onBackground,
      surface: surface ?? this.surface,
      onSurface: onSurface ?? this.onSurface,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      success: success ?? this.success,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      warning: warning ?? this.warning,
      border: border ?? this.border,
      shadow: shadow ?? this.shadow,
      divider: divider ?? this.divider,
      transparent: transparent ?? this.transparent,
      white: white ?? this.white,
      black: black ?? this.black,
      grey: grey ?? this.grey,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primaryVariant: Color.lerp(primaryVariant, other.primaryVariant, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      secondaryVariant: Color.lerp(
        secondaryVariant,
        other.secondaryVariant,
        t,
      )!,
      background: Color.lerp(background, other.background, t)!,
      onBackground: Color.lerp(onBackground, other.onBackground, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      border: Color.lerp(border, other.border, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      transparent: Color.lerp(transparent, other.transparent, t)!,
      white: Color.lerp(white, other.white, t)!,
      black: Color.lerp(black, other.black, t)!,
      grey: Color.lerp(grey, other.grey, t)!,
    );
  }

  // Light theme definition
  static const AppColors light = AppColors(
    primary: Color(0xFFB71C1C),
    onPrimary: Color(0xFFFFFFFF),
    primaryVariant: Color(0xFF7F0000),
    secondary: Color(0xFFFFA000),
    onSecondary: Color(0xFF000000),
    secondaryVariant: Color(0xFFFF8F00),
    background: Color(0xFFF8F9FA),
    onBackground: Color(0xFF212121),
    // surface: Color(0xFFF5F5F5),
    // surface: Color(0xFFFFF8ED),
    surface: Color(0x8AFFFFFF),
    // surface: Color(0xDcF3F0FF),
    onSurface: Color(0xFF212121),
    textPrimary: Color(0xFF212121),
    textSecondary: Color(0xCF757575),
    success: Color(0xFF2E7D32),
    error: Color(0xFFD32F2F),
    onError: Color(0xFFFFFFFF),
    warning: Color(0xFFFFC107),
    border: Color(0xFFE0E0E0),
    shadow: Color(0x1F000000),
    divider: Color(0xFFEEEEEE),
    transparent: Colors.transparent,
    white: Color(0xFFFFFFFF),
    black: Color(0xFF000000),
    grey: Color(0xFF9E9E9E),
  );

  // Dark theme definition
  static const AppColors dark = AppColors(
    primary: Color(0xFFE53935),
    onPrimary: Color(0xFFFFFFFF),
    primaryVariant: Color(0xFFB71C1C),
    secondary: Color(0xFFFFB74D),
    onSecondary: Color(0xFF000000),
    secondaryVariant: Color(0xFFFFA000),
    background: Color(0xFF121212),
    onBackground: Color(0xFFE0E0E0),
    surface: Color(0xFF1E1E1E),
    onSurface: Color(0xFFFFFFFF),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xCCB0B0B0),
    success: Color(0xFF4CAF50),
    error: Color(0xFFCF6679),
    onError: Color(0xFF000000),
    warning: Color(0xFFFFB74D),
    border: Color(0xFF3A3A3A), // Dark border for dark theme
    shadow: Color(0x3F000000),
    divider: Color(0xFF2C2C2C),
    transparent: Colors.transparent,
    white: Color(0xFFFFFFFF),
    black: Color(0xFF000000),
    grey: Color(0xFF9E9E9E),
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppColors &&
          runtimeType == other.runtimeType &&
          primary == other.primary &&
          onPrimary == other.onPrimary &&
          primaryVariant == other.primaryVariant &&
          secondary == other.secondary &&
          onSecondary == other.onSecondary &&
          secondaryVariant == other.secondaryVariant &&
          background == other.background &&
          onBackground == other.onBackground &&
          surface == other.surface &&
          onSurface == other.onSurface &&
          textPrimary == other.textPrimary &&
          textSecondary == other.textSecondary &&
          success == other.success &&
          error == other.error &&
          onError == other.onError &&
          warning == other.warning &&
          border == other.border &&
          shadow == other.shadow &&
          divider == other.divider &&
          transparent == other.transparent &&
          white == other.white &&
          black == other.black &&
          grey == other.grey;

  @override
  int get hashCode => Object.hashAll([
        primary,
        onPrimary,
        primaryVariant,
        secondary,
        onSecondary,
        secondaryVariant,
        background,
        onBackground,
        surface,
        onSurface,
        textPrimary,
        textSecondary,
        success,
        error,
        onError,
        warning,
        border,
        shadow,
        divider,
        transparent,
        white,
        black,
        grey,
      ]);
}
