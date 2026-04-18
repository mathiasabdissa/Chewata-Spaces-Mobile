// lib/core/constants/app_theme_colors.dart
import 'package:flutter/material.dart';
import 'app_colors.dart';

/// A helper class to get theme-aware colors
class AppThemeColors {
  final BuildContext context;
  late final bool isDark;

  AppThemeColors(this.context) {
    isDark = Theme.of(context).brightness == Brightness.dark;
  }

  // Background Colors
  Color get bgColor => isDark ? AppColors.darkBgColor : AppColors.white;
  Color get splashLoader => isDark ? AppColors.white : AppColors.darkBgColor;
  Color get surface => isDark ? AppColors.darkSurface : AppColors.lightSurface;
  Color get card => isDark ? AppColors.darkCard : AppColors.lightCard;
  Color get textField => isDark ? AppColors.darkTextField : AppColors.lightTextField;

  // Text Colors
  Color get textPrimary => isDark ? AppColors.darkText : AppColors.lightText;
  Color get textSecondary => isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

  // Divider
  Color get divider => isDark ? AppColors.darkDivider : AppColors.lightDivider;

  // Primary (Same for both)
  Color get primary => AppColors.primary;

  // Icon Colors
  Color get iconPrimary => isDark ? AppColors.darkText : AppColors.lightText;
  Color get iconSecondary => isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

  // Card Shadows
  List<BoxShadow> get cardShadow => isDark
      ? []
      : [
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 10,
      offset: const Offset(0, 2),
    ),
  ];

  // Shimmer Colors
  Color get shimmerBase => isDark ? const Color(0xff2C2C2C) : const Color(0xffE0E0E0);
  Color get shimmerHighlight => isDark ? const Color(0xff3A3A3A) : const Color(0xffF5F5F5);
}

/// Extension method for easy access
extension ThemeColorsExtension on BuildContext {
  AppThemeColors get colors => AppThemeColors(this);
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}