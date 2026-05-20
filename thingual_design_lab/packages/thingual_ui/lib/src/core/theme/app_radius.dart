import 'package:flutter/material.dart';

/// Consistent border radius throughout Thingual
class AppRadius {
  // Radius values
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 28;

  // Border radius objects
  static const BorderRadius borderSm = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius borderMd = BorderRadius.all(Radius.circular(md));
  static const BorderRadius borderLg = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius borderXl = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius borderXxl = BorderRadius.all(Radius.circular(xxl));

  // For cards and elevated surfaces
  static const BorderRadius cardRadius = borderXl;

  // For buttons
  static const BorderRadius buttonRadius = borderLg;

  // For small interactive elements
  static const BorderRadius smallRadius = borderMd;
}
