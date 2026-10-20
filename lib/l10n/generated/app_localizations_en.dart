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
  String get myth1 => 'Breast cancer only affects older women.';

  @override
  String get fact1 =>
      'Breast cancer is more common in older women, but younger women can also develop it. Women of all ages should be aware of changes in their breasts.';

  @override
  String get myth2 => 'If there is no pain, there is no breast cancer.';

  @override
  String get fact2 =>
      'Breast cancer can develop without causing pain. A painless lump or another unusual breast change should also be taken seriously.';

  @override
  String get myth3 => 'Breast cancer is always hereditary.';

  @override
  String get fact3 =>
      'Most women diagnosed with breast cancer do not have a known family history of the disease. Family history can increase risk, but breast cancer can also occur without it.';

  @override
  String get myth4 => 'Wearing a tight bra causes breast cancer.';

  @override
  String get fact4 =>
      'There is no reliable scientific evidence that wearing tight bras or underwire bras causes breast cancer.';

  @override
  String get myth5 => 'Breast cancer is contagious.';

  @override
  String get fact5 =>
      'Breast cancer cannot spread from one person to another through touching, hugging, sharing food, or living in the same household.';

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
  String get volunteerWhyHeading => 'Why Volunteer?';

  @override
  String get volunteerNowHeading => 'Volunteer Now!';

  @override
  String get volunteerFormComingSoon => 'Coming Soon!';

  @override
  String get learnTabMythVsFact => 'Myth vs Fact';

  @override
  String get learnTabBreastCancer => 'Breast Cancer';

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
  String get dietGuideDosHeader => 'Do’s: Diet to Reduce Breast Cancer Risk';

  @override
  String get dietGuideDontsHeader =>
      'Don’ts: Diet to Reduce Breast Cancer Risk';

  @override
  String get lifeStyleTitle => 'Importance of maintaining a healthy lifestyle';

  @override
  String get lifeStyleEnglishLabel => 'English:';

  @override
  String get lifeStyleTeluguLabel => 'Telugu:';

  @override
  String get animationPlaceholder => '(Insert animation)';

  @override
  String get knowledgeChecksTitle => 'KNOWLEDGE CHECKS';

  @override
  String get trueLabel => 'True';

  @override
  String get falseLabel => 'False';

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

  @override
  String get earlyDetectionPoint1Title =>
      'Better chances of successful treatment';

  @override
  String get earlyDetectionPoint1Body =>
      'Breast cancer detected early is generally easier to treat and has better outcomes.';

  @override
  String get earlyDetectionPoint2Title => 'Prevents the cancer from spreading';

  @override
  String get earlyDetectionPoint2Body =>
      'Early diagnosis can help doctors treat cancer before it spreads to other parts of the body.';

  @override
  String get earlyDetectionPoint3Title => 'Less intensive treatment';

  @override
  String get earlyDetectionPoint3Body =>
      'Some early-stage cancers can be treated with less extensive surgery or other treatments.';

  @override
  String get earlyDetectionPoint4Title => 'Saves lives';

  @override
  String get earlyDetectionPoint4Body =>
      'Early detection can reduce the risk of dying from breast cancer.';

  @override
  String get earlyDetectionPoint5Title => 'Protects your health and well-being';

  @override
  String get earlyDetectionPoint5Body =>
      'Recognizing changes early and seeking medical advice can help people make informed decisions about their treatment.';

  @override
  String get earlyDetectionRememberTitle => 'Remember';

  @override
  String get earlyDetectionRememberBody =>
      'A new lump, change in breast shape, skin changes, or unusual nipple discharge should be checked by a healthcare professional. These changes do not always mean cancer, but they should not be ignored.';

  @override
  String get volunteerWhyBody =>
      'Volunteering with the Stargazer Lily Cancer Foundation is an opportunity to make a meaningful difference in the fight against breast cancer stigma in India. Through awareness programs, hospital initiatives, and the distribution of care packages, we work to educate communities, encourage early detection, and support patients and their families. By joining us, you can help spread awareness, break misconceptions, and create a more informed, compassionate, and supportive society. Your time and efforts can make a lasting impact on someone\'s life.';

  @override
  String get deleteQuestionLabel => 'Delete Question';

  @override
  String get deleteQuestionMessage =>
      'This will permanently delete this question for everyone. This can\'t be undone.';

  @override
  String get deleteButton => 'Delete';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get quizDeleteFailed =>
      'Couldn\'t delete the question. Please try again.';

  @override
  String get loadStandardQuestionsButton => 'Load standard questions';

  @override
  String get myth6 => 'Finding a lump means you definitely have cancer.';

  @override
  String get fact6 =>
      'Many breast lumps are non-cancerous. However, every new or unusual lump should be examined by a qualified healthcare professional.';

  @override
  String get myth7 => 'Breast cancer cannot be treated.';

  @override
  String get fact7 =>
      'Breast cancer is treatable, especially when detected early. Treatment options depend on the type and stage of cancer and may include surgery, radiation, chemotherapy, hormone therapy, or targeted medicines.';

  @override
  String get myth8 => 'Only women who have children can get breast cancer.';

  @override
  String get fact8 =>
      'Women who have never been pregnant can also develop breast cancer. Pregnancy and breastfeeding can influence risk, but they do not guarantee protection.';

  @override
  String get myth9 => 'A breast examination is shameful or inappropriate.';

  @override
  String get fact9 =>
      'Breast health is a normal part of healthcare. Women have the right to ask questions, request a female healthcare provider where available, and seek a private, respectful examination.';

  @override
  String get myth10 =>
      'If breast cancer runs in the family, nothing can be done to reduce the risk.';

  @override
  String get fact10 =>
      'Family history can increase risk, but knowing your family history and discussing it with a healthcare professional can help you make informed decisions about screening and risk management.';

  @override
  String get faq1Question => 'What is breast cancer?';

  @override
  String get faq1Answer =>
      'Breast cancer is a disease in which cells in the breast grow abnormally and form a lump or tumour. Sometimes these cells can spread to other parts of the body.';

  @override
  String get faq2Question => 'What are the warning signs of breast cancer?';

  @override
  String get faq2Answer =>
      'Look out for:\n• A new lump or thickening in the breast or armpit.\n• A sudden change in the size or shape of a breast.\n• Dimpling or puckering of the skin.\n• A nipple that has recently turned inward.\n• Unusual fluid or blood coming from the nipple.\n• Redness, swelling or changes in the skin of the breast.\nIf any of these changes occur, visit a healthcare professional. These signs do not necessarily mean cancer, but they need attention.';

  @override
  String get faq3Question => 'How can I check for changes in my breasts?';

  @override
  String get faq3Answer =>
      'Become familiar with how your breasts normally look and feel. Notice any new changes when bathing, dressing or doing everyday activities. You do not need to follow a complicated routine or perform a special monthly test. If you notice a change, consult a healthcare professional.';

  @override
  String get faq4Question =>
      'At what age should I start worrying about breast cancer?';

  @override
  String get faq4Answer =>
      'Breast cancer can occur at different ages, although the risk increases with age. Women should be aware of breast changes throughout adulthood. Women aged 30 and above can ask their healthcare providers about clinical breast examinations and appropriate screening options available locally.';

  @override
  String get faq5Question => 'Does every breast lump mean cancer?';

  @override
  String get faq5Answer =>
      'No. Many breast lumps are caused by non-cancerous conditions, such as cysts or other benign changes. However, you cannot reliably determine whether a lump is cancerous by touching it. Have every new or unusual lump examined by a healthcare professional.';

  @override
  String get faq6Question => 'Is breast cancer curable?';

  @override
  String get faq6Answer =>
      'Many breast cancers can be treated successfully, particularly when detected early. Treatment depends on the type and stage of the cancer. Early medical attention can make a significant difference.';

  @override
  String get faq7Question =>
      'Does breastfeeding protect against breast cancer?';

  @override
  String get faq7Answer =>
      'Breastfeeding is associated with a reduced risk of breast cancer. However, breastfeeding does not completely prevent breast cancer, and women who breastfeed can still develop it.';

  @override
  String get faq8Question => 'What is a mammogram? Is it painful?';

  @override
  String get faq8Answer =>
      'A mammogram is an X-ray examination of the breast that can help detect changes that may be too small to feel. During the test, the breast is briefly compressed between two plates. Some women experience discomfort, but the test is generally quick. Ask a healthcare professional whether you need one based on your age, risk and symptoms.';

  @override
  String get faq9Question => 'Can breast cancer be prevented?';

  @override
  String get faq9Answer =>
      'There is no guaranteed way to prevent breast cancer. However, avoiding tobacco, limiting alcohol, staying physically active and maintaining overall health may help reduce certain risks. Some risk factors, including age and inherited genes, cannot be changed.';

  @override
  String get faq10Question =>
      'What should I do if I notice a breast lump but cannot afford a doctor?';

  @override
  String get faq10Answer =>
      'Do not ignore a new lump because of financial concerns. Contact your nearest government primary health centre (PHC), community health centre (CHC) or government hospital. Ask an ASHA worker or ANM about available examinations, referrals and financial assistance.';

  @override
  String get faq11Question => 'Can breast cancer affect both breasts?';

  @override
  String get faq11Answer =>
      'Yes. Breast cancer can develop in either breast. In some cases, it can develop in both breasts, either at the same time or at different times.';

  @override
  String get faq12Question => 'Will I lose my breast if I have breast cancer?';

  @override
  String get faq12Answer =>
      'Not necessarily. Some women can have breast-conserving surgery, which removes the cancer while keeping much of the breast. Others may need a mastectomy, which removes the breast. The appropriate treatment depends on the cancer and the individual\'s medical circumstances. Doctors can discuss available options, including reconstruction where appropriate.';

  @override
  String get faq13Question =>
      'Can I get breast cancer if nobody in my family has had it?';

  @override
  String get faq13Answer =>
      'Yes. Most women diagnosed with breast cancer have no known family history. A lack of family history does not mean there is no risk.';

  @override
  String get faq14Question =>
      'Whom should I approach if I am scared or embarrassed to get examined?';

  @override
  String get faq14Answer =>
      'You can speak to a female doctor, nurse, ASHA worker or ANM if one is available. You can request privacy and ask the healthcare worker to explain each step before an examination. Your concerns are valid, and seeking care is a normal part of looking after your health.';

  @override
  String get learnTabCommonQuestions => 'Common Questions';

  @override
  String get yesLabel => 'Yes';

  @override
  String get noLabel => 'No';

  @override
  String get knowledgeCheck1Heading =>
      'Knowledge Check 1 — Breast Cancer Basics';

  @override
  String get kc1Q1Prompt => 'Breast cancer can affect women of different ages.';

  @override
  String get kc1Q2Prompt => 'What is breast cancer?';

  @override
  String get kc1Q2Option1 => 'An infection of the breast';

  @override
  String get kc1Q2Option2 => 'Uncontrolled growth of abnormal breast cells';

  @override
  String get kc1Q2Option3 => 'A hormonal imbalance';

  @override
  String get kc1Q2Option4 => 'A skin disease';

  @override
  String get kc1Q3Prompt => 'Which may be a warning sign of breast cancer?';

  @override
  String get kc1Q3Option1 => 'A new lump';

  @override
  String get kc1Q3Option2 => 'A change in breast shape';

  @override
  String get kc1Q3Option3 => 'Nipple discharge';

  @override
  String get kc1Q3Option4 => 'All of the above';

  @override
  String get kc1Q4Prompt => 'A breast lump always means cancer.';

  @override
  String get kc1Q5Prompt =>
      'Breast cancer can sometimes have no noticeable symptoms.';

  @override
  String get kc1Q6Prompt =>
      'Breast cancer only occurs in women with a family history of cancer.';

  @override
  String get kc1Q7Prompt =>
      'What should you do if you notice an unusual breast change?';

  @override
  String get kc1Q7Option1 => 'Ignore it if it doesn\'t hurt';

  @override
  String get kc1Q7Option2 => 'Wait several months';

  @override
  String get kc1Q7Option3 => 'Speak to a healthcare professional';

  @override
  String get kc1Q7Option4 => 'Diagnose yourself online';

  @override
  String get knowledgeCheck2Heading =>
      'Knowledge Check 2 — Know Your Breast Health';

  @override
  String get kc2Q1Prompt =>
      'Knowing how your breasts normally look and feel can help you notice changes.';

  @override
  String get kc2Q2Prompt => 'Which can be a warning sign?';

  @override
  String get kc2Q2Option1 => 'A new lump under the arm';

  @override
  String get kc2Q2Option2 => 'A change in breast size or shape';

  @override
  String get kc2Q2Option3 => 'Nipple pulling inward';

  @override
  String get kc2Q2Option4 => 'All of the above';

  @override
  String get kc2Q3Prompt => 'Breast cancer always causes pain.';

  @override
  String get kc2Q4Prompt =>
      'Which type of nipple discharge may need medical attention?';

  @override
  String get kc2Q4Option1 => 'Blood-stained discharge';

  @override
  String get kc2Q4Option2 => 'No discharge';

  @override
  String get kc2Q4Option3 => 'Normal breast milk during breastfeeding';

  @override
  String get kc2Q4Option4 => 'None of these';

  @override
  String get kc2Q5Prompt =>
      'A change in only one breast should be ignored if the other looks normal.';

  @override
  String get kc2Q6Prompt => 'Which skin change may be a warning sign?';

  @override
  String get kc2Q6Option1 => 'Dimpling';

  @override
  String get kc2Q6Option2 => 'Redness';

  @override
  String get kc2Q6Option3 => 'Flaky skin around the nipple';

  @override
  String get kc2Q6Option4 => 'All of the above';

  @override
  String get kc2Q7Prompt =>
      'Finding a breast change means you definitely have cancer.';

  @override
  String get knowledgeCheck3Heading => 'Knowledge Check 3 — Risk Factors';

  @override
  String get kc3Q1Prompt =>
      'Getting older can increase the risk of breast cancer.';

  @override
  String get kc3Q2Prompt => 'Which can increase breast cancer risk?';

  @override
  String get kc3Q2Option1 => 'Family history';

  @override
  String get kc3Q2Option2 => 'Certain inherited gene changes';

  @override
  String get kc3Q2Option3 => 'Increasing age';

  @override
  String get kc3Q2Option4 => 'All of the above';

  @override
  String get kc3Q3Prompt =>
      'Having a family history means you will definitely develop breast cancer.';

  @override
  String get kc3Q4Prompt =>
      'Can someone develop breast cancer without a known family history?';

  @override
  String get kc3Q5Prompt =>
      'Which lifestyle factor can increase breast cancer risk?';

  @override
  String get kc3Q5Option1 => 'Alcohol consumption';

  @override
  String get kc3Q5Option2 => 'Reading';

  @override
  String get kc3Q5Option3 => 'Drinking water';

  @override
  String get kc3Q5Option4 => 'Sleeping';

  @override
  String get kc3Q6Prompt =>
      'Breast cancer risk is determined by only one factor.';

  @override
  String get knowledgeCheck4Heading =>
      'Knowledge Check 4 — Screening & Early Detection';

  @override
  String get kc4Q1Prompt => 'What is the purpose of breast cancer screening?';

  @override
  String get kc4Q1Option1 => 'To treat cancer';

  @override
  String get kc4Q1Option2 => 'To look for cancer before symptoms appear';

  @override
  String get kc4Q1Option3 => 'To prevent all breast cancer';

  @override
  String get kc4Q1Option4 => 'To diagnose every breast lump';

  @override
  String get kc4Q2Prompt => 'What is a mammogram?';

  @override
  String get kc4Q2Option1 => 'An X-ray image of the breast';

  @override
  String get kc4Q2Option2 => 'A blood test';

  @override
  String get kc4Q2Option3 => 'An ultrasound of the heart';

  @override
  String get kc4Q2Option4 => 'A genetic test';

  @override
  String get kc4Q3Prompt =>
      'Mammograms can sometimes detect breast cancer before a lump can be felt.';

  @override
  String get kc4Q4Prompt =>
      'Does everyone need exactly the same breast cancer screening schedule?';

  @override
  String get kc4Q5Prompt =>
      'Which test is commonly used for breast cancer screening?';

  @override
  String get kc4Q5Option1 => 'Mammogram';

  @override
  String get kc4Q5Option2 => 'ECG';

  @override
  String get kc4Q5Option3 => 'Eye examination';

  @override
  String get kc4Q5Option4 => 'Urine test';

  @override
  String get kc4Q6Prompt =>
      'If you notice a new breast lump, should you wait until your next screening appointment?';

  @override
  String get kc4Q7Prompt =>
      'Early detection can help make breast cancer easier to treat.';

  @override
  String get dietDo1 =>
      'Eat plenty of fruits and vegetables, such as broccoli, spinach, carrots and berries.';

  @override
  String get dietDo2 =>
      'Include whole grains such as oats, whole-wheat roti, millets and brown rice.';

  @override
  String get dietDo3 =>
      'Eat protein-rich foods such as dal, beans, chickpeas, eggs and fish.';

  @override
  String get dietDo4 =>
      'Include healthy fats from nuts, seeds and unsaturated oils.';

  @override
  String get dietDo5 => 'Drink plenty of water and limit sugary beverages.';

  @override
  String get dietDo6 =>
      'Maintain a balanced diet to help maintain a healthy weight.';

  @override
  String get dietDo7 => 'Choose fresh, minimally processed foods more often.';

  @override
  String get dietDont1 => 'Avoid alcohol, as it increases breast cancer risk.';

  @override
  String get dietDont2 =>
      'Limit processed meats such as sausages, bacon and salami.';

  @override
  String get dietDont3 => 'Limit red meat consumption.';

  @override
  String get dietDont4 => 'Reduce sugary drinks and foods high in added sugar.';

  @override
  String get dietDont5 =>
      'Avoid eating fast food and heavily processed snacks too frequently.';

  @override
  String get dietDont6 =>
      'Don’t rely on supplements or herbal products to prevent cancer.';

  @override
  String get dietDont7 =>
      'Don’t follow extreme diets or eliminate entire food groups unnecessarily.';

  @override
  String get selfCheckTabSelfCheck => 'Self-check';

  @override
  String get selfCheckTabPreQuiz => 'Pre-Quiz';

  @override
  String get selfCheckTabPostQuiz => 'Post-Quiz';
}
