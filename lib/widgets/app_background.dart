import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// The single background used by every screen in the app — the same
/// light-pink-to-white gradient as Home, applied consistently instead
/// of each screen (splash, onboarding, auth, tabs, volunteer) defining
/// its own decoration.
class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.lightPinkBg, Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: child,
    );
  }
}
