import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/sample_session_quiz.dart';
import '../models/session_quiz_question.dart';

/// Thrown by [QuizService.addQuestion] when the requested question
/// name is already used by another question in the same quiz.
class QuestionNameTakenException implements Exception {
  final String name;

  const QuestionNameTakenException(this.name);

  @override
  String toString() => 'A question named "$name" already exists.';
}

/// Reads and writes the Pre-/Post-Session quiz questions in Firestore,
/// at `quizzes/{quizId}/questions/{questionId}`. Screens call these
/// static methods instead of touching Firestore themselves.
///
/// Who may WRITE is enforced by Firestore security rules (admins only),
/// not by this class — hiding the edit buttons in the UI is a
/// convenience, not security.
class QuizService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Quiz IDs — one per quiz page.
  static const String preSession = 'pre_session';
  static const String postSession = 'post_session';

  static CollectionReference<Map<String, dynamic>> _questions(String quizId) =>
      _firestore.collection('quizzes').doc(quizId).collection('questions');

  /// Live list of a quiz's questions, oldest-added first. Emits again
  /// whenever anyone adds or edits a question.
  static Stream<List<SessionQuizQuestion>> watchQuestions(String quizId) {
    return _questions(quizId).orderBy('order').snapshots().map(
          (snapshot) =>
              snapshot.docs.map(SessionQuizQuestion.fromSnapshot).toList(),
        );
  }

  /// Turns a typed question name into a safe Firestore document ID:
  /// lowercase, spaces become underscores, anything other than a-z,
  /// 0-9, `_` and `-` is dropped. "Age Myth #1" -> "age_myth_1".
  /// Returns an empty string if nothing usable is left (e.g. the name
  /// was blank, or only symbols / non-English letters).
  static String nameToId(String raw) {
    final cleaned = raw
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'\s+'), '_')
        .replaceAll(RegExp(r'[^a-z0-9_-]'), '')
        .replaceAll(RegExp(r'_+'), '_')
        .replaceAll(RegExp(r'^[_-]+|[_-]+$'), '');
    return cleaned.length > 60 ? cleaned.substring(0, 60) : cleaned;
  }

  /// Adds [question] at the end of the quiz.
  ///
  /// If [name] is given (and usable — see [nameToId]), the question is
  /// stored under that name as its document ID, and a
  /// [QuestionNameTakenException] is thrown instead of overwriting if
  /// that name already exists. With no name, Firestore picks a random ID.
  static Future<void> addQuestion(
    String quizId,
    SessionQuizQuestion question, {
    String? name,
  }) async {
    final data = <String, dynamic>{
      ...question.toMap(),
      // Milliseconds since epoch keeps new questions sorted after
      // existing ones without needing to read the collection first.
      'order': DateTime.now().millisecondsSinceEpoch,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };

    final id = name == null ? '' : nameToId(name);
    if (id.isEmpty) {
      await _questions(quizId).add(data);
      return;
    }

    // A transaction makes "check the name is free, then create it"
    // one step, so two admins can't both claim the same name.
    final ref = _questions(quizId).doc(id);
    await _firestore.runTransaction((transaction) async {
      final existing = await transaction.get(ref);
      if (existing.exists) throw QuestionNameTakenException(id);
      transaction.set(ref, data);
    });
  }

  /// Saves edits to an existing question (keeps its position).
  static Future<void> updateQuestion(
    String quizId,
    SessionQuizQuestion question,
  ) async {
    final id = question.id;
    if (id == null) {
      throw ArgumentError('Cannot update a question that has no id.');
    }
    await _questions(quizId).doc(id).update({
      ...question.toMap(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Writes the sample questions into [quizId]. Uses fixed document IDs
  /// (`sample_1`, `sample_2`, ...) so running it twice just rewrites the
  /// same documents instead of creating duplicates. Admin-only in
  /// practice, since Firestore rules only let admins write.
  static Future<void> seedSampleQuestions(String quizId) async {
    final batch = _firestore.batch();
    final baseOrder = DateTime.now().millisecondsSinceEpoch;
    for (var i = 0; i < sampleSessionQuizQuestions.length; i++) {
      batch.set(_questions(quizId).doc('sample_${i + 1}'), {
        ...sampleSessionQuizQuestions[i].toMap(),
        'order': baseOrder + i,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
  }
}
