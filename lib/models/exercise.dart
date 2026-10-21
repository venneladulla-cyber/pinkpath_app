import '../l10n/generated/app_localizations.dart';

/// One guided exercise on the Exercises page: its number, its title
/// (e.g. "Exercise 1 - Jumping Jacks") and the bundled HTML animation
/// that demonstrates it — one file for English, one for Telugu.
class Exercise {
  final int number;
  final String title;
  final String englishAsset;
  final String teluguAsset;

  const Exercise({
    required this.number,
    required this.title,
    required this.englishAsset,
    required this.teluguAsset,
  });
}

/// The six exercises, in order. The animation files live in
/// assets/images/ (already listed in pubspec.yaml). The Telugu file for an
/// exercise is the English file's name plus "-telugu", e.g.
/// exercise-1-jumping-jacks.html and exercise-1-jumping-jacks-telugu.html.
List<Exercise> exercises(AppLocalizations l10n) => [
      Exercise(
        number: 1,
        title: l10n.exercise1Title,
        englishAsset: 'assets/images/exercise-1-jumping-jacks.html',
        teluguAsset: 'assets/images/exercise-1-jumping-jacks-telugu.html',
      ),
      Exercise(
        number: 2,
        title: l10n.exercise2Title,
        englishAsset: 'assets/images/exercise-2-squats.html',
        teluguAsset: 'assets/images/exercise-2-squats-telugu.html',
      ),
      Exercise(
        number: 3,
        title: l10n.exercise3Title,
        englishAsset: 'assets/images/exercise-3-high-knees.html',
        teluguAsset: 'assets/images/exercise-3-high-knees-telugu.html',
      ),
      Exercise(
        number: 4,
        title: l10n.exercise4Title,
        englishAsset: 'assets/images/exercise-4-lunges.html',
        teluguAsset: 'assets/images/exercise-4-lunges-telugu.html',
      ),
      Exercise(
        number: 5,
        title: l10n.exercise5Title,
        englishAsset: 'assets/images/exercise-5-side-stretch.html',
        teluguAsset: 'assets/images/exercise-5-side-stretch-telugu.html',
      ),
      Exercise(
        number: 6,
        title: l10n.exercise6Title,
        englishAsset: 'assets/images/exercise-6-tree-pose.html',
        teluguAsset: 'assets/images/exercise-6-tree-pose-telugu.html',
      ),
    ];
