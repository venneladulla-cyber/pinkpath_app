import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/self_check_step.dart' show CheckpointQuestion;

/// Text that exists in both app languages. Either side may be blank —
/// [resolve] falls back to the other language, so a question written
/// only in Telugu (or only in English) still shows something sensible
/// when the app is set to the other language.
class LocalizedText {
  final String en;
  final String te;

  const LocalizedText({this.en = '', this.te = ''});

  /// True when neither language has any text.
  bool get isEmpty => en.trim().isEmpty && te.trim().isEmpty;

  /// The text for [languageCode] ('en' or 'te'), or the other
  /// language's text if this one is blank.
  String resolve(String languageCode) {
    final preferred = languageCode == 'te' ? te : en;
    final fallback = languageCode == 'te' ? en : te;
    return preferred.trim().isNotEmpty ? preferred : fallback;
  }

  Map<String, String> toMap() => {'en': en.trim(), 'te': te.trim()};

  factory LocalizedText.fromMap(Object? raw) {
    if (raw is Map) {
      return LocalizedText(
        en: (raw['en'] as String?) ?? '',
        te: (raw['te'] as String?) ?? '',
      );
    }
    return const LocalizedText();
  }
}

/// One Pre-/Post-Session quiz question as stored in Firestore, at
/// `quizzes/{quizId}/questions/{questionId}`:
/// ```
/// {
///   "prompt":       { "en": "...", "te": "..." },
///   "options":      [ { "en": "...", "te": "..." }, ... ],
///   "correctIndex": 0,
///   "order":        <int, ascending>,
///   "createdAt":    <server timestamp>,
///   "updatedAt":    <server timestamp>,
/// }
/// ```
class SessionQuizQuestion {
  /// Firestore document ID — null for a question that hasn't been
  /// saved yet.
  final String? id;
  final LocalizedText prompt;
  final List<LocalizedText> options;
  final int correctIndex;
  final int order;

  const SessionQuizQuestion({
    this.id,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    this.order = 0,
  });

  factory SessionQuizQuestion.fromSnapshot(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? const <String, dynamic>{};
    final rawOptions = data['options'];
    return SessionQuizQuestion(
      id: doc.id,
      prompt: LocalizedText.fromMap(data['prompt']),
      options: rawOptions is List
          ? rawOptions.map(LocalizedText.fromMap).toList()
          : const [],
      correctIndex: (data['correctIndex'] as num?)?.toInt() ?? 0,
      order: (data['order'] as num?)?.toInt() ?? 0,
    );
  }

  /// The editable fields only — `order` and the timestamps are set by
  /// [QuizService], not here.
  Map<String, dynamic> toMap() => {
        'prompt': prompt.toMap(),
        'options': options.map((o) => o.toMap()).toList(),
        'correctIndex': correctIndex,
      };

  /// Adapts this question to the plain-string shape [QuizQuestionTile]
  /// already knows how to render, in the given language.
  CheckpointQuestion toCheckpointQuestion(String languageCode) {
    return CheckpointQuestion(
      prompt: prompt.resolve(languageCode),
      options: options.map((o) => o.resolve(languageCode)).toList(),
      correctIndex: correctIndex,
    );
  }
}
