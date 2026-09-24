import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/responsive.dart';
import '../models/session_quiz.dart';
import '../../widgets/app_background.dart';
import '../../widgets/pinkpath_card.dart';
import '../../widgets/quiz_question_tile.dart';

/// "Post-Session Quiz" — Sessions' 3rd sub-tab. 2 real sample questions
/// (interactive, via the shared [QuizQuestionTile]) + 2 blank slots
/// pending real content.
class PostSessionQuizPage extends StatelessWidget {
  const PostSessionQuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final questions = sessionQuizQuestions(l10n);

    return AppBackground(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: r.horizontalPadding,
          vertical: r.font(20),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: r.maxContentWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Text(
                    l10n.postSessionQuizTitle,
                    style: TextStyle(
                      fontSize: r.font(22),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: r.font(20)),
                for (int i = 0; i < questions.length; i++) ...[
                  PinkPathCard(
                    color: AppColors.lightPinkBg,
                    child: QuizQuestionTile(
                      number: i + 1,
                      question: questions[i],
                      fontSize: r.font(14),
                    ),
                  ),
                  SizedBox(height: r.font(16)),
                ],
                // Blank slots pending real content, matching the
                // reference design's boxes 3 and 4.
                for (int i = questions.length; i < 4; i++) ...[
                  PinkPathCard(
                    color: AppColors.lightPinkBg,
                    child: SizedBox(
                      height: r.font(70),
                      child: Center(
                        child: Text(
                          l10n.sessionQuizMoreComingSoon,
                          style: TextStyle(
                            fontSize: r.font(13),
                            fontStyle: FontStyle.italic,
                            color: AppColors.hintGrey,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: r.font(16)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
