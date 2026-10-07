import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/responsive.dart';
import '../../models/self_check_step.dart' show CheckpointQuestion;

/// One numbered question with tappable options and a correct/wrong
/// result once one is selected. Volunteer Mode's own copy — used by
/// [SessionQuizPage]. Deliberately separate
/// from lib/widgets/quiz_question_tile.dart (User Mode's Knowledge
/// Checks uses that one) so Volunteer Mode has no cross-mode
/// dependency, even though the two are currently identical.
class QuizQuestionTile extends StatefulWidget {
  final int number;
  final CheckpointQuestion question;
  final double fontSize;

  const QuizQuestionTile({
    super.key,
    required this.number,
    required this.question,
    required this.fontSize,
  });

  @override
  State<QuizQuestionTile> createState() => _QuizQuestionTileState();
}

class _QuizQuestionTileState extends State<QuizQuestionTile> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final question = widget.question;
    final isCorrect =
        _selectedIndex != null && _selectedIndex == question.correctIndex;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${widget.number}. ${question.prompt}',
          style: TextStyle(
            fontSize: widget.fontSize,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        SizedBox(height: r.font(6)),
        for (int i = 0; i < question.options.length; i++)
          InkWell(
            onTap: () => setState(() => _selectedIndex = i),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: r.font(3)),
              child: Row(
                children: [
                  Icon(
                    _selectedIndex == i
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    size: r.font(18),
                    color: AppColors.textDark,
                  ),
                  SizedBox(width: r.font(8)),
                  Expanded(
                    child: Text(
                      question.options[i],
                      style: TextStyle(
                        fontSize: widget.fontSize,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (_selectedIndex != null) ...[
          SizedBox(height: r.font(4)),
          Text(
            isCorrect ? l10n.selfCheckQuizCorrect : l10n.selfCheckQuizWrong,
            style: TextStyle(
              fontSize: widget.fontSize,
              fontWeight: FontWeight.bold,
              color: isCorrect ? AppColors.factGreen : AppColors.mythRed,
            ),
          ),
        ],
      ],
    );
  }
}
