import '../l10n/generated/app_localizations.dart';

/// A single multiple-choice checkpoint question shown after a step's
/// video, with one correct option.
class CheckpointQuestion {
  final String prompt;
  final List<String> options;
  final int correctIndex;

  const CheckpointQuestion({
    required this.prompt,
    required this.options,
    required this.correctIndex,
  });
}

/// One step in the guided self-check: a video (or video placeholder)
/// description, and an optional checkpoint quiz testing whether the
/// user knows what to do at that step.
class SelfCheckStep {
  final int stepNumber;
  final String videoDescription;
  final CheckpointQuestion? checkpoint;

  const SelfCheckStep({
    required this.stepNumber,
    required this.videoDescription,
    this.checkpoint,
  });
}

/// TODO: add checkpoint questions for the remaining steps of an
/// effective self-examination, and replace each video description with
/// the real short doctor-led video once it's ready.
List<SelfCheckStep> selfCheckSteps(AppLocalizations l10n) => [
      SelfCheckStep(
        stepNumber: 1,
        videoDescription: l10n.selfCheckStep1Video,
        checkpoint: CheckpointQuestion(
          prompt: l10n.selfCheckPrompt1,
          options: [
            l10n.selfCheckOption1a,
            l10n.selfCheckOption1b,
            l10n.selfCheckOption1c,
            l10n.selfCheckOption1d,
          ],
          correctIndex: 0,
        ),
      ),
      SelfCheckStep(
        stepNumber: 2,
        videoDescription: l10n.selfCheckStep2Video,
        checkpoint: null,
      ),
    ];
