import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_te.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('te'),
  ];

  /// Application title shown in the OS task switcher.
  ///
  /// In en, this message translates to:
  /// **'PinkPath'**
  String get appTitle;

  /// Button that switches to the other language. Named in the CURRENT language, naming the language it switches TO.
  ///
  /// In en, this message translates to:
  /// **'Translate to Telugu'**
  String get switchLanguage;

  /// Tooltip on the header sign-out icon button.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOutTooltip;

  /// Tooltip on the onboarding back button.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backTooltip;

  /// Top nav bar label for the home section.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Top nav bar label for the learn section.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get navLearn;

  /// Top nav bar label for the self-check section.
  ///
  /// In en, this message translates to:
  /// **'Self-check'**
  String get navSelfCheck;

  /// Top nav bar label for the healthy living section.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get navHealthyLiving;

  /// Top nav bar label for the help section.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get navHelp;

  /// Volunteer nav bar label for the sessions section.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get volNavSessions;

  /// Volunteer nav bar label for the resources section.
  ///
  /// In en, this message translates to:
  /// **'Resources'**
  String get volNavResources;

  /// Volunteer nav bar label for the volunteer section.
  ///
  /// In en, this message translates to:
  /// **'Volunteer'**
  String get volNavVolunteer;

  /// Title of the first Home tab card.
  ///
  /// In en, this message translates to:
  /// **'What is Breast Cancer?'**
  String get homeCard1Title;

  /// Body text of the first Home tab card.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer is a disease in which cells in the breast grow out of control. Knowing the basics — how it develops and who it affects — is the first step toward prevention and early detection.'**
  String get homeCard1Body;

  /// Title of the second Home tab card.
  ///
  /// In en, this message translates to:
  /// **'Why Early Detection Matters'**
  String get homeCard2Title;

  /// Header of the dark stat box on the second Home tab card.
  ///
  /// In en, this message translates to:
  /// **'DID YOU KNOW?'**
  String get homeCard2StatTitle;

  /// Body of the dark stat box on the second Home tab card.
  ///
  /// In en, this message translates to:
  /// **'Detecting breast cancer early can increase survival rates up to 90%. Screening saves lives.'**
  String get homeCard2StatBody;

  /// Paragraph beside the stat box on the second Home tab card.
  ///
  /// In en, this message translates to:
  /// **'Early detection greatly improves treatment success and recovery.'**
  String get homeCard2SideBody;

  /// Title of the third Home tab card.
  ///
  /// In en, this message translates to:
  /// **'How The App Helps You'**
  String get homeCard3Title;

  /// Body text of the third Home tab card.
  ///
  /// In en, this message translates to:
  /// **'PinkPath guides you through self-check reminders, healthy-living tips, and trusted information so you can take charge of your breast health with confidence.'**
  String get homeCard3Body;

  /// Heading of the myth vs fact cards screen.
  ///
  /// In en, this message translates to:
  /// **'MYTH VS FACT CARDS'**
  String get mythVsFactTitle;

  /// Instruction under the myth vs fact heading.
  ///
  /// In en, this message translates to:
  /// **'Tap a card to flip it and reveal the fact.'**
  String get mythVsFactSubtitle;

  /// Header strip label on the front (myth) side of a flip card.
  ///
  /// In en, this message translates to:
  /// **'MYTH'**
  String get mythLabel;

  /// Header strip label on the back (fact) side of a flip card.
  ///
  /// In en, this message translates to:
  /// **'FACT'**
  String get factLabel;

  /// Myth side of card 1.
  ///
  /// In en, this message translates to:
  /// **'Only women with a family history get breast cancer.'**
  String get myth1;

  /// Fact side of card 1.
  ///
  /// In en, this message translates to:
  /// **'Most people diagnosed with breast cancer have no family history of it at all.'**
  String get fact1;

  /// Myth side of card 2.
  ///
  /// In en, this message translates to:
  /// **'A mammogram causes breast cancer to spread.'**
  String get myth2;

  /// Fact side of card 2.
  ///
  /// In en, this message translates to:
  /// **'Mammograms use a very low dose of radiation and do not cause cancer to spread.'**
  String get fact2;

  /// Myth side of card 3.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer always causes a noticeable lump.'**
  String get myth3;

  /// Fact side of card 3.
  ///
  /// In en, this message translates to:
  /// **'Early breast cancer often has no symptoms at all, which is why screening matters.'**
  String get fact3;

  /// Myth side of card 4.
  ///
  /// In en, this message translates to:
  /// **'Men cannot get breast cancer.'**
  String get myth4;

  /// Fact side of card 4.
  ///
  /// In en, this message translates to:
  /// **'Men have breast tissue too and can develop breast cancer.'**
  String get fact4;

  /// Myth side of card 5.
  ///
  /// In en, this message translates to:
  /// **'Wearing an underwire bra increases your risk of breast cancer.'**
  String get myth5;

  /// Fact side of card 5.
  ///
  /// In en, this message translates to:
  /// **'There is no scientific evidence linking bra style or underwire to breast cancer risk.'**
  String get fact5;

  /// Heading of the self-check page.
  ///
  /// In en, this message translates to:
  /// **'SELF-CHECK'**
  String get selfCheckHeaderTitle;

  /// Instruction under the self-check heading.
  ///
  /// In en, this message translates to:
  /// **'Do this self-check each month to help you notice any unusual changes and take action early if needed!'**
  String get selfCheckSubtitle;

  /// Video slot description for self-check step 1.
  ///
  /// In en, this message translates to:
  /// **'Doctor-led self examination video step 1\n(short video — add the real asset here)'**
  String get selfCheckStep1Video;

  /// Video slot description for self-check step 2.
  ///
  /// In en, this message translates to:
  /// **'Doctor-led self examination video step 2\n(short video — add the real asset here)\n\nContinue with a checkpoint question, and so on for as many steps as there are for an effective examination.'**
  String get selfCheckStep2Video;

  /// Heading for a checkpoint quiz, with the step number.
  ///
  /// In en, this message translates to:
  /// **'Checkpoint Question {number}:'**
  String selfCheckCheckpointLabel(int number);

  /// Checkpoint question prompt for self-check step 1.
  ///
  /// In en, this message translates to:
  /// **'What should you do first? (ex)'**
  String get selfCheckPrompt1;

  /// Checkpoint 1, option A (correct).
  ///
  /// In en, this message translates to:
  /// **'Stand in front of a mirror'**
  String get selfCheckOption1a;

  /// Checkpoint 1, option B.
  ///
  /// In en, this message translates to:
  /// **'Lie down immediately'**
  String get selfCheckOption1b;

  /// Checkpoint 1, option C.
  ///
  /// In en, this message translates to:
  /// **'Start exercising'**
  String get selfCheckOption1c;

  /// Checkpoint 1, option D.
  ///
  /// In en, this message translates to:
  /// **'Call a friend'**
  String get selfCheckOption1d;

  /// First guidance note at the bottom of the self-check page.
  ///
  /// In en, this message translates to:
  /// **'If you notice any unusual changes during your self-check, such as a lump, swelling, skin changes, or nipple changes, consult a healthcare professional.'**
  String get selfCheckFootNote1;

  /// Second guidance note at the bottom of the self-check page.
  ///
  /// In en, this message translates to:
  /// **'You can review the Symptoms page for more information. Early action can make a difference.'**
  String get selfCheckFootNote2;

  /// Shown when the correct checkpoint option is tapped.
  ///
  /// In en, this message translates to:
  /// **'Correct!'**
  String get selfCheckQuizCorrect;

  /// Shown when an incorrect checkpoint option is tapped.
  ///
  /// In en, this message translates to:
  /// **'Not quite — try again.'**
  String get selfCheckQuizWrong;

  /// Heading of the symptoms page.
  ///
  /// In en, this message translates to:
  /// **'SYMPTOMS OF BREAST CANCER'**
  String get symptomsTitle;

  /// Closing note on the symptoms page.
  ///
  /// In en, this message translates to:
  /// **'Important: Having one or more of these symptoms does not necessarily mean a person has breast cancer. However, any unusual or persistent changes should be discussed with a healthcare professional as early detection can significantly improve outcomes!'**
  String get symptomsImportantNote;

  /// Label of symptom 1.
  ///
  /// In en, this message translates to:
  /// **'Nipple Turning Inward (Nipple Retraction)'**
  String get symptom1Label;

  /// Description of symptom 1.
  ///
  /// In en, this message translates to:
  /// **'A nipple that suddenly begins to turn inward or change its usual position may be a warning sign of changes occurring within the breast tissue.'**
  String get symptom1Desc;

  /// Label of symptom 2.
  ///
  /// In en, this message translates to:
  /// **'Nipple Discharge'**
  String get symptom2Label;

  /// Description of symptom 2.
  ///
  /// In en, this message translates to:
  /// **'Unusual discharge from the nipple, especially if it is bloody or occurs without squeezing, should be checked by a healthcare professional.'**
  String get symptom2Desc;

  /// Label of symptom 3.
  ///
  /// In en, this message translates to:
  /// **'Lump in the Underarm Area'**
  String get symptom3Label;

  /// Description of symptom 3.
  ///
  /// In en, this message translates to:
  /// **'A lump or swelling in the underarm area may indicate enlarged lymph nodes, which can sometimes be associated with breast cancer.'**
  String get symptom3Desc;

  /// Label of symptom 4.
  ///
  /// In en, this message translates to:
  /// **'Swelling of Part of the Breast'**
  String get symptom4Label;

  /// Description of symptom 4.
  ///
  /// In en, this message translates to:
  /// **'Swelling in one area of the breast may occur even if no distinct lump is felt and can indicate underlying changes in breast tissue.'**
  String get symptom4Desc;

  /// Label of symptom 5.
  ///
  /// In en, this message translates to:
  /// **'Swelling of All the Breast'**
  String get symptom5Label;

  /// Description of symptom 5.
  ///
  /// In en, this message translates to:
  /// **'Unexplained enlargement or swelling of the entire breast can be a symptom of certain types of breast cancer and should not be ignored.'**
  String get symptom5Desc;

  /// Label of symptom 6.
  ///
  /// In en, this message translates to:
  /// **'Skin Dimpling'**
  String get symptom6Label;

  /// Description of symptom 6.
  ///
  /// In en, this message translates to:
  /// **'The skin may appear puckered, dimpled, or resemble the texture of an orange peel due to changes beneath the surface of the breast.'**
  String get symptom6Desc;

  /// Label of symptom 7.
  ///
  /// In en, this message translates to:
  /// **'Breast or Nipple Pain'**
  String get symptom7Label;

  /// Description of symptom 7.
  ///
  /// In en, this message translates to:
  /// **'Persistent pain in the breast or nipple that does not go away and has no obvious cause should be evaluated by a medical professional.'**
  String get symptom7Desc;

  /// Label of symptom 8.
  ///
  /// In en, this message translates to:
  /// **'Skin Irritation'**
  String get symptom8Label;

  /// Description of symptom 8.
  ///
  /// In en, this message translates to:
  /// **'Redness, rash-like changes, thickening, or irritation of the breast skin may be a sign of an underlying breast condition and should be examined.'**
  String get symptom8Desc;

  /// Heading of the help page.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get helpTitle;

  /// Intro paragraph on the help page.
  ///
  /// In en, this message translates to:
  /// **'If you notice any unusual changes, such as a lump, swelling, skin changes, nipple changes, or unusual discharge (refer to Symptoms and Self-Check pages), please consult a healthcare professional. Early action can make a difference.'**
  String get helpBody;

  /// Title of the first help resource box.
  ///
  /// In en, this message translates to:
  /// **'Government hospitals:'**
  String get helpSection1Title;

  /// Lead-in question above the second help resource box.
  ///
  /// In en, this message translates to:
  /// **'Need support or have questions?'**
  String get helpSection2Subtitle;

  /// Title of the second help resource box.
  ///
  /// In en, this message translates to:
  /// **'Contact SLCF:'**
  String get helpSection2Title;

  /// Placeholder shown in a help resource box with no items yet.
  ///
  /// In en, this message translates to:
  /// **'Details coming soon.'**
  String get helpDetailsComingSoon;

  /// Heading of the healthy living page.
  ///
  /// In en, this message translates to:
  /// **'EXERCISES'**
  String get exercisesTitle;

  /// Intro paragraph on the healthy living page. The "___" blank needs a real frequency once decided.
  ///
  /// In en, this message translates to:
  /// **'Physical activity has been associated with reductions in risk of breast cancer among both premenopausal and postmenopausal women.\n\nDo these exercises every ___ to stay active, maintain a healthy lifestyle, and support your overall well-being.'**
  String get exercisesIntro;

  /// Placeholder note in each exercise video slot.
  ///
  /// In en, this message translates to:
  /// **'(Silent video of professional showing the exercise step by step)'**
  String get exerciseVideoPlaceholder;

  /// Heading of one exercise entry, with its number and name.
  ///
  /// In en, this message translates to:
  /// **'EXERCISE {number}: {name}'**
  String exerciseHeading(int number, String name);

  /// Placeholder exercise name until real exercises are decided.
  ///
  /// In en, this message translates to:
  /// **'(name)'**
  String get exercisePlaceholderName;

  /// Placeholder exercise instruction until real exercises are decided.
  ///
  /// In en, this message translates to:
  /// **'(any instuction eg: do 30 times)'**
  String get exercisePlaceholderInstruction;

  /// Heading of the onboarding page.
  ///
  /// In en, this message translates to:
  /// **'Let\'s get started!'**
  String get gettingStartedTitle;

  /// Subtitle under the onboarding title.
  ///
  /// In en, this message translates to:
  /// **'Choose how you\'d like to continue.'**
  String get onboardingSubtitle;

  /// Title on the User mode card.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get userCardTitle;

  /// Description on the User mode card.
  ///
  /// In en, this message translates to:
  /// **'Learn about breast health and early detection.'**
  String get userCardDescription;

  /// Title on the Volunteer mode card.
  ///
  /// In en, this message translates to:
  /// **'Volunteer'**
  String get volunteerCardTitle;

  /// Description on the Volunteer mode card.
  ///
  /// In en, this message translates to:
  /// **'Spread awareness and support women\'s health.'**
  String get volunteerCardDescription;

  /// Label of the Google sign-in button.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// Text before the Terms of Service / Privacy Policy links.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to our'**
  String get agreeToTermsPrefix;

  /// The word "and" joining the two legal links.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get andConnector;

  /// The "Terms of Service" link text.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfServiceLink;

  /// The "Privacy Policy" link text.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyLink;

  /// Shown if the Google sign-in flow fails or throws an error.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed. Please try again.'**
  String get googleSignInFailed;

  /// Shown when an existing account tries to sign in under the other mode (User vs Volunteer) than what it's already registered as.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered as {mode}. Tap Continue with Google again and choose \"Add another account\" to sign in with a different one.'**
  String accountModeMismatchError(String mode);

  /// Shown when tapping the Terms of Service / Privacy Policy links, since those pages don't exist yet.
  ///
  /// In en, this message translates to:
  /// **'Coming soon.'**
  String get legalPageComingSoon;

  /// Tagline under the logo on the splash screen.
  ///
  /// In en, this message translates to:
  /// **'Breast Cancer App'**
  String get appTagline;

  /// First line of the splash screen slogan.
  ///
  /// In en, this message translates to:
  /// **'Knowledge. Awareness.'**
  String get knowledgeAwareness;

  /// Second line of the splash screen slogan.
  ///
  /// In en, this message translates to:
  /// **'Stronger Together.'**
  String get strongerTogether;

  /// Label of the splash screen's main button.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// Footer note on the splash screen.
  ///
  /// In en, this message translates to:
  /// **'Your health. Your privacy.\nWe\'re here to support you.'**
  String get privacyFooter;

  /// Title of the third Volunteer home section.
  ///
  /// In en, this message translates to:
  /// **'Our Mission'**
  String get ourMissionTitle;

  /// Placeholder shown in a Volunteer home section with no body copy yet.
  ///
  /// In en, this message translates to:
  /// **'Content coming soon.'**
  String get volunteerContentComingSoon;

  /// Statistic shown in the "Did You Know?" awareness box on the Volunteer home page. Reuses homeCard2StatTitle for the "DID YOU KNOW?" header.
  ///
  /// In en, this message translates to:
  /// **'For every two women newly diagnosed with breast cancer, one woman dies of it in India.'**
  String get volunteerAwarenessStatBody;

  /// Resources tab sub-nav label for the myth vs facts page.
  ///
  /// In en, this message translates to:
  /// **'Myth vs Facts'**
  String get resourcesTabMythVsFacts;

  /// Resources tab sub-nav label for the FAQ page.
  ///
  /// In en, this message translates to:
  /// **'Common Questions'**
  String get resourcesTabQuestions;

  /// Heading of the FAQ page.
  ///
  /// In en, this message translates to:
  /// **'COMMON QUESTIONS'**
  String get faqTitle;

  /// Sample FAQ question 1 — a placeholder example, not a real answer yet.
  ///
  /// In en, this message translates to:
  /// **'Does every lump mean cancer? (ex)'**
  String get faqQuestion1Example;

  /// Sessions tab sub-nav label for the pre-session quiz.
  ///
  /// In en, this message translates to:
  /// **'Pre-Quiz'**
  String get sessionsTabPreQuiz;

  /// Sessions tab sub-nav label for the post-session quiz.
  ///
  /// In en, this message translates to:
  /// **'Post-Quiz'**
  String get sessionsTabPostQuiz;

  /// Heading of the pre-session quiz page.
  ///
  /// In en, this message translates to:
  /// **'PRE-SESSION QUIZ'**
  String get preSessionQuizTitle;

  /// Heading of the post-session quiz page.
  ///
  /// In en, this message translates to:
  /// **'POST-SESSION QUIZ'**
  String get postSessionQuizTitle;

  /// Heading of the Volunteer tab page.
  ///
  /// In en, this message translates to:
  /// **'VOLUNTEER'**
  String get volunteerPageTitle;

  /// Subheading on the Volunteer tab page.
  ///
  /// In en, this message translates to:
  /// **'Why Volunteer? / Why Volunteers Matter'**
  String get volunteerWhyHeading;

  /// Call-to-action heading on the Volunteer tab page.
  ///
  /// In en, this message translates to:
  /// **'Volunteer Now!'**
  String get volunteerNowHeading;

  /// Shown in place of the sign-up form/link until it's ready.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon!'**
  String get volunteerFormComingSoon;

  /// Learn tab sub-nav label for Myth vs Fact.
  ///
  /// In en, this message translates to:
  /// **'Myth vs Fact'**
  String get learnTabMythVsFact;

  /// Learn tab sub-nav label for the Breast Cancer symptoms list.
  ///
  /// In en, this message translates to:
  /// **'Breast Cancer'**
  String get learnTabBreastCancer;

  /// Learn tab sub-nav label for Survivors' Stories.
  ///
  /// In en, this message translates to:
  /// **'Survivor'**
  String get learnTabSurvivor;

  /// Learn tab sub-nav label for Knowledge Checks.
  ///
  /// In en, this message translates to:
  /// **'Knowledge'**
  String get learnTabKnowledge;

  /// Health tab sub-nav label for the Diet Guide.
  ///
  /// In en, this message translates to:
  /// **'Diet Guide'**
  String get healthTabDietGuide;

  /// Health tab sub-nav label for Exercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get healthTabExercises;

  /// Health tab sub-nav label for Life Style.
  ///
  /// In en, this message translates to:
  /// **'Life Style'**
  String get healthTabLifeStyle;

  /// Heading of the Diet Guide page.
  ///
  /// In en, this message translates to:
  /// **'DIET GUIDE'**
  String get dietGuideTitle;

  /// Green header of the "do's" list.
  ///
  /// In en, this message translates to:
  /// **'DO\'S OF A DIET'**
  String get dietGuideDosHeader;

  /// Red header of the "don'ts" list.
  ///
  /// In en, this message translates to:
  /// **'DON\'TS OF A DIET'**
  String get dietGuideDontsHeader;

  /// Heading of the Life Style page.
  ///
  /// In en, this message translates to:
  /// **'Importance of maintaining a healthy lifestyle'**
  String get lifeStyleTitle;

  /// Label above the English-language animation slot.
  ///
  /// In en, this message translates to:
  /// **'English:'**
  String get lifeStyleEnglishLabel;

  /// Label above the Telugu-language animation slot.
  ///
  /// In en, this message translates to:
  /// **'Telugu:'**
  String get lifeStyleTeluguLabel;

  /// Placeholder shown in an empty animation slot.
  ///
  /// In en, this message translates to:
  /// **'(Insert animation)'**
  String get animationPlaceholder;

  /// Heading of the Survivors' Stories page.
  ///
  /// In en, this message translates to:
  /// **'Survivors\' Stories'**
  String get survivorPageTitle;

  /// Placeholder label for a survivor story's image slot.
  ///
  /// In en, this message translates to:
  /// **'Image\n(maybe)'**
  String get survivorImagePlaceholder;

  /// Placeholder label for a survivor story's video/text content slot.
  ///
  /// In en, this message translates to:
  /// **'(Video or text)'**
  String get survivorBodyPlaceholder;

  /// Heading of the Knowledge Checks page.
  ///
  /// In en, this message translates to:
  /// **'KNOWLEDGE CHECKS'**
  String get knowledgeChecksTitle;

  /// Header of one knowledge check, with its number.
  ///
  /// In en, this message translates to:
  /// **'Knowledge check {number}'**
  String knowledgeCheckLabel(int number);

  /// Instruction under each knowledge check's header.
  ///
  /// In en, this message translates to:
  /// **'(click and dropdown of questions appear)'**
  String get knowledgeCheckHint;

  /// Placeholder shown when an empty knowledge check is expanded.
  ///
  /// In en, this message translates to:
  /// **'More questions coming soon.'**
  String get knowledgeQuestionsComingSoon;

  /// Note shown under the first knowledge check's sample questions.
  ///
  /// In en, this message translates to:
  /// **'(10 such questions in each knowledge check)'**
  String get knowledgeMoreQuestionsNote;

  /// A True/False question's "True" option.
  ///
  /// In en, this message translates to:
  /// **'True'**
  String get trueLabel;

  /// A True/False question's "False" option.
  ///
  /// In en, this message translates to:
  /// **'False'**
  String get falseLabel;

  /// Knowledge check 1, sample question 1 (True/False).
  ///
  /// In en, this message translates to:
  /// **'Breast cancer only affects older women.'**
  String get knowledgeQ1Prompt;

  /// Knowledge check 1, sample question 2 (multiple choice).
  ///
  /// In en, this message translates to:
  /// **'Which of these may be a warning sign?'**
  String get knowledgeQ2Prompt;

  /// Knowledge check 1, question 2, option A (correct).
  ///
  /// In en, this message translates to:
  /// **'Lump'**
  String get knowledgeQ2OptionA;

  /// Knowledge check 1, question 2, option B.
  ///
  /// In en, this message translates to:
  /// **'Headache'**
  String get knowledgeQ2OptionB;

  /// Knowledge check 1, question 2, option C.
  ///
  /// In en, this message translates to:
  /// **'Fever'**
  String get knowledgeQ2OptionC;

  /// Knowledge check 1, question 2, option D.
  ///
  /// In en, this message translates to:
  /// **'Cold'**
  String get knowledgeQ2OptionD;

  /// Knowledge check 1, sample question 3 (True/False).
  ///
  /// In en, this message translates to:
  /// **'If you notice unusual changes, should you ignore them if they do not hurt?'**
  String get knowledgeQ3Prompt;

  /// Link under each card's email option that opens Google's web sign-in page, where a new Google account can be created and is then signed in automatically.
  ///
  /// In en, this message translates to:
  /// **'New to Google? Create a Google account'**
  String get createGoogleAccountLink;

  /// Title of the logout confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutDialogTitle;

  /// Body text of the logout confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutDialogMessage;

  /// Button that confirms logging out.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get logoutDialogConfirm;

  /// Button that dismisses the logout confirmation without logging out.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get logoutDialogCancel;

  /// Admin button and editor title for adding a quiz question.
  ///
  /// In en, this message translates to:
  /// **'Add Question'**
  String get addQuestionLabel;

  /// Admin edit-button tooltip and editor title for changing a quiz question.
  ///
  /// In en, this message translates to:
  /// **'Edit Question'**
  String get editQuestionLabel;

  /// Label of the English question field in the quiz editor.
  ///
  /// In en, this message translates to:
  /// **'Question (English)'**
  String get questionEnglishLabel;

  /// Label of the Telugu question field in the quiz editor.
  ///
  /// In en, this message translates to:
  /// **'Question (Telugu)'**
  String get questionTeluguLabel;

  /// Header of one answer option in the quiz editor.
  ///
  /// In en, this message translates to:
  /// **'Option {number}'**
  String optionNumberLabel(int number);

  /// Label of an option's English text field.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get optionEnglishLabel;

  /// Label of an option's Telugu text field.
  ///
  /// In en, this message translates to:
  /// **'Telugu'**
  String get optionTeluguLabel;

  /// Instruction above the option list in the quiz editor.
  ///
  /// In en, this message translates to:
  /// **'Tap the circle beside the correct answer.'**
  String get correctAnswerHint;

  /// Button in the quiz editor that adds another answer option.
  ///
  /// In en, this message translates to:
  /// **'Add option'**
  String get addOptionButton;

  /// Tooltip on the button that removes an answer option.
  ///
  /// In en, this message translates to:
  /// **'Remove option'**
  String get removeOptionTooltip;

  /// Button that saves a quiz question to Firestore.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButton;

  /// Shown on a quiz page when Firestore has no questions for it.
  ///
  /// In en, this message translates to:
  /// **'No questions have been added yet.'**
  String get quizNoQuestionsYet;

  /// Shown when reading a quiz from Firestore fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the questions. Please check your connection and try again.'**
  String get quizLoadFailed;

  /// Editor validation: no question text in either language.
  ///
  /// In en, this message translates to:
  /// **'Please enter the question in English or Telugu.'**
  String get quizValidationPrompt;

  /// Editor validation: fewer than 2 options, or an option with no text.
  ///
  /// In en, this message translates to:
  /// **'Please add at least 2 options, each with text in English or Telugu.'**
  String get quizValidationOptions;

  /// Generic failure when saving a quiz question.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the question. Please try again.'**
  String get quizSaveFailed;

  /// Shown when Firestore rejects a quiz write as not allowed.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to edit questions.'**
  String get quizPermissionDeniedError;

  /// Admin-only button on an empty quiz that writes the sample questions to Firestore.
  ///
  /// In en, this message translates to:
  /// **'Load sample questions'**
  String get loadSampleQuestionsButton;

  /// Label of the optional name field in the quiz editor; the name becomes the question's ID in the database.
  ///
  /// In en, this message translates to:
  /// **'Question name (optional)'**
  String get questionNameLabel;

  /// Helper text under the question name field.
  ///
  /// In en, this message translates to:
  /// **'Used as this question\'s ID in the database. It can\'t be changed after saving.'**
  String get questionNameHint;

  /// Editor validation: the typed name has nothing usable left after cleanup.
  ///
  /// In en, this message translates to:
  /// **'Use English letters, numbers, spaces, hyphens or underscores for the name.'**
  String get quizNameInvalid;

  /// Shown when the chosen question name is already used.
  ///
  /// In en, this message translates to:
  /// **'Another question already has that name. Please choose a different one.'**
  String get quizNameTaken;

  /// Link under each card's Google button that expands the email/password form.
  ///
  /// In en, this message translates to:
  /// **'or sign in with email'**
  String get signInWithEmailLink;

  /// Label of the inline email field.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailFieldHint;

  /// Label of the inline password field.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordFieldHint;

  /// Submit button inside the inline email form.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get emailContinueButton;

  /// Validation error: empty email field.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email.'**
  String get emailRequiredError;

  /// Shown when Firebase rejects the email as malformed.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get invalidEmailError;

  /// Validation error: empty password field.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password.'**
  String get passwordRequiredError;

  /// Shown when creating a new account with too short a password.
  ///
  /// In en, this message translates to:
  /// **'Password should be at least 6 characters.'**
  String get weakPasswordError;

  /// Shown when Firebase directly reports the password doesn't match.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password. Please try again.'**
  String get wrongPasswordError;

  /// Shown when the email already has an account and the typed password didn't sign in.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered. Please try a different email address.'**
  String get emailAlreadyInUseError;

  /// Generic fallback error for email/password sign-in failures.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed. Please check your email and password and try again.'**
  String get emailSignInFailedError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'te'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'te':
      return AppLocalizationsTe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
