import 'package:flutter/material.dart';

class AppColors {
  // Warna utama yang tetap sama di kedua mode
  static const Color primaryColor = Color(0xFF069240);
  static const Color deepGreen = Color(0xFF023C1F);
  static const Color mutedGold = Color(0xFFC09B59);

  // Warna untuk Light Mode
  static const Color lightBackground = Color(0xFFF5F5F5);
  static const Color lightCard = Colors.white;
  static const Color lightSurface = Color(0xFFEEEEEE);
  static const Color lightText = Color(0xFF333333);
  static const Color lightTextSecondary = Color(0xFF666666);

  // Warna untuk Dark Mode
  static const Color darkBackground = Color(0xFF1E1E1E);
  static const Color darkCard = Color(0xFF2B2B2B);
  static const Color darkSurface = Color(0xFF363636);
  static const Color darkText = Colors.white;
  static const Color darkTextSecondary = Color(0xFFB0B0B0);
}

// Extension untuk memudahkan akses berdasarkan theme
extension ThemeColors on BuildContext {
  Color get backgroundColor => Theme.of(this).brightness == Brightness.dark
      ? AppColors.darkBackground
      : AppColors.lightBackground;

  Color get cardColor => Theme.of(this).brightness == Brightness.dark
      ? AppColors.darkCard
      : AppColors.lightCard;

  Color get surfaceColor => Theme.of(this).brightness == Brightness.dark
      ? AppColors.darkSurface
      : AppColors.lightSurface;

  Color get textColor => Theme.of(this).brightness == Brightness.dark
      ? AppColors.darkText
      : AppColors.lightText;

  Color get textSecondaryColor => Theme.of(this).brightness == Brightness.dark
      ? AppColors.darkTextSecondary
      : AppColors.lightTextSecondary;
}