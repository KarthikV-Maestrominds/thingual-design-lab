import 'package:flutter/material.dart';

/// Thingual Color System
/// Premium, modern, AI-native color palette
class AppColors {
  // Primary Colors - Core Brand
  static const Color deepIndigo = Color(0xFF4338CA); // #4338CA
  static const Color vividCyan = Color(0xFF06B6D4); // #06B6D4
  static const Color amber = Color(0xFFF59E0B); // #F59E0B

  // Neutral Colors - Backgrounds & Text
  static const Color ink = Color(0xFF0F172A); // #0F172A - Dark background
  static const Color cloud = Color(0xFFF8FAFC); // #F8FAFC - Light surface

  // Extended Neutrals for depth
  static const Color slate950 = Color(0xFF020617);
  static const Color slate900 = Color(0xFF0F172A);
  static const Color slate800 = Color(0xFF1E293B);
  static const Color slate700 = Color(0xFF334155);
  static const Color slate600 = Color(0xFF475569);
  static const Color slate500 = Color(0xFF64748B);
  static const Color slate400 = Color(0xFF94A3B8);
  static const Color slate300 = Color(0xFFCBD5E1);
  static const Color slate200 = Color(0xFFE2E8F0);
  static const Color slate100 = Color(0xFFF1F5F9);
  static const Color slate50 = Color(0xFFF8FAFC);

  // Semantic Colors
  static const Color success = Color(0xFF10B981); // Green
  static const Color warning = Color(0xFFF59E0B); // Amber (same as brand)
  static const Color error = Color(0xFFEF4444); // Red
  static const Color info = Color(0xFF3B82F6); // Blue

  // Transparent variants for surfaces
  static Color indigoGlass = deepIndigo.withOpacity(0.1);
  static Color cyanGlass = vividCyan.withOpacity(0.1);
  static Color amberGlass = amber.withOpacity(0.1);

  // Text colors for dark mode
  static const Color textPrimary = Color(0xFFF8FAFC); // cloud
  static const Color textSecondary = Color(0xFFCBD5E1); // slate300
  static const Color textTertiary = Color(0xFF94A3B8); // slate400

  // Disabled state
  static const Color disabled = Color(0xFF475569); // slate600
  static const Color disabledBg = Color(0xFF1E293B); // slate800

  // Border colors
  static const Color borderDefault = Color(0xFF334155); // slate700
  static const Color borderLight = Color(0xFF475569); // slate600
  static const Color borderFocus = vividCyan;
}
