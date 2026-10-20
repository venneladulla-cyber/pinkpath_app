import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../models/knowledge_check.dart';
import '../widgets/app_background.dart';
import '../widgets/pinkpath_card.dart';
import '../widgets/quiz_question_tile.dart';

/// "Knowledge Checks" — Learn's 4th sub-tab. Four expandable sections,
/// each with a title; tapping one reveals its questions, which can be
/// answered right there.
class KnowledgePage extends StatelessWidget {
  const KnowledgePage({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final checks = knowledgeChecks(l10n);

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
                    l10n.knowledgeChecksTitle,
                    style: TextStyle(
                      fontSize: r.font(22),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: r.font(20)),
                for (int i = 0; i < checks.length; i++) ...[
                  _KnowledgeCheckCard(check: checks[i], fontSize: r.font(14)),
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

/// One "Knowledge check N" expandable section.
class _KnowledgeCheckCard extends StatefulWidget {
  final KnowledgeCheck check;
  final double fontSize;

  const _KnowledgeCheckCard({required this.check, required this.fontSize});

  @override
  State<_KnowledgeCheckCard> createState() => _KnowledgeCheckCardState();
}

class _KnowledgeCheckCardState extends State<_KnowledgeCheckCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return PinkPathCard(
      color: AppColors.lightPinkBg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.check.heading,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: widget.fontSize,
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
            SizedBox(height: r.font(12)),
            for (int i = 0; i < widget.check.questions.length; i++) ...[
              QuizQuestionTile(
                number: i + 1,
                question: widget.check.questions[i],
                fontSize: widget.fontSize,
              ),
              SizedBox(height: r.font(12)),
            ],
          ],
        ],
      ),
    );
  }
}
