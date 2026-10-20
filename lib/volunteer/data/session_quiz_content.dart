import '../models/session_quiz_question.dart';

/// The standard Pre- and Post-Session quiz questions an admin can load
/// into an empty quiz with one tap (see [QuizService.seedStandardQuestions]).
/// This is database seed content rather than UI text, which is why every
/// question carries both languages here instead of living in the .arb
/// files. Each question's `id` becomes its document name in Firestore
/// (`quizzes/{quizId}/questions/{id}`). Once loaded they're ordinary
/// documents — editable and deletable like any other question.
///
/// Note: a few answers come with a one-line explanation in the source
/// material; the quiz has no explanation field yet, so only the question,
/// options and correct answer are stored.

/// Pre-session quiz — 6 questions (stored at quizzes/pre_session).
const List<SessionQuizQuestion> preSessionQuizQuestions = [
  SessionQuizQuestion(
    id: 'pre_mammogram_purpose',
    prompt: LocalizedText(
      en: 'What do you think is the main purpose of a mammogram?',
      te: 'మామోగ్రామ్ యొక్క ముఖ్య ఉద్దేశ్యం ఏమిటి?',
    ),
    options: [
      LocalizedText(en: 'To treat breast cancer', te: 'రొమ్ము క్యాన్సర్‌కు చికిత్స చేయడం'),
      LocalizedText(en: 'To detect breast cancer early', te: 'రొమ్ము క్యాన్సర్‌ను ముందుగానే గుర్తించడం'),
      LocalizedText(en: 'To prevent all breast diseases', te: 'అన్ని రొమ్ము వ్యాధులను నివారించడం'),
      LocalizedText(en: 'To relieve breast pain', te: 'రొమ్ము నొప్పిని తగ్గించడం'),
    ],
    correctIndex: 1,
  ),
  SessionQuizQuestion(
    id: 'pre_risk_factors',
    prompt: LocalizedText(
      en: 'Which of the following can affect a person\'s risk of breast cancer?',
      te: 'వీటిలో ఏవి రొమ్ము క్యాన్సర్ వచ్చే ప్రమాదాన్ని ప్రభావితం చేయవచ్చు?',
    ),
    options: [
      LocalizedText(en: 'Age', te: 'వయస్సు'),
      LocalizedText(en: 'Family history', te: 'కుటుంబంలో రొమ్ము క్యాన్సర్ చరిత్ర'),
      LocalizedText(en: 'Genetics', te: 'జన్యుపరమైన కారణాలు'),
      LocalizedText(en: 'All of the above', te: 'పైవన్నీ'),
    ],
    correctIndex: 3,
  ),
  SessionQuizQuestion(
    id: 'pre_mammogram_frequency',
    prompt: LocalizedText(
      en: 'How often should a woman have a mammogram?',
      te: 'మహిళలు ఎంత తరచుగా మామోగ్రామ్ చేయించుకోవాలి?',
    ),
    options: [
      LocalizedText(en: 'Everyone should follow the exact same schedule', te: 'ప్రతి ఒక్కరూ ఒకే విధమైన షెడ్యూల్‌ను పాటించాలి'),
      LocalizedText(en: 'Only when they feel a lump', te: 'రొమ్ములో గడ్డ కనిపించినప్పుడు మాత్రమే చేయించుకోవాలి'),
      LocalizedText(en: 'It depends on age and individual risk', te: 'వయస్సు మరియు వ్యక్తిగత ప్రమాదాన్ని బట్టి మారుతుంది'),
      LocalizedText(en: 'Mammograms are never necessary', te: 'మామోగ్రామ్‌లు ఎప్పుడూ అవసరం లేదు'),
    ],
    correctIndex: 2,
  ),
  SessionQuizQuestion(
    id: 'pre_risk_reduction',
    prompt: LocalizedText(
      en: 'Which of these may help lower the risk of breast cancer?',
      te: 'వీటిలో ఏవి రొమ్ము క్యాన్సర్ వచ్చే ప్రమాదాన్ని తగ్గించడంలో సహాయపడవచ్చు?',
    ),
    options: [
      LocalizedText(en: 'Regular physical activity', te: 'క్రమం తప్పకుండా శారీరక వ్యాయామం చేయడం'),
      LocalizedText(en: 'Avoiding alcohol', te: 'మద్యం సేవించకుండా ఉండడం'),
      LocalizedText(en: 'Maintaining a healthy weight', te: 'ఆరోగ్యకరమైన బరువును పాటించడం'),
      LocalizedText(en: 'All of the above', te: 'పైవన్నీ'),
    ],
    correctIndex: 3,
  ),
  SessionQuizQuestion(
    id: 'pre_normal_mammogram_new_changes',
    prompt: LocalizedText(
      en: 'If someone has a normal mammogram, they should ignore any new breast changes afterward.',
      te: 'మామోగ్రామ్‌లో ఎలాంటి సమస్య కనిపించకపోతే, ఆ తర్వాత కనిపించే కొత్త రొమ్ము మార్పులను పట్టించుకోనవసరం లేదు.',
    ),
    options: [
      LocalizedText(en: 'True', te: 'నిజం'),
      LocalizedText(en: 'False', te: 'అబద్ధం'),
    ],
    correctIndex: 1,
  ),
  SessionQuizQuestion(
    id: 'pre_early_detection_helps',
    prompt: LocalizedText(
      en: 'Which statement about breast cancer is correct?',
      te: 'రొమ్ము క్యాన్సర్ గురించి సరైన వాక్యం ఏది?',
    ),
    options: [
      LocalizedText(en: 'It always causes pain', te: 'రొమ్ము క్యాన్సర్ ఎప్పుడూ నొప్పిని కలిగిస్తుంది'),
      LocalizedText(en: 'It only affects older women', te: 'ఇది వృద్ధ మహిళలకు మాత్రమే వస్తుంది'),
      LocalizedText(en: 'Finding it early can help with treatment', te: 'ముందుగానే గుర్తిస్తే చికిత్సకు సహాయపడుతుంది'),
      LocalizedText(en: 'It is always hereditary', te: 'ఇది ఎప్పుడూ వంశపారంపర్యంగా వస్తుంది'),
    ],
    correctIndex: 2,
  ),
];

