import 'package:flutter/material.dart';

class AppThemeColors {
  static const background = Color(0xFF0F172A);
  static const panel = Color(0xFF1E293B);
  static const muted = Color(0xFF94A3B8);
  static const primary = Color(0xFF6366F1);
  static const panelBorder = Color(0xFF334155);
}

class AppTheme {
  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppThemeColors.primary,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: AppThemeColors.background,
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
