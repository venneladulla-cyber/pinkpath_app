import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/responsive.dart';
import '../../widgets/app_background.dart';

/// "Frequently Asked Questions" — Volunteer Resources' 2nd sub-tab.
/// 4 numbered question boxes; only #1 has example content so far
/// (marked "(ex)" in the reference design), the rest are blank.
///
/// TODO: once real FAQ content is written, turn this into a
/// data-driven list (a model + builder function, same pattern as
/// [knowledgeChecks]/[breastCancerSymptoms]) instead of hardcoded
/// boxes, and decide whether each box should show an answer (either
/// always visible or expandable, like [KnowledgeCheck]) once one
/// exists.
class QuestionsPage extends StatelessWidget {
  const QuestionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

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
                SizedBox(height: r.font(20)),
                _FaqBox(number: 1, question: l10n.faqQuestion1Example, r: r),
                SizedBox(height: r.font(20)),
                _FaqBox(number: 2, question: '', r: r),
                SizedBox(height: r.font(20)),
                _FaqBox(number: 3, question: '', r: r),
                SizedBox(height: r.font(20)),
                _FaqBox(number: 4, question: '', r: r),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One numbered FAQ box — a bold question at the top if present,
/// otherwise blank, matching the reference design exactly.
class _FaqBox extends StatelessWidget {
  final int number;
  final String question;
  final Responsive r;

  const _FaqBox({required this.number, required this.question, required this.r});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$number.',
          style: TextStyle(
            fontSize: r.font(15),
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        SizedBox(width: r.font(8)),
        Expanded(
          child: Container(
            width: double.infinity,
            height: r.font(110),
            padding: EdgeInsets.all(r.font(14)),
            decoration: BoxDecoration(
              color: AppColors.lightPinkBg,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.topLeft,
            child: question.isEmpty
                ? null
                : Text(
                    question,
                    style: TextStyle(
                      fontSize: r.font(14),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}
