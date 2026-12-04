import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF2864D9);
  static const Color darkBlue = Color(0xFF10427D);

  static const Color background = Color(0xFFF5F7FA);
  static const Color fieldBackground = Color(0xFFF1F4F9);

  static const Color border = Color(0xFFD9E0EA);
  static const Color textPrimary = Color(0xFF222222);
  static const Color textSecondary = Color(0xFF888888);

  static const Color success = Color(0xFF28A745);
  static const Color warning = Color(0xFFFF9800);
  static const Color danger = Color(0xFFE53935);
}

class AppSizes {
  static const double pagePadding = 24;
  static const double fieldRadius = 8;

  static const double gapSmall = 12;
  static const double gapMedium = 16;
  static const double gapLarge = 24;
  static const double gapXLarge = 32;

  static const double buttonHeight = 50;
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: Colors.white,

      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.darkBlue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.fieldBackground,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            AppSizes.fieldRadius,
          ),
          borderSide: const BorderSide(
            color: AppColors.border,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            AppSizes.fieldRadius,
          ),
          borderSide: const BorderSide(
            color: AppColors.border,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            AppSizes.fieldRadius,
          ),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}

// Giữ tương thích với code các màn hình cũ.
const Color primaryColor = AppColors.primary;