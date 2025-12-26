import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF2E86AB);
  static const Color primaryDark = Color(0xFF1B5E7B);
  static const Color primaryLight = Color(0xFF5FA8D3);
  static const Color primaryContainer =
      Color(0xFFE8F4FB); // Added this - light blue variant
  static const Color primaryWithOpacity =
      Color(0x1A2E86AB); // Fixed: uses your primary color

  // Secondary Colors
  static const Color secondary = Color(0xFFA23B72);
  static const Color accent = Color(0xFFF18F01);

  // Neutral Colors
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF212529);
  static const Color onSurfaceVariant = Color(0xFF495057);

  // Semantic Colors
  static const Color success = Color(0xFF28A745);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFDC3545);
  static const Color info = Color(0xFF17A2B8);

  // Financial Colors
  static const Color income = Color(0xFF28A745);
  static const Color expense = Color(0xFFDC3545);
  static const Color savings = Color(0xFF17A2B8);
  static const Color surfaceVariant = Color(0xFFE0E0E0);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF5F5F5);

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight],
  );
  // app_colors.dart
}
