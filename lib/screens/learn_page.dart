import 'package:flutter/material.dart';
import 'myth_vs_fact_page.dart';
import 'breast_cancer_page.dart';
import 'common_questions_page.dart';
import 'knowledge_page.dart';

/// Learn section body — "Myth vs Fact", "Breast Cancer", "Common
/// Questions", or "Knowledge". Which sub-section is shown is controlled externally by
/// [HomePage] (via its bottom nav, [LearnBottomNav]), not by this
/// widget itself — Learn no longer has its own top sub-tab bar.
class LearnPage extends StatelessWidget {
  final int selectedIndex;

  const LearnPage({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    switch (selectedIndex) {
      case 0:
        return const MythVsFactPage();
      case 1:
        return const BreastCancerPage();
      case 2:
        return const CommonQuestionsPage();
      case 3:
      default:
        return const KnowledgePage();
    }
  }
}
