import 'package:flutter/material.dart';

/// Simple responsive breakpoint helper used across the app.
/// Avoids repeating MediaQuery width checks on every screen.
class Responsive {
  final BuildContext context;
  final Size size;

  Responsive(this.context) : size = MediaQuery.of(context).size;

  double get width => size.width;
  double get height => size.height;

  bool get isMobile => width < 600;
  bool get isTablet => width >= 600 && width < 1024;
  bool get isDesktop => width >= 1024;

  /// Horizontal padding that grows on larger screens.
  double get horizontalPadding {
    if (isDesktop) return width * 0.25;
    if (isTablet) return width * 0.12;
    return 24.0;
  }

  /// Caps content width so text/buttons don't stretch edge-to-edge
  /// on tablets/desktop.
  double get maxContentWidth {
    if (isDesktop) return 480.0;
    if (isTablet) return 600.0;
    return double.infinity;
  }

  /// Scales a base font size slightly up on larger screens.
  double font(double base) {
    if (isDesktop) return base * 1.15;
    if (isTablet) return base * 1.08;
    return base;
  }
}
