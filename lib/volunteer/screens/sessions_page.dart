import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../services/quiz_service.dart';
import 'session_quiz_page.dart';

/// Sessions tab body — "Pre-Quiz" or "Post-Quiz". Which sub-section
/// is shown is controlled externally by [VolunteerHomePage] (via its
/// bottom nav, [SessionsBottomNav]). Both are the same
/// [SessionQuizPage], pointed at a different Firestore quiz.
class SessionsPage extends StatelessWidget {
  final int selectedIndex;

  const SessionsPage({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    switch (selectedIndex) {
      case 0:
        return SessionQuizPage(
          quizId: QuizService.preSession,
          title: l10n.preSessionQuizTitle,
        );
      case 1:
      default:
        return SessionQuizPage(
          quizId: QuizService.postSession,
          title: l10n.postSessionQuizTitle,
        );
    }
  }
}
