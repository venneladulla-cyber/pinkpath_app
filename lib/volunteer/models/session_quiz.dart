import '../../l10n/generated/app_localizations.dart';
import '../../models/self_check_step.dart' show CheckpointQuestion;

/// TODO: Pre- and Post-Session Quiz currently share this same sample
/// content (as shown in the reference design) — once real, distinct
/// pre/post questions are written, split this into two separate lists.
List<CheckpointQuestion> sessionQuizQuestions(AppLocalizations l10n) => [
      CheckpointQuestion(
        prompt: l10n.sessionQuizQ1Prompt,
        options: [l10n.trueLabel, l10n.falseLabel],
        correctIndex: 1,
      ),
      CheckpointQuestion(
        prompt: l10n.sessionQuizQ2Prompt,
        options: [
          l10n.sessionQuizQ2OptionA,
          l10n.sessionQuizQ2OptionB,
          l10n.sessionQuizQ2OptionC,
          l10n.sessionQuizQ2OptionD,
        ],
        correctIndex: 3,
      ),
    ];
