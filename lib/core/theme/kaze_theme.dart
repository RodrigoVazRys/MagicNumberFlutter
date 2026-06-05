import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class KazeTheme {
  KazeTheme._();

  // --- Color Palette ---
  static const _primarySeed = Color(0xFF7C3AED); // Vivid Violet
  static const _surfaceColor = Color(0xFF0F0F1A); // Near-black background
  static const _surfaceContainerColor = Color(0xFF1A1A2E); // Card surface
  static const _onSurfaceColor = Color(0xFFE8E8F0); // Light text
  static const _secondaryColor = Color(0xFF06B6D4); // Cyan accent
  static const _errorColor = Color(0xFFFF4D6D); // Soft red

  static ThemeData get dark {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _primarySeed,
        brightness: Brightness.dark,
        surface: _surfaceColor,
        onSurface: _onSurfaceColor,
        error: _errorColor,
        secondary: _secondaryColor,
      ).copyWith(
        surfaceContainer: _surfaceContainerColor,
      ),
    );

    return base.copyWith(
      scaffoldBackgroundColor: _surfaceColor,
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).apply(
        bodyColor: _onSurfaceColor,
        displayColor: _onSurfaceColor,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          color: _onSurfaceColor,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
        iconTheme: const IconThemeData(color: _onSurfaceColor),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _primarySeed,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
          elevation: 6,
          shadowColor: _primarySeed.withValues(alpha: 0.4),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _surfaceContainerColor,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: _primarySeed.withValues(alpha: 0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: _primarySeed.withValues(alpha: 0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _primarySeed, width: 2),
        ),
        hintStyle: GoogleFonts.poppins(
          color: _onSurfaceColor.withValues(alpha: 0.4),
          fontSize: 15,
        ),
        labelStyle: GoogleFonts.poppins(
          color: _onSurfaceColor.withValues(alpha: 0.6),
        ),
        floatingLabelStyle: GoogleFonts.poppins(color: _primarySeed),
      ),
      cardTheme: CardThemeData(
        color: _surfaceContainerColor,
        elevation: 8,
        shadowColor: Colors.black.withValues(alpha: 0.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: _primarySeed.withValues(alpha: 0.2)),
        ),
        margin: EdgeInsets.zero,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: _surfaceContainerColor,
        contentTextStyle: GoogleFonts.poppins(color: _onSurfaceColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
