import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../volunteer/screens/session_quiz_page.dart';
import '../volunteer/services/quiz_service.dart';
import 'self_check_page.dart';

/// Self-check tab body — "Self-check", "Pre-Quiz" or "Post-Quiz". Which
/// sub-section is shown is controlled externally by [HomePage] (via its
/// bottom nav, [SelfCheckBottomNav]).
///
/// The two quizzes are the very same Firestore-backed quizzes Volunteer
/// Mode edits, so whatever an admin changes there shows up here. Here they
/// are read-only: `allowEditing` is left false, so a user can answer the
/// questions but can never add, edit or delete them.
class SelfCheckTabPage extends StatelessWidget {
  final int selectedIndex;

  const SelfCheckTabPage({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    switch (selectedIndex) {
      case 0:
        return const SelfCheckPage();
      case 1:
        return SessionQuizPage(
          quizId: QuizService.preSession,
          title: l10n.preSessionQuizTitle,
        );
      case 2:
      default:
        return SessionQuizPage(
          quizId: QuizService.postSession,
          title: l10n.postSessionQuizTitle,
        );
    }
  }
}
