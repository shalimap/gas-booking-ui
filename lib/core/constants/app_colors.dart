import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Luxury Gold (Primary)
  static const Color primaryLight = Color(0xFFC9A84C);
  static const Color primaryDark = Color(0xFFD4B96A);

  // Deep Navy (Secondary/Background for Dark)
  static const Color navy = Color(0xFF0D1F3C);
  static const Color navyLight = Color(0xFF19325B);

  // Backgrounds
  static const Color backgroundLight = Color(0xFFF8F9FB);
  static const Color backgroundDark = Color(0xFF0A1526);
  static const Color surfaceLight = Colors.white;
  static const Color surfaceDark = Color(0xFF11223E);

  // Text
  static const Color textPrimaryLight = Color(0xFF2D3142);
  static const Color textSecondaryLight = Color(0xFF9098B1);
  static const Color textPrimaryDark = Color(0xFFF4F5F7);
  static const Color textSecondaryDark = Color(0xFF8C96A8);

  // States
  static const Color error = Color(0xFFE63946);
  static const Color success = Color(0xFF2A9D8F);
  static const Color warning = Color(0xFFE9C46A);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFC9A84C), Color(0xFFE4C978)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
