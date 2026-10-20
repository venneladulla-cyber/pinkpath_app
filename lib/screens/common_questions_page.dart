import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/common_question.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/app_background.dart';
import '../widgets/pinkpath_card.dart';

/// "Common Questions" — a numbered list of questions; tap one to open or
/// close its answer. Shared by User Mode (Learn tab) and Volunteer Mode
/// (Resources tab), so both always show exactly the same content.
class CommonQuestionsPage extends StatelessWidget {
  const CommonQuestionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final questions = commonQuestions(l10n);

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
                    l10n.faqTitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: r.font(18),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: r.font(16)),
                for (int i = 0; i < questions.length; i++) ...[
                  _QuestionCard(number: i + 1, item: questions[i]),
                  SizedBox(height: r.font(12)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One question card. Starts closed; tapping the question opens the answer.
class _QuestionCard extends StatefulWidget {
  final int number;
  final CommonQuestion item;

  const _QuestionCard({required this.number, required this.item});

  @override
  State<_QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends State<_QuestionCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return PinkPathCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${widget.number}.',
                  style: TextStyle(
                    fontSize: r.font(14),
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkPink,
                  ),
                ),
                SizedBox(width: r.font(8)),
                Expanded(
                  child: Text(
                    widget.item.question,
                    style: TextStyle(
                      fontSize: r.font(14),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                Icon(
                  _expanded ? Icons.expand_less : Icons.expand_more,
                  color: AppColors.textDark,
                ),
              ],
            ),
          ),
          if (_expanded) ...[
            SizedBox(height: r.font(10)),
            _AnswerText(answer: widget.item.answer),
          ],
        ],
      ),
    );
  }
}

/// Draws an answer: each line is a paragraph, except lines starting with
/// "• ", which become bullet points.
class _AnswerText extends StatelessWidget {
  final String answer;

  const _AnswerText({required this.answer});

  static const String _bullet = '• ';

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final style = TextStyle(
      fontSize: r.font(13),
      color: AppColors.textDark,
      height: 1.45,
    );
    final lines =
        answer.split('\n').where((line) => line.trim().isNotEmpty).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final line in lines)
          Padding(
            padding: EdgeInsets.only(bottom: r.font(6)),
            child: line.startsWith(_bullet)
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: r.font(8),
                          right: r.font(6),
                        ),
                        child: Text('•', style: style),
                      ),
                      Expanded(
                        child: Text(
                          line.substring(_bullet.length),
                          style: style,
                        ),
                      ),
                    ],
                  )
                : Text(line, style: style),
          ),
      ],
    );
  }
}
