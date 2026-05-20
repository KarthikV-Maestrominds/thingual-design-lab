import 'package:flutter/material.dart';

/// Premium motion and animation curves for Thingual
/// Inspired by modern AI SaaS applications
class AppMotion {
  // Duration values - smooth, cinematic timing
  static const Duration ultraFast = Duration(milliseconds: 100);
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 350);
  static const Duration slower = Duration(milliseconds: 500);
  static const Duration slowest = Duration(milliseconds: 700);

  // Button press animation durations
  static const Duration buttonPressClickIn = Duration(milliseconds: 100);
  static const Duration buttonPressPopOut = Duration(milliseconds: 180);

  // Curves - premium easing
  // Smooth entrance - starts slow, accelerates
  static const Curve easeInOutSmooth = Curves.easeInOutCubic;

  // Bouncy entrance - elegant spring-like
  static const Curve easeOutSmooth = Curves.easeOutCubic;

  // Sharp exit - quick but smooth
  static const Curve easeInSharp = Curves.easeInCubic;

  // Elastic curves for premium feel
  static const Curve elasticSmooth = Curves.elasticOut;

  // Linear for steady animations
  static const Curve linear = Curves.linear;

  // Fast out, slow in - sophisticated
  static const Curve fastOutSlowIn = Curves.fastOutSlowIn;

  // Decelerate - smooth exit
  static const Curve decelerate = Curves.decelerate;

  // Bezier custom curves
  // Button press - quick press, smooth release
  static const Cubic buttonPress = Cubic(0.4, 0.0, 0.2, 1.0);

  // Glow pulse - smooth breathing
  static const Cubic glowPulse = Cubic(0.25, 0.46, 0.45, 0.94);

  // Scale entrance - elevated
  static const Cubic scaleEntrance = Cubic(0.34, 1.56, 0.64, 1.0);
}

