import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Premium gradient definitions for Thingual
class AppGradients {
  // Primary CTA Gradient - Indigo to Cyan
  static const LinearGradient primaryCta = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.deepIndigo, AppColors.vividCyan],
  );

  // Premium subtle gradient - used for backgrounds
  static const LinearGradient subtleInk = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.slate950, AppColors.slate900],
  );

  // Accent gradient - Cyan to Amber
  static const LinearGradient accentGlow = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.vividCyan, AppColors.amber],
  );

  // Warm gradient - Amber focused
  static const LinearGradient warmAccent = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppColors.amber,
      Color(0xFFEC4899), // Pink accent
    ],
  );

  // Elevated surface gradient
  static LinearGradient elevatedSurface = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppColors.slate800.withOpacity(0.6),
      AppColors.slate900.withOpacity(0.4),
    ],
  );

  // Glass effect overlay
  static LinearGradient glassEffect = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Colors.white.withOpacity(0.1), Colors.white.withOpacity(0.05)],
  );
}
