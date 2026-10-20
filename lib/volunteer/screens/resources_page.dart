import 'package:flutter/material.dart';
import '../../screens/common_questions_page.dart';
import '../../screens/myth_vs_fact_page.dart';

/// Volunteer Resources tab body — "Myth vs Facts" or "Common Questions".
/// Which sub-section is shown is controlled externally by
/// [VolunteerHomePage] (via its bottom nav, [ResourcesBottomNav]).
///
/// Index 0 reuses [MythVsFactPage] directly — the exact same
/// component User Mode's Learn tab uses (same flip-card mechanism,
/// same content) — rather than a separate Volunteer-specific copy,
/// since the reference design explicitly asked for this to work
/// identically to User Mode's version. Index 1 likewise reuses User
/// Mode's [CommonQuestionsPage], so both modes share one set of
/// questions and answers.
class ResourcesPage extends StatelessWidget {
  final int selectedIndex;

  const ResourcesPage({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    switch (selectedIndex) {
      case 0:
        return const MythVsFactPage();
      case 1:
      default:
        return const CommonQuestionsPage();
    }
  }
}
