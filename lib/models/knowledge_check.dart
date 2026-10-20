import '../l10n/generated/app_localizations.dart';
import 'self_check_step.dart' show CheckpointQuestion;

/// One "Knowledge Check N" expandable section: its number, its heading
/// (e.g. "Knowledge Check 1 — Breast Cancer Basics"), and a list of
/// questions (reusing [CheckpointQuestion] — same prompt/options/
/// correctIndex shape already used by Self-check's checkpoint quiz).
class KnowledgeCheck {
  final int number;
  final String heading;
  final List<CheckpointQuestion> questions;

  const KnowledgeCheck({
    required this.number,
    required this.heading,
    this.questions = const [],
  });
}

/// The four knowledge checks, in the app's current language. The copy
/// lives in lib/l10n/*.arb: knowledgeCheckNHeading, and kcNQMPrompt /
/// kcNQMOptionK for question M of check N. True/False and Yes/No
/// questions reuse the shared trueLabel/falseLabel and yesLabel/noLabel.
List<KnowledgeCheck> knowledgeChecks(AppLocalizations l10n) => [
      KnowledgeCheck(
        number: 1,
        heading: l10n.knowledgeCheck1Heading,
        questions: [
          CheckpointQuestion(
            prompt: l10n.kc1Q1Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 0,
          ),
          CheckpointQuestion(
            prompt: l10n.kc1Q2Prompt,
            options: [
              l10n.kc1Q2Option1,
              l10n.kc1Q2Option2,
              l10n.kc1Q2Option3,
              l10n.kc1Q2Option4,
            ],
            correctIndex: 1,
          ),
          CheckpointQuestion(
            prompt: l10n.kc1Q3Prompt,
            options: [
              l10n.kc1Q3Option1,
              l10n.kc1Q3Option2,
              l10n.kc1Q3Option3,
              l10n.kc1Q3Option4,
            ],
            correctIndex: 3,
          ),
          CheckpointQuestion(
            prompt: l10n.kc1Q4Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 1,
          ),
          CheckpointQuestion(
            prompt: l10n.kc1Q5Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 0,
          ),
          CheckpointQuestion(
            prompt: l10n.kc1Q6Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 1,
          ),
          CheckpointQuestion(
            prompt: l10n.kc1Q7Prompt,
            options: [
              l10n.kc1Q7Option1,
              l10n.kc1Q7Option2,
              l10n.kc1Q7Option3,
              l10n.kc1Q7Option4,
            ],
            correctIndex: 2,
          ),
        ],
      ),
      KnowledgeCheck(
        number: 2,
        heading: l10n.knowledgeCheck2Heading,
        questions: [
          CheckpointQuestion(
            prompt: l10n.kc2Q1Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 0,
          ),
          CheckpointQuestion(
            prompt: l10n.kc2Q2Prompt,
            options: [
              l10n.kc2Q2Option1,
              l10n.kc2Q2Option2,
              l10n.kc2Q2Option3,
              l10n.kc2Q2Option4,
            ],
            correctIndex: 3,
          ),
          CheckpointQuestion(
            prompt: l10n.kc2Q3Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 1,
          ),
          CheckpointQuestion(
            prompt: l10n.kc2Q4Prompt,
            options: [
              l10n.kc2Q4Option1,
              l10n.kc2Q4Option2,
              l10n.kc2Q4Option3,
              l10n.kc2Q4Option4,
            ],
            correctIndex: 0,
          ),
          CheckpointQuestion(
            prompt: l10n.kc2Q5Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 1,
          ),
          CheckpointQuestion(
            prompt: l10n.kc2Q6Prompt,
            options: [
              l10n.kc2Q6Option1,
              l10n.kc2Q6Option2,
              l10n.kc2Q6Option3,
              l10n.kc2Q6Option4,
            ],
            correctIndex: 3,
          ),
          CheckpointQuestion(
            prompt: l10n.kc2Q7Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 1,
          ),
        ],
      ),
      KnowledgeCheck(
        number: 3,
        heading: l10n.knowledgeCheck3Heading,
        questions: [
          CheckpointQuestion(
            prompt: l10n.kc3Q1Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 0,
          ),
          CheckpointQuestion(
            prompt: l10n.kc3Q2Prompt,
            options: [
              l10n.kc3Q2Option1,
              l10n.kc3Q2Option2,
              l10n.kc3Q2Option3,
              l10n.kc3Q2Option4,
            ],
            correctIndex: 3,
          ),
          CheckpointQuestion(
            prompt: l10n.kc3Q3Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 1,
          ),
          CheckpointQuestion(
            prompt: l10n.kc3Q4Prompt,
            options: [l10n.yesLabel, l10n.noLabel],
            correctIndex: 0,
          ),
          CheckpointQuestion(
            prompt: l10n.kc3Q5Prompt,
            options: [
              l10n.kc3Q5Option1,
              l10n.kc3Q5Option2,
              l10n.kc3Q5Option3,
              l10n.kc3Q5Option4,
            ],
            correctIndex: 0,
          ),
          CheckpointQuestion(
            prompt: l10n.kc3Q6Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 1,
          ),
        ],
      ),
      KnowledgeCheck(
        number: 4,
        heading: l10n.knowledgeCheck4Heading,
        questions: [
          CheckpointQuestion(
            prompt: l10n.kc4Q1Prompt,
            options: [
              l10n.kc4Q1Option1,
              l10n.kc4Q1Option2,
              l10n.kc4Q1Option3,
              l10n.kc4Q1Option4,
            ],
            correctIndex: 1,
          ),
          CheckpointQuestion(
            prompt: l10n.kc4Q2Prompt,
            options: [
              l10n.kc4Q2Option1,
              l10n.kc4Q2Option2,
              l10n.kc4Q2Option3,
              l10n.kc4Q2Option4,
            ],
            correctIndex: 0,
          ),
          CheckpointQuestion(
            prompt: l10n.kc4Q3Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 0,
          ),
          CheckpointQuestion(
            prompt: l10n.kc4Q4Prompt,
            options: [l10n.yesLabel, l10n.noLabel],
            correctIndex: 1,
          ),
          CheckpointQuestion(
            prompt: l10n.kc4Q5Prompt,
            options: [
              l10n.kc4Q5Option1,
              l10n.kc4Q5Option2,
              l10n.kc4Q5Option3,
              l10n.kc4Q5Option4,
            ],
            correctIndex: 0,
          ),
          CheckpointQuestion(
            prompt: l10n.kc4Q6Prompt,
            options: [l10n.yesLabel, l10n.noLabel],
            correctIndex: 1,
          ),
          CheckpointQuestion(
            prompt: l10n.kc4Q7Prompt,
            options: [l10n.trueLabel, l10n.falseLabel],
            correctIndex: 0,
          ),
        ],
      ),
    ];
