import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../models/knowledge_check.dart';
import '../models/self_check_step.dart' show CheckpointQuestion;
import '../widgets/app_background.dart';
import '../widgets/pinkpath_card.dart';

/// "Knowledge Checks" — Learn's 5th sub-tab. 5 expandable sections;
/// tapping one reveals its questions (or a "coming soon" placeholder
/// if it hasn't been authored yet — only check 1 has real sample
/// questions so far).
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
    final l10n = AppLocalizations.of(context);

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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        l10n.knowledgeCheckLabel(widget.check.number),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: widget.fontSize,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(height: r.font(2)),
                      Text(
                        l10n.knowledgeCheckHint,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: r.font(11),
                          color: AppColors.hintGrey,
                        ),
                      ),
                    ],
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
            if (widget.check.questions.isEmpty)
              Text(
                l10n.knowledgeQuestionsComingSoon,
                style: TextStyle(
                  fontSize: widget.fontSize,
                  fontStyle: FontStyle.italic,
                  color: AppColors.hintGrey,
                ),
              )
            else ...[
              for (int i = 0; i < widget.check.questions.length; i++) ...[
                _KnowledgeQuestionTile(
                  number: i + 1,
                  question: widget.check.questions[i],
                  fontSize: widget.fontSize,
                ),
                SizedBox(height: r.font(12)),
              ],
              Text(
                l10n.knowledgeMoreQuestionsNote,
                style: TextStyle(
                  fontSize: r.font(12),
                  fontStyle: FontStyle.italic,
                  color: AppColors.hintGrey,
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

/// One numbered question with tappable options and a correct/wrong
/// result once one is selected — same interaction as Self-check's
/// checkpoint quiz, reusing the same [CheckpointQuestion] model.
class _KnowledgeQuestionTile extends StatefulWidget {
  final int number;
  final CheckpointQuestion question;
  final double fontSize;

  const _KnowledgeQuestionTile({
    required this.number,
    required this.question,
    required this.fontSize,
  });

  @override
  State<_KnowledgeQuestionTile> createState() =>
      _KnowledgeQuestionTileState();
}

class _KnowledgeQuestionTileState extends State<_KnowledgeQuestionTile> {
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
