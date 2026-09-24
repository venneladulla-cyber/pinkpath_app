import '../l10n/generated/app_localizations.dart';

/// One guided exercise entry on the Healthy Living page: a name, a
/// short instruction, followed by a video slot demonstrating it.
class Exercise {
  final String name;
  final String instruction;

  const Exercise({required this.name, required this.instruction});
}

/// TODO: replace name/instruction with real content once exercises are
/// finalized, and swap the video placeholder note (used for every
/// entry, in the page itself) for the real asset/embed per exercise.
List<Exercise> exercises(AppLocalizations l10n) => [
      Exercise(
        name: l10n.exercisePlaceholderName,
        instruction: l10n.exercisePlaceholderInstruction,
      ),
      Exercise(
        name: l10n.exercisePlaceholderName,
        instruction: l10n.exercisePlaceholderInstruction,
      ),
    ];
