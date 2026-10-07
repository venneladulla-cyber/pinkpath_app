import '../models/session_quiz_question.dart';

/// Starter questions an admin can load into an empty quiz with one tap
/// (see [QuizService.seedSampleQuestions]). These are database seed
/// content rather than UI text, which is why they carry both languages
/// here instead of living in the .arb files. Once loaded they're
/// ordinary Firestore documents — editable like any other question.
const List<SessionQuizQuestion> sampleSessionQuizQuestions = [
  SessionQuizQuestion(
    prompt: LocalizedText(
      en: 'Does breast cancer affect only older women?',
      te: 'బ్రెస్ట్ క్యాన్సర్ వృద్ధ మహిళలను మాత్రమే ప్రభావితం చేస్తుందా?',
    ),
    options: [
      LocalizedText(en: 'True', te: 'నిజం'),
      LocalizedText(en: 'False', te: 'అబద్ధం'),
    ],
    correctIndex: 1,
  ),
  SessionQuizQuestion(
    prompt: LocalizedText(
      en: 'Which of the following should be checked by a healthcare professional?',
      te: 'వీటిలో దేనిని వైద్య నిపుణుడు పరీక్షించాలి?',
    ),
    options: [
      LocalizedText(en: 'New lump', te: 'కొత్త గడ్డ'),
      LocalizedText(en: 'Unusual swelling', te: 'అసాధారణ వాపు'),
      LocalizedText(en: 'Nipple changes', te: 'నిపుల్ మార్పులు'),
      LocalizedText(en: 'All of the above', te: 'పైవన్నీ'),
    ],
    correctIndex: 3,
  ),
];
