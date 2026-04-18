// lib/core/constants/app_text_style.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';
import 'app_dimensions.dart';

class AppTextStyle {
  /// Get text style based on theme
  static TextStyle _getStyle({
    required double fontSize,
    required FontWeight fontWeight,
    required Color lightColor,
    required Color darkColor,
    required BuildContext context,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GoogleFonts.gabarito(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: isDark ? darkColor : lightColor,
    );
  }

  // ============== DYNAMIC TEXT STYLES (Theme Aware) ==============

  // Regular styles (adapts to theme)
  static TextStyle regular8(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA8.sp,
    fontWeight: FontWeight.w400,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle regular10(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA10.sp,
    fontWeight: FontWeight.w400,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle regular12(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA12.sp,
    fontWeight: FontWeight.w400,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle regular14(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA14.sp,
    fontWeight: FontWeight.w400,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle regular16(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA16.sp,
    fontWeight: FontWeight.w400,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle regular18(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA18.sp,
    fontWeight: FontWeight.w400,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle regular20(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA20.sp,
    fontWeight: FontWeight.w400,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle regular22(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA22.sp,
    fontWeight: FontWeight.w400,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle regular24(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA24.sp,
    fontWeight: FontWeight.w400,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  // Medium styles (adapts to theme)
  static TextStyle medium12(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA12.sp,
    fontWeight: FontWeight.w500,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle medium14(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA14.sp,
    fontWeight: FontWeight.w500,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle medium16(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA16.sp,
    fontWeight: FontWeight.w500,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle medium18(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA18.sp,
    fontWeight: FontWeight.w500,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle medium20(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA20.sp,
    fontWeight: FontWeight.w500,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle medium22(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA22.sp,
    fontWeight: FontWeight.w500,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle medium24(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA24.sp,
    fontWeight: FontWeight.w500,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  // Bold styles (adapts to theme)
  static TextStyle bold12(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA12.sp,
    fontWeight: FontWeight.w600,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle bold14(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA14.sp,
    fontWeight: FontWeight.w600,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle bold16(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA16.sp,
    fontWeight: FontWeight.w600,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle bold18(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA18.sp,
    fontWeight: FontWeight.w600,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle bold20(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA20.sp,
    fontWeight: FontWeight.w600,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle bold22(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA22.sp,
    fontWeight: FontWeight.w600,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle bold24(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA24.sp,
    fontWeight: FontWeight.w600,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle bold26(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA26.sp,
    fontWeight: FontWeight.w600,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle bold28(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA28.sp,
    fontWeight: FontWeight.w600,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  static TextStyle bold30(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA30.sp,
    fontWeight: FontWeight.w600,
    lightColor: AppColors.lightText,
    darkColor: AppColors.darkText,
    context: context,
  );

  // Secondary text styles (Grey - adapts to theme)
  static TextStyle regularSecondary12(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA12.sp,
    fontWeight: FontWeight.w400,
    lightColor: AppColors.lightTextSecondary,
    darkColor: AppColors.darkTextSecondary,
    context: context,
  );

  static TextStyle regularSecondary14(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA14.sp,
    fontWeight: FontWeight.w400,
    lightColor: AppColors.lightTextSecondary,
    darkColor: AppColors.darkTextSecondary,
    context: context,
  );

  static TextStyle regularSecondary16(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA16.sp,
    fontWeight: FontWeight.w400,
    lightColor: AppColors.lightTextSecondary,
    darkColor: AppColors.darkTextSecondary,
    context: context,
  );

  static TextStyle mediumSecondary14(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA14.sp,
    fontWeight: FontWeight.w500,
    lightColor: AppColors.lightTextSecondary,
    darkColor: AppColors.darkTextSecondary,
    context: context,
  );

  static TextStyle mediumSecondary16(BuildContext context) => _getStyle(
    fontSize: AppDimens.fontSizeA16.sp,
    fontWeight: FontWeight.w500,
    lightColor: AppColors.lightTextSecondary,
    darkColor: AppColors.darkTextSecondary,
    context: context,
  );

  // ============== STATIC STYLES (Keep your existing styles) ==============

  // Primary Color Styles (Same for both themes)
  static TextStyle regularPrimary12 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA12.sp,
      color: AppColors.primary,
      fontWeight: FontWeight.w400);

  static TextStyle regularPrimary14 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA14.sp,
      color: AppColors.primary,
      fontWeight: FontWeight.w400);

  static TextStyle regularPrimary16 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA16.sp,
      color: AppColors.primary,
      fontWeight: FontWeight.w400);

  static TextStyle mediumPrimary14 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA14.sp,
      color: AppColors.primary,
      fontWeight: FontWeight.w500);

  static TextStyle mediumPrimary16 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA16.sp,
      color: AppColors.primary,
      fontWeight: FontWeight.w500);

  static TextStyle boldPrimary14 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA14.sp,
      color: AppColors.primary,
      fontWeight: FontWeight.w600);

  static TextStyle boldPrimary16 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA16.sp,
      color: AppColors.primary,
      fontWeight: FontWeight.w600);

  static TextStyle boldPrimary18 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA18.sp,
      color: AppColors.primary,
      fontWeight: FontWeight.w600);

  static TextStyle boldPrimary20 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA20.sp,
      color: AppColors.primary,
      fontWeight: FontWeight.w600);

  // White Styles (For use on colored backgrounds)
  static TextStyle regularWhite12 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA12.sp,
      color: AppColors.white,
      fontWeight: FontWeight.w400);

  static TextStyle regularWhite14 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA14.sp,
      color: AppColors.white,
      fontWeight: FontWeight.w400);

  static TextStyle regularWhite16 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA16.sp,
      color: AppColors.white,
      fontWeight: FontWeight.w400);

  static TextStyle mediumWhite14 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA14.sp,
      color: AppColors.white,
      fontWeight: FontWeight.w500);

  static TextStyle mediumWhite16 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA16.sp,
      color: AppColors.white,
      fontWeight: FontWeight.w500);

  static TextStyle boldWhite14 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA14.sp,
      color: AppColors.white,
      fontWeight: FontWeight.w600);

  static TextStyle boldWhite16 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA16.sp,
      color: AppColors.white,
      fontWeight: FontWeight.w600);

  static TextStyle boldWhite18 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA18.sp,
      color: AppColors.white,
      fontWeight: FontWeight.w600);

  static TextStyle boldWhite20 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA20.sp,
      color: AppColors.white,
      fontWeight: FontWeight.w600);

  static TextStyle boldWhite22 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA22.sp,
      color: AppColors.white,
      fontWeight: FontWeight.w600);

  // Error Styles
  static TextStyle regularError12 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA12.sp,
      color: AppColors.error,
      fontWeight: FontWeight.w400);

  static TextStyle regularError14 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA14.sp,
      color: AppColors.error,
      fontWeight: FontWeight.w400);

  static TextStyle mediumError14 = GoogleFonts.gabarito(
      fontSize: AppDimens.fontSizeA14.sp,
      color: AppColors.error,
      fontWeight: FontWeight.w500);
}