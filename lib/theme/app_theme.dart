import 'package:flutter/material.dart';
 
class AppTheme {
  static const Color primaryBlue   = Color(0xFF1A56DB);
  static const Color lightBlue     = Color(0xFF3B82F6);
  static const Color accentBlue    = Color(0xFFEFF6FF);
  static const Color darkBlue      = Color(0xFF1E3A5F);
  static const Color cyan          = Color(0xFF06B6D4);
  static const Color purple        = Color(0xFF7C3AED);
  static const Color successGreen  = Color(0xFF10B981);
  static const Color amber         = Color(0xFFF59E0B);
  static const Color pink          = Color(0xFFEC4899);
  static const Color greyText      = Color(0xFF9CA3AF);
  static const Color lightGrey     = Color(0xFFF8FAFC);
  static const Color borderColor   = Color(0xFFE5E7EB);
  static const Color textPrimary   = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color cardShadow    = Color(0x0F1A56DB);
  static const Color darkBg        = Color(0xFF0F172A);
  static const Color darkSurface   = Color(0xFF1E293B);
  static const Color darkCard      = Color(0xFF1E293B);
  static const Color darkBorder    = Color(0xFF334155);
  static const Color darkText      = Color(0xFFF1F5F9);
  static const Color darkTextSec   = Color(0xFF94A3B8);
 
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true, brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    colorScheme: ColorScheme.fromSeed(seedColor: primaryBlue, brightness: Brightness.light),
  );
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true, brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBg,
    colorScheme: ColorScheme.fromSeed(seedColor: primaryBlue, brightness: Brightness.dark),
  );
}
 