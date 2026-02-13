import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Light bluish theme colors
  static const Color surfaceLight = Color(0xFFF0F7FF); // Very light blue background
  static const Color surfaceCard = Color(0xFFFFFFFF); // White cards
  static const Color surfaceElevated = Color(0xFFE8F4FD); // Light blue elevated surfaces
  static const Color accentBlue = Color(0xFF4A90E2); // Nice blue accent
  static const Color accentBlueBright = Color(0xFF5BA3F5); // Brighter blue
  static const Color textPrimary = Color(0xFF1A1A2E); // Dark text
  static const Color textSecondary = Color(0xFF6B7280); // Gray text
  static const Color borderSubtle = Color(0xFFE0E7EF); // Light border

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: surfaceLight,
      colorScheme: const ColorScheme.light(
        primary: accentBlue,
        onPrimary: Colors.white,
        surface: surfaceLight,
        onSurface: textPrimary,
        outline: borderSubtle,
      ),
      textTheme: GoogleFonts.spaceGroteskTextTheme(
        ThemeData.light().textTheme.copyWith(
              bodyLarge: const TextStyle(color: textPrimary),
              bodyMedium: const TextStyle(color: textSecondary),
              titleLarge: const TextStyle(color: textPrimary, fontWeight: FontWeight.w600),
              headlineMedium: const TextStyle(color: textPrimary, fontWeight: FontWeight.bold),
            ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: surfaceLight,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.spaceGrotesk(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceCard,
        elevation: 2,
        shadowColor: Colors.black.withValues(alpha: 0.05),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentBlue,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600, fontSize: 16),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surfaceCard,
        selectedItemColor: accentBlue,
        unselectedItemColor: textSecondary,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
