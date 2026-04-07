import 'package:flutter/material.dart';
import 'package:foodie_admin/core/constant/app_colors.dart';

extension ThemeExtensionX on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;

  TextTheme get text => Theme.of(this).textTheme;

  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