/// Post-session quiz — 6 questions (stored at quizzes/post_session).
const List<SessionQuizQuestion> postSessionQuizQuestions = [
  SessionQuizQuestion(
    id: 'post_new_change_after_normal_mammogram',
    prompt: LocalizedText(
      en: 'Meena notices a change in her breast but recently had a normal mammogram. What should she do?',
      te: 'మీనా ఇటీవల మామోగ్రామ్ చేయించుకుంది, అది సాధారణంగానే వచ్చింది. కానీ ఇప్పుడు ఆమె రొమ్ములో ఒక మార్పును గమనించింది. ఆమె ఏమి చేయాలి?',
    ),
    options: [
      LocalizedText(en: 'Ignore it because her mammogram was normal', te: 'మామోగ్రామ్ సాధారణంగా వచ్చింది కాబట్టి పట్టించుకోకూడదు'),
      LocalizedText(en: 'Wait until her next mammogram', te: 'తదుపరి మామోగ్రామ్ వరకు వేచి ఉండాలి'),
      LocalizedText(en: 'Tell a healthcare professional about the change', te: 'ఆ మార్పు గురించి వైద్య నిపుణులకు చెప్పాలి'),
      LocalizedText(en: 'Ask a friend what they think', te: 'స్నేహితురాలిని అడిగి ఆమె చెప్పింది చేయాలి'),
    ],
    correctIndex: 2,
  ),
  SessionQuizQuestion(
    id: 'post_no_family_history',
    prompt: LocalizedText(
      en: 'A woman has no family history of breast cancer. Which statement is correct?',
      te: 'ఒక మహిళ కుటుంబంలో ఎవరికీ రొమ్ము క్యాన్సర్ చరిత్ర లేదు. సరైన వాక్యం ఏది?',
    ),
    options: [
      LocalizedText(en: 'She cannot develop breast cancer', te: 'ఆమెకు రొమ్ము క్యాన్సర్ రాదు'),
      LocalizedText(en: 'Her risk is zero', te: 'ఆమెకు రొమ్ము క్యాన్సర్ వచ్చే ప్రమాదం లేదు'),
      LocalizedText(en: 'She can still develop breast cancer', te: 'ఆమెకు రొమ్ము క్యాన్సర్ రావచ్చు'),
      LocalizedText(en: 'She never needs screening', te: 'ఆమెకు ఎప్పుడూ స్క్రీనింగ్ అవసరం లేదు'),
    ],
    correctIndex: 2,
  ),
  SessionQuizQuestion(
    id: 'post_risk_is_multifactor',
    prompt: LocalizedText(
      en: 'Which statement about breast cancer risk is correct?',
      te: 'రొమ్ము క్యాన్సర్ వచ్చే ప్రమాదం గురించి సరైన వాక్యం ఏది?',
    ),
    options: [
      LocalizedText(en: 'Having one risk factor means you will get cancer', te: 'ఒక ప్రమాద కారకం ఉంటే క్యాన్సర్ తప్పకుండా వస్తుంది'),
      LocalizedText(en: 'Having no known risk factors means you cannot get cancer', te: 'తెలిసిన ప్రమాద కారకాలు లేకపోతే క్యాన్సర్ రాదు'),
      LocalizedText(en: 'Risk is influenced by a combination of factors', te: 'రొమ్ము క్యాన్సర్ వచ్చే ప్రమాదం అనేక కారణాలపై ఆధారపడి ఉంటుంది'),
      LocalizedText(en: 'Risk is completely random and cannot be discussed with a doctor', te: 'ప్రమాదం పూర్తిగా యాదృచ్ఛికం, దాని గురించి వైద్యుడితో మాట్లాడాల్సిన అవసరం లేదు'),
    ],
    correctIndex: 2,
  ),
  SessionQuizQuestion(
    id: 'post_unusual_mammogram_finding',
    prompt: LocalizedText(
      en: 'A mammogram shows an unusual area, but this does NOT automatically mean:',
      te: 'మామోగ్రామ్‌లో అసాధారణమైన ప్రాంతం కనిపించినప్పుడు, దాని అర్థం వెంటనే ఏమిటి?',
    ),
    options: [
      LocalizedText(en: 'Further tests may be needed', te: 'మరిన్ని పరీక్షలు అవసరం కావచ్చు'),
      LocalizedText(en: 'The finding should be discussed with a healthcare professional', te: 'ఆ ఫలితాన్ని వైద్య నిపుణులతో చర్చించాలి'),
      LocalizedText(en: 'The person definitely has cancer', te: 'ఆ వ్యక్తికి ఖచ్చితంగా క్యాన్సర్ ఉంది'),
      LocalizedText(en: 'More information may be needed', te: 'మరింత సమాచారం అవసరం కావచ్చు'),
    ],
    correctIndex: 2,
  ),
  SessionQuizQuestion(
    id: 'post_higher_risk_groups',
    prompt: LocalizedText(
      en: 'Which person may have a higher risk of breast cancer?',
      te: 'వీరిలో ఎవరికి రొమ్ము క్యాన్సర్ వచ్చే ప్రమాదం ఎక్కువగా ఉండవచ్చు?',
    ),
    options: [
      LocalizedText(en: 'Someone with a harmful BRCA1 gene change', te: 'హానికరమైన BRCA1 జన్యు మార్పు ఉన్న వ్యక్తి'),
      LocalizedText(en: 'Someone with a strong family history', te: 'కుటుంబంలో రొమ్ము క్యాన్సర్ చరిత్ర బలంగా ఉన్న వ్యక్తి'),
      LocalizedText(en: 'Someone who is older', te: 'వయస్సు ఎక్కువగా ఉన్న వ్యక్తి'),
      LocalizedText(en: 'All of the above', te: 'పైవన్నీ'),
    ],
    correctIndex: 3,
  ),
  SessionQuizQuestion(
    id: 'post_action_on_breast_change',
    prompt: LocalizedText(
      en: 'After today\'s session, which action is most appropriate if you notice a new or unusual breast change?',
      te: 'ఈరోజు సెషన్ తర్వాత, మీ రొమ్ములో కొత్తగా లేదా అసాధారణంగా ఏదైనా మార్పును గమనిస్తే మీరు ఏమి చేయాలి?',
    ),
    options: [
      LocalizedText(en: 'Search social media for a diagnosis', te: 'సోషల్ మీడియాలో వెతికి మీరే వ్యాధిని నిర్ధారించుకోవాలి'),
      LocalizedText(en: 'Ignore it if there is no pain', te: 'నొప్పి లేకపోతే పట్టించుకోకూడదు'),
      LocalizedText(en: 'Speak to a healthcare professional', te: 'వైద్య నిపుణులను సంప్రదించాలి'),
      LocalizedText(en: 'Assume it is cancer', te: 'అది క్యాన్సర్ అని అనుకోవాలి'),
    ],
    correctIndex: 2,
  ),
];
