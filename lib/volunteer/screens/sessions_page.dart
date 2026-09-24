import 'package:flutter/material.dart';

import 'pre_session_quiz_page.dart';
import 'post_session_quiz_page.dart';

/// Sessions tab body — "Pre-Quiz" or "Post-Quiz". Which sub-section
/// is shown is controlled externally by [VolunteerHomePage] (via its
/// bottom nav, [SessionsBottomNav]).
class SessionsPage extends StatelessWidget {
  final int selectedIndex;

  const SessionsPage({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    switch (selectedIndex) {
      case 0:
        return const PreSessionQuizPage();
      case 1:
      default:
        return const PostSessionQuizPage();
    }
  }
}
