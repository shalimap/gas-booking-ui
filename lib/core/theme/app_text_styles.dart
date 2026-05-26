import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle get _baseFontEn => GoogleFonts.poppins();
  static TextStyle get _baseFontAr => GoogleFonts.cairo();

  static TextStyle getFont(BuildContext context, {bool isArabic = false}) {
    return isArabic ? _baseFontAr : _baseFontEn;
  }

  static TextTheme getTextTheme(bool isDark, bool isArabic) {
    final baseFont = isArabic ? _baseFontAr : _baseFontEn;
    final color = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;

    return TextTheme(
      displayLarge: baseFont.copyWith(fontSize: 57.sp, fontWeight: FontWeight.bold, color: color, letterSpacing: -0.25),
      displayMedium: baseFont.copyWith(fontSize: 45.sp, fontWeight: FontWeight.bold, color: color),
      displaySmall: baseFont.copyWith(fontSize: 36.sp, fontWeight: FontWeight.bold, color: color),
      headlineLarge: baseFont.copyWith(fontSize: 32.sp, fontWeight: FontWeight.bold, color: color),
      headlineMedium: baseFont.copyWith(fontSize: 28.sp, fontWeight: FontWeight.w600, color: color),
      headlineSmall: baseFont.copyWith(fontSize: 24.sp, fontWeight: FontWeight.w600, color: color),
      titleLarge: baseFont.copyWith(fontSize: 22.sp, fontWeight: FontWeight.w600, color: color),
      titleMedium: baseFont.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600, color: color, letterSpacing: 0.15),
      titleSmall: baseFont.copyWith(fontSize: 14.sp, fontWeight: FontWeight.w500, color: color, letterSpacing: 0.1),
      bodyLarge: baseFont.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w400, color: color, letterSpacing: 0.5),
      bodyMedium: baseFont.copyWith(fontSize: 14.sp, fontWeight: FontWeight.w400, color: color, letterSpacing: 0.25),
      bodySmall: baseFont.copyWith(fontSize: 12.sp, fontWeight: FontWeight.w400, color: color, letterSpacing: 0.4),
      labelLarge: baseFont.copyWith(fontSize: 14.sp, fontWeight: FontWeight.w500, color: color, letterSpacing: 0.1),
      labelMedium: baseFont.copyWith(fontSize: 12.sp, fontWeight: FontWeight.w500, color: color, letterSpacing: 0.5),
      labelSmall: baseFont.copyWith(fontSize: 11.sp, fontWeight: FontWeight.w500, color: color, letterSpacing: 0.5),
    );
  }
}
