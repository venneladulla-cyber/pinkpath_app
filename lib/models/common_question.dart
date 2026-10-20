import '../l10n/generated/app_localizations.dart';

/// One question with its answer. [answer] may span several lines
/// (separated by newlines); a line that starts with "• " is shown as a
/// bullet point, any other line as a paragraph.
class CommonQuestion {
  final String question;
  final String answer;

  const CommonQuestion({required this.question, required this.answer});
}

/// The common questions, in the app's current language. Shared by User
/// Mode (Learn tab) and Volunteer Mode (Resources tab), since both show
/// the same [CommonQuestionsPage]. The copy lives in lib/l10n/*.arb as
/// faqNQuestion / faqNAnswer pairs.
List<CommonQuestion> commonQuestions(AppLocalizations l10n) => [
      CommonQuestion(question: l10n.faq1Question, answer: l10n.faq1Answer),
      CommonQuestion(question: l10n.faq2Question, answer: l10n.faq2Answer),
      CommonQuestion(question: l10n.faq3Question, answer: l10n.faq3Answer),
      CommonQuestion(question: l10n.faq4Question, answer: l10n.faq4Answer),
      CommonQuestion(question: l10n.faq5Question, answer: l10n.faq5Answer),
      CommonQuestion(question: l10n.faq6Question, answer: l10n.faq6Answer),
      CommonQuestion(question: l10n.faq7Question, answer: l10n.faq7Answer),
      CommonQuestion(question: l10n.faq8Question, answer: l10n.faq8Answer),
      CommonQuestion(question: l10n.faq9Question, answer: l10n.faq9Answer),
      CommonQuestion(question: l10n.faq10Question, answer: l10n.faq10Answer),
      CommonQuestion(question: l10n.faq11Question, answer: l10n.faq11Answer),
      CommonQuestion(question: l10n.faq12Question, answer: l10n.faq12Answer),
      CommonQuestion(question: l10n.faq13Question, answer: l10n.faq13Answer),
      CommonQuestion(question: l10n.faq14Question, answer: l10n.faq14Answer),
    ];
