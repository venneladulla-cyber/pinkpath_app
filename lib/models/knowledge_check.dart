import '../l10n/generated/app_localizations.dart';
import 'self_check_step.dart' show CheckpointQuestion;

/// One "Knowledge check N" expandable section: its number, and a list
/// of questions (reusing [CheckpointQuestion] — same prompt/options/
/// correctIndex shape already used by Self-check's checkpoint quiz).
/// An empty `questions` list means the check hasn't been authored yet.
class KnowledgeCheck {
  final int number;
  final List<CheckpointQuestion> questions;

  const KnowledgeCheck({required this.number, this.questions = const []});
}

/// TODO: knowledge checks 2-5 need their real ~10 questions each once
/// written — only check 1's 3 sample questions from the reference
/// design are populated so far.
List<KnowledgeCheck> knowledgeChecks(AppLocalizations l10n) => [
      KnowledgeCheck(
        number: 1,
        questions: [
          CheckpointQuestion(
            prompt: l10n.knowledgeQ1Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 1,
          ),
          CheckpointQuestion(
            prompt: l10n.knowledgeQ2Prompt,
            options: [
              l10n.knowledgeQ2OptionA,
              l10n.knowledgeQ2OptionB,
              l10n.knowledgeQ2OptionC,
              l10n.knowledgeQ2OptionD,
            ],
            correctIndex: 0,
          ),
          CheckpointQuestion(
            prompt: l10n.knowledgeQ3Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 1,
          ),
        ],
      ),
      const KnowledgeCheck(number: 2),
      const KnowledgeCheck(number: 3),
      const KnowledgeCheck(number: 4),
      const KnowledgeCheck(number: 5),
    ];
