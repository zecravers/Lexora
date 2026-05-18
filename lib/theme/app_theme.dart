import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: const Color(0xFFFFF8F7),

    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF523838),
      background: const Color(0xFFFFF8F7),
    ),

    textTheme: TextTheme(
      headlineLarge: GoogleFonts.notoSerif(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.8,
        color: AppColors.textPrimary,
      ),

      headlineMedium: GoogleFonts.notoSerif(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        height: 1.25,
        letterSpacing: -0.3,
        color: AppColors.textPrimary,
      ),

      headlineSmall: GoogleFonts.notoSerif(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: AppColors.textPrimary,
      ),

      bodyLarge: GoogleFonts.epilogue(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        height: 1.55,
        color: AppColors.textPrimary,
      ),

      bodyMedium: GoogleFonts.epilogue(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: AppColors.textPrimary,
      ),

      labelMedium: GoogleFonts.epilogue(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.4,
        letterSpacing: 0.8,
        color: AppColors.textPrimary,
      ),
    ),
  );
}