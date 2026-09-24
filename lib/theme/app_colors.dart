import 'package:flutter/material.dart';

/// Central, single-source color palette for the whole app. Every screen
/// and widget imports colors from here — nowhere else defines an
/// AppColors class, so there's no risk of two screens silently using
/// different shades of the "same" color.
class AppColors {
  static const Color primaryPink = Color(0xFFB3186D);
  static const Color darkPink = Color(0xFF8A1054);
  static const Color lightPinkBg = Color(0xFFF7C9E0);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color inputFill = Color(0xFFFFFFFF);
  static const Color hintGrey = Color(0xFF9E9E9E);
  static const Color navBar = Color(0xFF7A1350);
  static const Color accentPink = Color(0xFFEC1E63);
  static const Color mythRed = Color(0xFFE53E4D);
  static const Color factGreen = Color(0xFF2FA84F);
  static const Color textDark = Color(0xFF2D2D2D);
  static const Color white = Colors.white;

  // Convenience aliases used across the app.
  static const Color primary = primaryPink;
  static const Color primaryDark = darkPink;
  static const Color accent = accentPink;
  static const Color textGrey = hintGrey;
}
