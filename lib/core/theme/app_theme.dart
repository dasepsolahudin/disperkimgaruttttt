import 'package:flutter/material.dart';

class AppTheme {
  // Color scheme matching the original design
  static const Color _primaryColor = Color(0xFF1A1A1A); // oklch(0.205 0 0)
  static const Color _secondaryColor = Color(0xFF6366F1); // oklch(0.646 0.222 280.116)
  static const Color _backgroundColor = Color(0xFFFFFFFF); // oklch(1 0 0)
  static const Color _surfaceColor = Color(0xFFFBFBFB); // oklch(0.985 0 0)
  static const Color _errorColor = Color(0xFFDC2626); // oklch(0.577 0.245 27.325)
  static const Color _successColor = Color(0xFF059669); // oklch(0.498 0.189 162.48)
  static const Color _warningColor = Color(0xFFD97706); // oklch(0.627 0.265 84.429)
  
  // Text colors
  static const Color _onPrimary = Color(0xFFFFFFFF);
  static const Color _onSurface = Color(0xFF1A1A1A);
  static const Color _onSurfaceVariant = Color(0xFF6B7280);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      
      // Color scheme
      colorScheme: const ColorScheme.light(
        primary: _primaryColor,
        secondary: _secondaryColor,
        surface: _surfaceColor,
        background: _backgroundColor,
        error: _errorColor,
        onPrimary: _onPrimary,
        onSecondary: _onPrimary,
        onSurface: _onSurface,
        onBackground: _onSurface,
        onError: _onPrimary,
        outline: Color(0xFFE5E7EB),
        outlineVariant: Color(0xFFF3F4F6),
      ),
      
      // Typography matching Geist and Manrope fonts
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontFamily: 'Geist',
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: _onSurface,
        ),
        displayMedium: TextStyle(
          fontFamily: 'Geist',
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: _onSurface,
        ),
        displaySmall: TextStyle(
          fontFamily: 'Geist',
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: _onSurface,
        ),
        headlineLarge: TextStyle(
          fontFamily: 'Geist',
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: _onSurface,
        ),
        headlineMedium: TextStyle(
          fontFamily: 'Geist',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: _onSurface,
        ),
        headlineSmall: TextStyle(
          fontFamily: 'Geist',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: _onSurface,
        ),
        titleLarge: TextStyle(
          fontFamily: 'Geist',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: _onSurface,
        ),
        titleMedium: TextStyle(
          fontFamily: 'Geist',
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: _onSurface,
        ),
        titleSmall: TextStyle(
          fontFamily: 'Geist',
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: _onSurface,
        ),
        bodyLarge: TextStyle(
          fontFamily: 'Manrope',
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: _onSurface,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'Manrope',
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: _onSurface,
          height: 1.5,
        ),
        bodySmall: TextStyle(
          fontFamily: 'Manrope',
          fontSize: 12,
          fontWeight: FontWeight.normal,
          color: _onSurfaceVariant,
          height: 1.4,
        ),
        labelLarge: TextStyle(
          fontFamily: 'Geist',
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: _onSurface,
        ),
        labelMedium: TextStyle(
          fontFamily: 'Geist',
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: _onSurface,
        ),
        labelSmall: TextStyle(
          fontFamily: 'Geist',
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: _onSurfaceVariant,
        ),
      ),
      
      // Card theme
      // FIX: Mengubah CardTheme menjadi CardThemeData
      cardTheme: CardThemeData(
        color: _surfaceColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: Color(0xFFE5E7EB), width: 1),
        ),
      ),
      
      // AppBar theme
      appBarTheme: const AppBarTheme(
        backgroundColor: _backgroundColor,
        foregroundColor: _onSurface,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'Geist',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: _onSurface,
        ),
      ),
      
      // Button themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryColor,
          foregroundColor: _onPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Geist',
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _onSurface,
          side: const BorderSide(color: Color(0xFFE5E7EB)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Geist',
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      
      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: _secondaryColor, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }
  
  static ThemeData get darkTheme {
    return lightTheme.copyWith(
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFFFFFFFF),
        secondary: _secondaryColor,
        surface: Color(0xFF1A1A1A),
        background: Color(0xFF0F0F0F),
        error: _errorColor,
        onPrimary: _primaryColor,
        onSecondary: _onPrimary,
        onSurface: Color(0xFFFBFBFB),
        onBackground: Color(0xFFFBFBFB),
        onError: _onPrimary,
        outline: Color(0xFF374151),
        outlineVariant: Color(0xFF1F2937),
      ),
    );
  }
}