// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'PinkPath';

  @override
  String get switchLanguage => 'Translate to Telugu';

  @override
  String get signOutTooltip => 'Sign out';

  @override
  String get backTooltip => 'Back';

  @override
  String get navHome => 'Home';

  @override
  String get navLearn => 'Learn';

  @override
  String get navSelfCheck => 'Self-check';

  @override
  String get navHealthyLiving => 'Health';

  @override
  String get navHelp => 'Help';

  @override
  String get volNavSessions => 'Sessions';

  @override
  String get volNavResources => 'Resources';

  @override
  String get volNavVolunteer => 'Volunteer';

  @override
  String get homeCard1Title => 'What is Breast Cancer?';

  @override
  String get homeCard1Body =>
      'Breast cancer is a disease in which cells in the breast grow out of control. Knowing the basics — how it develops and who it affects — is the first step toward prevention and early detection.';

  @override
  String get homeCard2Title => 'Why Early Detection Matters';

  @override
  String get homeCard2StatTitle => 'DID YOU KNOW?';

  @override
  String get homeCard2StatBody =>
      'Detecting breast cancer early can increase survival rates up to 90%. Screening saves lives.';

  @override
  String get homeCard2SideBody =>
      'Early detection greatly improves treatment success and recovery.';

  @override
  String get homeCard3Title => 'How The App Helps You';

  @override
  String get homeCard3Body =>
      'PinkPath guides you through self-check reminders, healthy-living tips, and trusted information so you can take charge of your breast health with confidence.';

  @override
  String get mythVsFactTitle => 'MYTH VS FACT CARDS';

  @override
  String get mythVsFactSubtitle => 'Tap a card to flip it and reveal the fact.';

  @override
  String get mythLabel => 'MYTH';

  @override
  String get factLabel => 'FACT';

  @override
  String get myth1 => 'Only women with a family history get breast cancer.';

  @override
  String get fact1 =>
      'Most people diagnosed with breast cancer have no family history of it at all.';

  @override
  String get myth2 => 'A mammogram causes breast cancer to spread.';

  @override
  String get fact2 =>
      'Mammograms use a very low dose of radiation and do not cause cancer to spread.';

  @override
  String get myth3 => 'Breast cancer always causes a noticeable lump.';

  @override
  String get fact3 =>
      'Early breast cancer often has no symptoms at all, which is why screening matters.';

  @override
  String get myth4 => 'Men cannot get breast cancer.';

  @override
  String get fact4 =>
      'Men have breast tissue too and can develop breast cancer.';

  @override
  String get myth5 =>
      'Wearing an underwire bra increases your risk of breast cancer.';

  @override
  String get fact5 =>
      'There is no scientific evidence linking bra style or underwire to breast cancer risk.';

  @override
  String get selfCheckHeaderTitle => 'SELF-CHECK';

  @override
  String get selfCheckSubtitle =>
      'Do this self-check each month to help you notice any unusual changes and take action early if needed!';

  @override
  String get selfCheckStep1Video =>
      'Doctor-led self examination video step 1\n(short video — add the real asset here)';

  @override
  String get selfCheckStep2Video =>
      'Doctor-led self examination video step 2\n(short video — add the real asset here)\n\nContinue with a checkpoint question, and so on for as many steps as there are for an effective examination.';

  @override
  String selfCheckCheckpointLabel(int number) {
    return 'Checkpoint Question $number:';
  }

  @override
  String get selfCheckPrompt1 => 'What should you do first? (ex)';

  @override
  String get selfCheckOption1a => 'Stand in front of a mirror';

  @override
  String get selfCheckOption1b => 'Lie down immediately';

  @override
  String get selfCheckOption1c => 'Start exercising';

  @override
  String get selfCheckOption1d => 'Call a friend';

  @override
  String get selfCheckFootNote1 =>
      'If you notice any unusual changes during your self-check, such as a lump, swelling, skin changes, or nipple changes, consult a healthcare professional.';

  @override
  String get selfCheckFootNote2 =>
      'You can review the Symptoms page for more information. Early action can make a difference.';

  @override
  String get selfCheckQuizCorrect => 'Correct!';

  @override
  String get selfCheckQuizWrong => 'Not quite — try again.';

  @override
  String get symptomsTitle => 'SYMPTOMS OF BREAST CANCER';

  @override
  String get symptomsImportantNote =>
      'Important: Having one or more of these symptoms does not necessarily mean a person has breast cancer. However, any unusual or persistent changes should be discussed with a healthcare professional as early detection can significantly improve outcomes!';

  @override
  String get symptom1Label => 'Nipple Turning Inward (Nipple Retraction)';

  @override
  String get symptom1Desc =>
      'A nipple that suddenly begins to turn inward or change its usual position may be a warning sign of changes occurring within the breast tissue.';

  @override
  String get symptom2Label => 'Nipple Discharge';

  @override
  String get symptom2Desc =>
      'Unusual discharge from the nipple, especially if it is bloody or occurs without squeezing, should be checked by a healthcare professional.';

  @override
  String get symptom3Label => 'Lump in the Underarm Area';

  @override
  String get symptom3Desc =>
      'A lump or swelling in the underarm area may indicate enlarged lymph nodes, which can sometimes be associated with breast cancer.';

  @override
  String get symptom4Label => 'Swelling of Part of the Breast';

  @override
  String get symptom4Desc =>
      'Swelling in one area of the breast may occur even if no distinct lump is felt and can indicate underlying changes in breast tissue.';

  @override
  String get symptom5Label => 'Swelling of All the Breast';

  @override
  String get symptom5Desc =>
      'Unexplained enlargement or swelling of the entire breast can be a symptom of certain types of breast cancer and should not be ignored.';

  @override
  String get symptom6Label => 'Skin Dimpling';

  @override
  String get symptom6Desc =>
      'The skin may appear puckered, dimpled, or resemble the texture of an orange peel due to changes beneath the surface of the breast.';

  @override
  String get symptom7Label => 'Breast or Nipple Pain';

  @override
  String get symptom7Desc =>
      'Persistent pain in the breast or nipple that does not go away and has no obvious cause should be evaluated by a medical professional.';

  @override
  String get symptom8Label => 'Skin Irritation';

  @override
  String get symptom8Desc =>
      'Redness, rash-like changes, thickening, or irritation of the breast skin may be a sign of an underlying breast condition and should be examined.';

  @override
  String get helpTitle => 'Help';

  @override
  String get helpBody =>
      'If you notice any unusual changes, such as a lump, swelling, skin changes, nipple changes, or unusual discharge (refer to Symptoms and Self-Check pages), please consult a healthcare professional. Early action can make a difference.';

  @override
  String get helpSection1Title => 'Government hospitals:';

  @override
  String get helpSection2Subtitle => 'Need support or have questions?';

  @override
  String get helpSection2Title => 'Contact SLCF:';

  @override
  String get helpDetailsComingSoon => 'Details coming soon.';

  @override
  String get exercisesTitle => 'EXERCISES';

  @override
  String get exercisesIntro =>
      'Physical activity has been associated with reductions in risk of breast cancer among both premenopausal and postmenopausal women.\n\nDo these exercises every ___ to stay active, maintain a healthy lifestyle, and support your overall well-being.';

  @override
  String get exerciseVideoPlaceholder =>
      '(Silent video of professional showing the exercise step by step)';

  @override
  String exerciseHeading(int number, String name) {
    return 'EXERCISE $number: $name';
  }

  @override
  String get exercisePlaceholderName => '(name)';

  @override
  String get exercisePlaceholderInstruction =>
      '(any instuction eg: do 30 times)';

  @override
  String get gettingStartedTitle => 'Let\'s get started!';

  @override
  String get onboardingSubtitle => 'Choose how you\'d like to continue.';

  @override
  String get userCardTitle => 'User';

  @override
  String get userCardDescription =>
      'Learn about breast health and early detection.';

  @override
  String get volunteerCardTitle => 'Volunteer';

  @override
  String get volunteerCardDescription =>
      'Spread awareness and support women\'s health.';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get agreeToTermsPrefix => 'By continuing, you agree to our';

  @override
  String get andConnector => 'and';

  @override
  String get termsOfServiceLink => 'Terms of Service';

  @override
  String get privacyPolicyLink => 'Privacy Policy';

  @override
  String get googleSignInFailed => 'Google sign-in failed. Please try again.';

  @override
  String accountModeMismatchError(String mode) {
    return 'This email is already registered as $mode. Tap Continue with Google again and choose \"Add another account\" to sign in with a different one.';
  }

  @override
  String get legalPageComingSoon => 'Coming soon.';

  @override
  String get appTagline => 'Breast Cancer App';

  @override
  String get knowledgeAwareness => 'Knowledge. Awareness.';

  @override
  String get strongerTogether => 'Stronger Together.';

  @override
  String get getStarted => 'Get Started';

  @override
  String get privacyFooter =>
      'Your health. Your privacy.\nWe\'re here to support you.';

  @override
  String get ourMissionTitle => 'Our Mission';

  @override
  String get volunteerContentComingSoon => 'Content coming soon.';

  @override
  String get volunteerAwarenessStatBody =>
      'For every two women newly diagnosed with breast cancer, one woman dies of it in India.';

  @override
  String get resourcesTabMythVsFacts => 'Myth vs Facts';

  @override
  String get resourcesTabQuestions => 'Common Questions';

  @override
  String get faqTitle => 'COMMON QUESTIONS';

  @override
  String get faqQuestion1Example => 'Does every lump mean cancer? (ex)';

  @override
  String get sessionsTabPreQuiz => 'Pre-Quiz';

  @override
  String get sessionsTabPostQuiz => 'Post-Quiz';

  @override
  String get preSessionQuizTitle => 'PRE-SESSION QUIZ';

  @override
  String get postSessionQuizTitle => 'POST-SESSION QUIZ';

  @override
  String get volunteerPageTitle => 'VOLUNTEER';

  @override
  String get volunteerWhyHeading => 'Why Volunteer? / Why Volunteers Matter';

  @override
  String get volunteerNowHeading => 'Volunteer Now!';

  @override
  String get volunteerFormComingSoon => 'Coming Soon!';

  @override
  String get learnTabMythVsFact => 'Myth vs Fact';

  @override
  String get learnTabBreastCancer => 'Breast Cancer';

  @override
  String get learnTabSurvivor => 'Survivor';

  @override
  String get learnTabKnowledge => 'Knowledge';

  @override
  String get healthTabDietGuide => 'Diet Guide';

  @override
  String get healthTabExercises => 'Exercises';

  @override
  String get healthTabLifeStyle => 'Life Style';

  @override
  String get dietGuideTitle => 'DIET GUIDE';

  @override
  String get dietGuideDosHeader => 'DO\'S OF A DIET';

  @override
  String get dietGuideDontsHeader => 'DON\'TS OF A DIET';

  @override
  String get lifeStyleTitle => 'Importance of maintaining a healthy lifestyle';

  @override
  String get lifeStyleEnglishLabel => 'English:';

  @override
  String get lifeStyleTeluguLabel => 'Telugu:';

  @override
  String get animationPlaceholder => '(Insert animation)';

  @override
  String get survivorPageTitle => 'Survivors\' Stories';

  @override
  String get survivorImagePlaceholder => 'Image\n(maybe)';

  @override
  String get survivorBodyPlaceholder => '(Video or text)';

  @override
  String get knowledgeChecksTitle => 'KNOWLEDGE CHECKS';

  @override
  String knowledgeCheckLabel(int number) {
    return 'Knowledge check $number';
  }

  @override
  String get knowledgeCheckHint => '(click and dropdown of questions appear)';

  @override
  String get knowledgeQuestionsComingSoon => 'More questions coming soon.';

  @override
  String get knowledgeMoreQuestionsNote =>
      '(10 such questions in each knowledge check)';

  @override
  String get trueLabel => 'True';

  @override
  String get falseLabel => 'False';

  @override
  String get knowledgeQ1Prompt => 'Breast cancer only affects older women.';

  @override
  String get knowledgeQ2Prompt => 'Which of these may be a warning sign?';

  @override
  String get knowledgeQ2OptionA => 'Lump';

  @override
  String get knowledgeQ2OptionB => 'Headache';

  @override
  String get knowledgeQ2OptionC => 'Fever';

  @override
  String get knowledgeQ2OptionD => 'Cold';

  @override
  String get knowledgeQ3Prompt =>
      'If you notice unusual changes, should you ignore them if they do not hurt?';

  @override
  String get createGoogleAccountLink =>
      'New to Google? Create a Google account';

  @override
  String get logoutDialogTitle => 'Logout';

  @override
  String get logoutDialogMessage => 'Are you sure you want to logout?';

  @override
  String get logoutDialogConfirm => 'Yes';

  @override
  String get logoutDialogCancel => 'Cancel';

  @override
  String get addQuestionLabel => 'Add Question';

  @override
  String get editQuestionLabel => 'Edit Question';

  @override
  String get questionEnglishLabel => 'Question (English)';

  @override
  String get questionTeluguLabel => 'Question (Telugu)';

  @override
  String optionNumberLabel(int number) {
    return 'Option $number';
  }

  @override
  String get optionEnglishLabel => 'English';

  @override
  String get optionTeluguLabel => 'Telugu';

  @override
  String get correctAnswerHint => 'Tap the circle beside the correct answer.';

  @override
  String get addOptionButton => 'Add option';

  @override
  String get removeOptionTooltip => 'Remove option';

  @override
  String get saveButton => 'Save';

  @override
  String get quizNoQuestionsYet => 'No questions have been added yet.';

  @override
  String get quizLoadFailed =>
      'Couldn\'t load the questions. Please check your connection and try again.';

  @override
  String get quizValidationPrompt =>
      'Please enter the question in English or Telugu.';

  @override
  String get quizValidationOptions =>
      'Please add at least 2 options, each with text in English or Telugu.';

  @override
  String get quizSaveFailed => 'Couldn\'t save the question. Please try again.';

  @override
  String get quizPermissionDeniedError =>
      'You don\'t have permission to edit questions.';

  @override
  String get loadSampleQuestionsButton => 'Load sample questions';

  @override
  String get questionNameLabel => 'Question name (optional)';

  @override
  String get questionNameHint =>
      'Used as this question\'s ID in the database. It can\'t be changed after saving.';

  @override
  String get quizNameInvalid =>
      'Use English letters, numbers, spaces, hyphens or underscores for the name.';

  @override
  String get quizNameTaken =>
      'Another question already has that name. Please choose a different one.';

  @override
  String get signInWithEmailLink => 'or sign in with email';

  @override
  String get emailFieldHint => 'Email address';

  @override
  String get passwordFieldHint => 'Password';

  @override
  String get emailContinueButton => 'Continue';

  @override
  String get emailRequiredError => 'Please enter your email.';

  @override
  String get invalidEmailError => 'Please enter a valid email address.';

  @override
  String get passwordRequiredError => 'Please enter your password.';

  @override
  String get weakPasswordError => 'Password should be at least 6 characters.';

  @override
  String get wrongPasswordError => 'Incorrect password. Please try again.';

  @override
  String get emailAlreadyInUseError =>
      'This email is already registered. Please try a different email address.';

  @override
  String get emailSignInFailedError =>
      'Sign-in failed. Please check your email and password and try again.';
}
