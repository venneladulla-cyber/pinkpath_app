/// A single multiple-choice question with one correct option. Used by the
/// Knowledge Checks and the Pre-/Post-Session quizzes (their quiz tiles
/// all render this shape).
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
