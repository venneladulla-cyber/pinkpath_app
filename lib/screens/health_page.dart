import 'package:flutter/material.dart';
import 'diet_guide_page.dart';
import 'healthy_living_page.dart';
import 'life_style_page.dart';

/// Health tab body — "Diet Guide", "Exercises" (the existing
/// [HealthyLivingPage]), or "Life Style". Which sub-section is shown
/// is controlled externally by [HomePage] (via its bottom nav,
/// [HealthBottomNav]), not by this widget itself.
class HealthPage extends StatelessWidget {
  final int selectedIndex;

  const HealthPage({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    switch (selectedIndex) {
      case 0:
        return const DietGuidePage();
      case 1:
        return const HealthyLivingPage();
      case 2:
      default:
        return const LifeStylePage();
    }
  }
}
