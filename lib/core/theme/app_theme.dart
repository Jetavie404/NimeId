import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppColors {
  static const background = Color(0xFF08090E);
  static const surface = Color(0xFF141722);
  static const surfaceLight = Color(0xFF202535);
  static const primary = Color(0xFF1264FF);
  static const text = Color(0xFFF7F8FC);
  static const muted = Color(0xFF9298A8);
  static const border = Color(0x28FFFFFF);
}

abstract final class AppTheme {
  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      surface: AppColors.surface,
    ),
    textTheme: GoogleFonts.manropeTextTheme(ThemeData.dark().textTheme).apply(
      bodyColor: AppColors.text,
      displayColor: AppColors.text,
    ),
    useMaterial3: true,
  );
}
