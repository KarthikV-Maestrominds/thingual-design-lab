import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Premium shadow system for depth and elevation
class AppShadows {
  // Soft subtle shadow - for slight elevation
  static const List<BoxShadow> soft = [
    BoxShadow(color: Color(0x0A000000), blurRadius: 4, offset: Offset(0, 2)),
  ];

  // Medium shadow - for cards and surfaces
  static const List<BoxShadow> medium = [
    BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 4)),
  ];

  // Large shadow - for floating elements
  static const List<BoxShadow> large = [
    BoxShadow(color: Color(0x1F000000), blurRadius: 24, offset: Offset(0, 12)),
  ];

  // Glow shadow - cyan accent
  static List<BoxShadow> glowCyan = [
    BoxShadow(
      color: AppColors.vividCyan.withOpacity(0.3),
      blurRadius: 20,
      spreadRadius: 0,
      offset: const Offset(0, 0),
    ),
  ];

  // Glow shadow - indigo accent
  static List<BoxShadow> glowIndigo = [
    BoxShadow(
      color: AppColors.deepIndigo.withOpacity(0.3),
      blurRadius: 20,
      spreadRadius: 0,
      offset: const Offset(0, 0),
    ),
  ];

  // Glow shadow - amber accent
  static List<BoxShadow> glowAmber = [
    BoxShadow(
      color: AppColors.amber.withOpacity(0.25),
      blurRadius: 16,
      spreadRadius: 0,
      offset: const Offset(0, 0),
    ),
  ];

  // Inner shadow effect for neumorphism (simulated with gradient)
  static const List<BoxShadow> neumorphicInner = [
    BoxShadow(
      color: Color(0x1F000000),
      blurRadius: 8,
      offset: Offset(2, 2),
      spreadRadius: 0,
    ),
    BoxShadow(
      color: Color(0x08FFFFFF),
      blurRadius: 8,
      offset: Offset(-2, -2),
      spreadRadius: 0,
    ),
  ];

  // Hover lift shadow
  static const List<BoxShadow> hoverLift = [
    BoxShadow(color: Color(0x1F000000), blurRadius: 20, offset: Offset(0, 8)),
  ];
}
