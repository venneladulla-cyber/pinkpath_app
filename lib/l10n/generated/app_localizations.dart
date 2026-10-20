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

  /// Myth card 1, front (myth) side.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer only affects older women.'**
  String get myth1;

  /// Myth card 1, back (fact) side.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer is more common in older women, but younger women can also develop it. Women of all ages should be aware of changes in their breasts.'**
  String get fact1;

  /// Myth card 2, front (myth) side.
  ///
  /// In en, this message translates to:
  /// **'If there is no pain, there is no breast cancer.'**
  String get myth2;

  /// Myth card 2, back (fact) side.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer can develop without causing pain. A painless lump or another unusual breast change should also be taken seriously.'**
  String get fact2;

  /// Myth card 3, front (myth) side.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer is always hereditary.'**
  String get myth3;

  /// Myth card 3, back (fact) side.
  ///
  /// In en, this message translates to:
  /// **'Most women diagnosed with breast cancer do not have a known family history of the disease. Family history can increase risk, but breast cancer can also occur without it.'**
  String get fact3;

  /// Myth card 4, front (myth) side.
  ///
  /// In en, this message translates to:
  /// **'Wearing a tight bra causes breast cancer.'**
  String get myth4;

  /// Myth card 4, back (fact) side.
  ///
  /// In en, this message translates to:
  /// **'There is no reliable scientific evidence that wearing tight bras or underwire bras causes breast cancer.'**
  String get fact4;

  /// Myth card 5, front (myth) side.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer is contagious.'**
  String get myth5;

  /// Myth card 5, back (fact) side.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer cannot spread from one person to another through touching, hugging, sharing food, or living in the same household.'**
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
  /// **'Why Volunteer?'**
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
  /// **'Do’s: Diet to Reduce Breast Cancer Risk'**
  String get dietGuideDosHeader;

  /// Red header of the "don'ts" list.
  ///
  /// In en, this message translates to:
  /// **'Don’ts: Diet to Reduce Breast Cancer Risk'**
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

  /// Heading of the Knowledge Checks page.
  ///
  /// In en, this message translates to:
  /// **'KNOWLEDGE CHECKS'**
  String get knowledgeChecksTitle;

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

  /// Early detection point 1, bold lead-in.
  ///
  /// In en, this message translates to:
  /// **'Better chances of successful treatment'**
  String get earlyDetectionPoint1Title;

  /// Early detection point 1, explanation.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer detected early is generally easier to treat and has better outcomes.'**
  String get earlyDetectionPoint1Body;

  /// Early detection point 2, bold lead-in.
  ///
  /// In en, this message translates to:
  /// **'Prevents the cancer from spreading'**
  String get earlyDetectionPoint2Title;

  /// Early detection point 2, explanation.
  ///
  /// In en, this message translates to:
  /// **'Early diagnosis can help doctors treat cancer before it spreads to other parts of the body.'**
  String get earlyDetectionPoint2Body;

  /// Early detection point 3, bold lead-in.
  ///
  /// In en, this message translates to:
  /// **'Less intensive treatment'**
  String get earlyDetectionPoint3Title;

  /// Early detection point 3, explanation.
  ///
  /// In en, this message translates to:
  /// **'Some early-stage cancers can be treated with less extensive surgery or other treatments.'**
  String get earlyDetectionPoint3Body;

  /// Early detection point 4, bold lead-in.
  ///
  /// In en, this message translates to:
  /// **'Saves lives'**
  String get earlyDetectionPoint4Title;

  /// Early detection point 4, explanation.
  ///
  /// In en, this message translates to:
  /// **'Early detection can reduce the risk of dying from breast cancer.'**
  String get earlyDetectionPoint4Body;

  /// Early detection point 5, bold lead-in.
  ///
  /// In en, this message translates to:
  /// **'Protects your health and well-being'**
  String get earlyDetectionPoint5Title;

  /// Early detection point 5, explanation.
  ///
  /// In en, this message translates to:
  /// **'Recognizing changes early and seeking medical advice can help people make informed decisions about their treatment.'**
  String get earlyDetectionPoint5Body;

  /// Bold lead-in of the closing note under the early detection points.
  ///
  /// In en, this message translates to:
  /// **'Remember'**
  String get earlyDetectionRememberTitle;

  /// Closing note under the early detection points.
  ///
  /// In en, this message translates to:
  /// **'A new lump, change in breast shape, skin changes, or unusual nipple discharge should be checked by a healthcare professional. These changes do not always mean cancer, but they should not be ignored.'**
  String get earlyDetectionRememberBody;

  /// Body of the "Why Volunteer?" box on the Volunteer tab page.
  ///
  /// In en, this message translates to:
  /// **'Volunteering with the Stargazer Lily Cancer Foundation is an opportunity to make a meaningful difference in the fight against breast cancer stigma in India. Through awareness programs, hospital initiatives, and the distribution of care packages, we work to educate communities, encourage early detection, and support patients and their families. By joining us, you can help spread awareness, break misconceptions, and create a more informed, compassionate, and supportive society. Your time and efforts can make a lasting impact on someone\'s life.'**
  String get volunteerWhyBody;

  /// Admin delete-button tooltip and title of the delete confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Question'**
  String get deleteQuestionLabel;

  /// Body of the delete-question confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete this question for everyone. This can\'t be undone.'**
  String get deleteQuestionMessage;

  /// Confirm button in the delete confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButton;

  /// Cancel button in confirmation dialogs.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// Shown when deleting a quiz question fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the question. Please try again.'**
  String get quizDeleteFailed;

  /// Admin-only button on an empty quiz that writes the standard questions to Firestore.
  ///
  /// In en, this message translates to:
  /// **'Load standard questions'**
  String get loadStandardQuestionsButton;

  /// Myth card 6, front (myth) side.
  ///
  /// In en, this message translates to:
  /// **'Finding a lump means you definitely have cancer.'**
  String get myth6;

  /// Myth card 6, back (fact) side.
  ///
  /// In en, this message translates to:
  /// **'Many breast lumps are non-cancerous. However, every new or unusual lump should be examined by a qualified healthcare professional.'**
  String get fact6;

  /// Myth card 7, front (myth) side.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer cannot be treated.'**
  String get myth7;

  /// Myth card 7, back (fact) side.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer is treatable, especially when detected early. Treatment options depend on the type and stage of cancer and may include surgery, radiation, chemotherapy, hormone therapy, or targeted medicines.'**
  String get fact7;

  /// Myth card 8, front (myth) side.
  ///
  /// In en, this message translates to:
  /// **'Only women who have children can get breast cancer.'**
  String get myth8;

  /// Myth card 8, back (fact) side.
  ///
  /// In en, this message translates to:
  /// **'Women who have never been pregnant can also develop breast cancer. Pregnancy and breastfeeding can influence risk, but they do not guarantee protection.'**
  String get fact8;

  /// Myth card 9, front (myth) side.
  ///
  /// In en, this message translates to:
  /// **'A breast examination is shameful or inappropriate.'**
  String get myth9;

  /// Myth card 9, back (fact) side.
  ///
  /// In en, this message translates to:
  /// **'Breast health is a normal part of healthcare. Women have the right to ask questions, request a female healthcare provider where available, and seek a private, respectful examination.'**
  String get fact9;

  /// Myth card 10, front (myth) side.
  ///
  /// In en, this message translates to:
  /// **'If breast cancer runs in the family, nothing can be done to reduce the risk.'**
  String get myth10;

  /// Myth card 10, back (fact) side.
  ///
  /// In en, this message translates to:
  /// **'Family history can increase risk, but knowing your family history and discussing it with a healthcare professional can help you make informed decisions about screening and risk management.'**
  String get fact10;

  /// Common question 1.
  ///
  /// In en, this message translates to:
  /// **'What is breast cancer?'**
  String get faq1Question;

  /// Answer to common question 1. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer is a disease in which cells in the breast grow abnormally and form a lump or tumour. Sometimes these cells can spread to other parts of the body.'**
  String get faq1Answer;

  /// Common question 2.
  ///
  /// In en, this message translates to:
  /// **'What are the warning signs of breast cancer?'**
  String get faq2Question;

  /// Answer to common question 2. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'Look out for:\n• A new lump or thickening in the breast or armpit.\n• A sudden change in the size or shape of a breast.\n• Dimpling or puckering of the skin.\n• A nipple that has recently turned inward.\n• Unusual fluid or blood coming from the nipple.\n• Redness, swelling or changes in the skin of the breast.\nIf any of these changes occur, visit a healthcare professional. These signs do not necessarily mean cancer, but they need attention.'**
  String get faq2Answer;

  /// Common question 3.
  ///
  /// In en, this message translates to:
  /// **'How can I check for changes in my breasts?'**
  String get faq3Question;

  /// Answer to common question 3. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'Become familiar with how your breasts normally look and feel. Notice any new changes when bathing, dressing or doing everyday activities. You do not need to follow a complicated routine or perform a special monthly test. If you notice a change, consult a healthcare professional.'**
  String get faq3Answer;

  /// Common question 4.
  ///
  /// In en, this message translates to:
  /// **'At what age should I start worrying about breast cancer?'**
  String get faq4Question;

  /// Answer to common question 4. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer can occur at different ages, although the risk increases with age. Women should be aware of breast changes throughout adulthood. Women aged 30 and above can ask their healthcare providers about clinical breast examinations and appropriate screening options available locally.'**
  String get faq4Answer;

  /// Common question 5.
  ///
  /// In en, this message translates to:
  /// **'Does every breast lump mean cancer?'**
  String get faq5Question;

  /// Answer to common question 5. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'No. Many breast lumps are caused by non-cancerous conditions, such as cysts or other benign changes. However, you cannot reliably determine whether a lump is cancerous by touching it. Have every new or unusual lump examined by a healthcare professional.'**
  String get faq5Answer;

  /// Common question 6.
  ///
  /// In en, this message translates to:
  /// **'Is breast cancer curable?'**
  String get faq6Question;

  /// Answer to common question 6. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'Many breast cancers can be treated successfully, particularly when detected early. Treatment depends on the type and stage of the cancer. Early medical attention can make a significant difference.'**
  String get faq6Answer;

  /// Common question 7.
  ///
  /// In en, this message translates to:
  /// **'Does breastfeeding protect against breast cancer?'**
  String get faq7Question;

  /// Answer to common question 7. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'Breastfeeding is associated with a reduced risk of breast cancer. However, breastfeeding does not completely prevent breast cancer, and women who breastfeed can still develop it.'**
  String get faq7Answer;

  /// Common question 8.
  ///
  /// In en, this message translates to:
  /// **'What is a mammogram? Is it painful?'**
  String get faq8Question;

  /// Answer to common question 8. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'A mammogram is an X-ray examination of the breast that can help detect changes that may be too small to feel. During the test, the breast is briefly compressed between two plates. Some women experience discomfort, but the test is generally quick. Ask a healthcare professional whether you need one based on your age, risk and symptoms.'**
  String get faq8Answer;

  /// Common question 9.
  ///
  /// In en, this message translates to:
  /// **'Can breast cancer be prevented?'**
  String get faq9Question;

  /// Answer to common question 9. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'There is no guaranteed way to prevent breast cancer. However, avoiding tobacco, limiting alcohol, staying physically active and maintaining overall health may help reduce certain risks. Some risk factors, including age and inherited genes, cannot be changed.'**
  String get faq9Answer;

  /// Common question 10.
  ///
  /// In en, this message translates to:
  /// **'What should I do if I notice a breast lump but cannot afford a doctor?'**
  String get faq10Question;

  /// Answer to common question 10. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'Do not ignore a new lump because of financial concerns. Contact your nearest government primary health centre (PHC), community health centre (CHC) or government hospital. Ask an ASHA worker or ANM about available examinations, referrals and financial assistance.'**
  String get faq10Answer;

  /// Common question 11.
  ///
  /// In en, this message translates to:
  /// **'Can breast cancer affect both breasts?'**
  String get faq11Question;

  /// Answer to common question 11. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'Yes. Breast cancer can develop in either breast. In some cases, it can develop in both breasts, either at the same time or at different times.'**
  String get faq11Answer;

  /// Common question 12.
  ///
  /// In en, this message translates to:
  /// **'Will I lose my breast if I have breast cancer?'**
  String get faq12Question;

  /// Answer to common question 12. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'Not necessarily. Some women can have breast-conserving surgery, which removes the cancer while keeping much of the breast. Others may need a mastectomy, which removes the breast. The appropriate treatment depends on the cancer and the individual\'s medical circumstances. Doctors can discuss available options, including reconstruction where appropriate.'**
  String get faq12Answer;

  /// Common question 13.
  ///
  /// In en, this message translates to:
  /// **'Can I get breast cancer if nobody in my family has had it?'**
  String get faq13Question;

  /// Answer to common question 13. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'Yes. Most women diagnosed with breast cancer have no known family history. A lack of family history does not mean there is no risk.'**
  String get faq13Answer;

  /// Common question 14.
  ///
  /// In en, this message translates to:
  /// **'Whom should I approach if I am scared or embarrassed to get examined?'**
  String get faq14Question;

  /// Answer to common question 14. Lines are separated by \n; a line starting with "• " is shown as a bullet point.
  ///
  /// In en, this message translates to:
  /// **'You can speak to a female doctor, nurse, ASHA worker or ANM if one is available. You can request privacy and ask the healthcare worker to explain each step before an examination. Your concerns are valid, and seeking care is a normal part of looking after your health.'**
  String get faq14Answer;

  /// Learn tab sub-nav label for the common questions page (replaces the old Survivor tab).
  ///
  /// In en, this message translates to:
  /// **'Common Questions'**
  String get learnTabCommonQuestions;

  /// Answer option "Yes" in Yes/No quiz questions.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesLabel;

  /// Answer option "No" in Yes/No quiz questions.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noLabel;

  /// Heading of Knowledge Check 1, with its title.
  ///
  /// In en, this message translates to:
  /// **'Knowledge Check 1 — Breast Cancer Basics'**
  String get knowledgeCheck1Heading;

  /// Knowledge Check 1, question 1.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer can affect women of different ages.'**
  String get kc1Q1Prompt;

  /// Knowledge Check 1, question 2.
  ///
  /// In en, this message translates to:
  /// **'What is breast cancer?'**
  String get kc1Q2Prompt;

  /// Knowledge Check 1, question 2, option 1.
  ///
  /// In en, this message translates to:
  /// **'An infection of the breast'**
  String get kc1Q2Option1;

  /// Knowledge Check 1, question 2, option 2.
  ///
  /// In en, this message translates to:
  /// **'Uncontrolled growth of abnormal breast cells'**
  String get kc1Q2Option2;

  /// Knowledge Check 1, question 2, option 3.
  ///
  /// In en, this message translates to:
  /// **'A hormonal imbalance'**
  String get kc1Q2Option3;

  /// Knowledge Check 1, question 2, option 4.
  ///
  /// In en, this message translates to:
  /// **'A skin disease'**
  String get kc1Q2Option4;

  /// Knowledge Check 1, question 3.
  ///
  /// In en, this message translates to:
  /// **'Which may be a warning sign of breast cancer?'**
  String get kc1Q3Prompt;

  /// Knowledge Check 1, question 3, option 1.
  ///
  /// In en, this message translates to:
  /// **'A new lump'**
  String get kc1Q3Option1;

  /// Knowledge Check 1, question 3, option 2.
  ///
  /// In en, this message translates to:
  /// **'A change in breast shape'**
  String get kc1Q3Option2;

  /// Knowledge Check 1, question 3, option 3.
  ///
  /// In en, this message translates to:
  /// **'Nipple discharge'**
  String get kc1Q3Option3;

  /// Knowledge Check 1, question 3, option 4.
  ///
  /// In en, this message translates to:
  /// **'All of the above'**
  String get kc1Q3Option4;

  /// Knowledge Check 1, question 4.
  ///
  /// In en, this message translates to:
  /// **'A breast lump always means cancer.'**
  String get kc1Q4Prompt;

  /// Knowledge Check 1, question 5.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer can sometimes have no noticeable symptoms.'**
  String get kc1Q5Prompt;

  /// Knowledge Check 1, question 6.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer only occurs in women with a family history of cancer.'**
  String get kc1Q6Prompt;

  /// Knowledge Check 1, question 7.
  ///
  /// In en, this message translates to:
  /// **'What should you do if you notice an unusual breast change?'**
  String get kc1Q7Prompt;

  /// Knowledge Check 1, question 7, option 1.
  ///
  /// In en, this message translates to:
  /// **'Ignore it if it doesn\'t hurt'**
  String get kc1Q7Option1;

  /// Knowledge Check 1, question 7, option 2.
  ///
  /// In en, this message translates to:
  /// **'Wait several months'**
  String get kc1Q7Option2;

  /// Knowledge Check 1, question 7, option 3.
  ///
  /// In en, this message translates to:
  /// **'Speak to a healthcare professional'**
  String get kc1Q7Option3;

  /// Knowledge Check 1, question 7, option 4.
  ///
  /// In en, this message translates to:
  /// **'Diagnose yourself online'**
  String get kc1Q7Option4;

  /// Heading of Knowledge Check 2, with its title.
  ///
  /// In en, this message translates to:
  /// **'Knowledge Check 2 — Know Your Breast Health'**
  String get knowledgeCheck2Heading;

  /// Knowledge Check 2, question 1.
  ///
  /// In en, this message translates to:
  /// **'Knowing how your breasts normally look and feel can help you notice changes.'**
  String get kc2Q1Prompt;

  /// Knowledge Check 2, question 2.
  ///
  /// In en, this message translates to:
  /// **'Which can be a warning sign?'**
  String get kc2Q2Prompt;

  /// Knowledge Check 2, question 2, option 1.
  ///
  /// In en, this message translates to:
  /// **'A new lump under the arm'**
  String get kc2Q2Option1;

  /// Knowledge Check 2, question 2, option 2.
  ///
  /// In en, this message translates to:
  /// **'A change in breast size or shape'**
  String get kc2Q2Option2;

  /// Knowledge Check 2, question 2, option 3.
  ///
  /// In en, this message translates to:
  /// **'Nipple pulling inward'**
  String get kc2Q2Option3;

  /// Knowledge Check 2, question 2, option 4.
  ///
  /// In en, this message translates to:
  /// **'All of the above'**
  String get kc2Q2Option4;

  /// Knowledge Check 2, question 3.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer always causes pain.'**
  String get kc2Q3Prompt;

  /// Knowledge Check 2, question 4.
  ///
  /// In en, this message translates to:
  /// **'Which type of nipple discharge may need medical attention?'**
  String get kc2Q4Prompt;

  /// Knowledge Check 2, question 4, option 1.
  ///
  /// In en, this message translates to:
  /// **'Blood-stained discharge'**
  String get kc2Q4Option1;

  /// Knowledge Check 2, question 4, option 2.
  ///
  /// In en, this message translates to:
  /// **'No discharge'**
  String get kc2Q4Option2;

  /// Knowledge Check 2, question 4, option 3.
  ///
  /// In en, this message translates to:
  /// **'Normal breast milk during breastfeeding'**
  String get kc2Q4Option3;

  /// Knowledge Check 2, question 4, option 4.
  ///
  /// In en, this message translates to:
  /// **'None of these'**
  String get kc2Q4Option4;

  /// Knowledge Check 2, question 5.
  ///
  /// In en, this message translates to:
  /// **'A change in only one breast should be ignored if the other looks normal.'**
  String get kc2Q5Prompt;

  /// Knowledge Check 2, question 6.
  ///
  /// In en, this message translates to:
  /// **'Which skin change may be a warning sign?'**
  String get kc2Q6Prompt;

  /// Knowledge Check 2, question 6, option 1.
  ///
  /// In en, this message translates to:
  /// **'Dimpling'**
  String get kc2Q6Option1;

  /// Knowledge Check 2, question 6, option 2.
  ///
  /// In en, this message translates to:
  /// **'Redness'**
  String get kc2Q6Option2;

  /// Knowledge Check 2, question 6, option 3.
  ///
  /// In en, this message translates to:
  /// **'Flaky skin around the nipple'**
  String get kc2Q6Option3;

  /// Knowledge Check 2, question 6, option 4.
  ///
  /// In en, this message translates to:
  /// **'All of the above'**
  String get kc2Q6Option4;

  /// Knowledge Check 2, question 7.
  ///
  /// In en, this message translates to:
  /// **'Finding a breast change means you definitely have cancer.'**
  String get kc2Q7Prompt;

  /// Heading of Knowledge Check 3, with its title.
  ///
  /// In en, this message translates to:
  /// **'Knowledge Check 3 — Risk Factors'**
  String get knowledgeCheck3Heading;

  /// Knowledge Check 3, question 1.
  ///
  /// In en, this message translates to:
  /// **'Getting older can increase the risk of breast cancer.'**
  String get kc3Q1Prompt;

  /// Knowledge Check 3, question 2.
  ///
  /// In en, this message translates to:
  /// **'Which can increase breast cancer risk?'**
  String get kc3Q2Prompt;

  /// Knowledge Check 3, question 2, option 1.
  ///
  /// In en, this message translates to:
  /// **'Family history'**
  String get kc3Q2Option1;

  /// Knowledge Check 3, question 2, option 2.
  ///
  /// In en, this message translates to:
  /// **'Certain inherited gene changes'**
  String get kc3Q2Option2;

  /// Knowledge Check 3, question 2, option 3.
  ///
  /// In en, this message translates to:
  /// **'Increasing age'**
  String get kc3Q2Option3;

  /// Knowledge Check 3, question 2, option 4.
  ///
  /// In en, this message translates to:
  /// **'All of the above'**
  String get kc3Q2Option4;

  /// Knowledge Check 3, question 3.
  ///
  /// In en, this message translates to:
  /// **'Having a family history means you will definitely develop breast cancer.'**
  String get kc3Q3Prompt;

  /// Knowledge Check 3, question 4.
  ///
  /// In en, this message translates to:
  /// **'Can someone develop breast cancer without a known family history?'**
  String get kc3Q4Prompt;

  /// Knowledge Check 3, question 5.
  ///
  /// In en, this message translates to:
  /// **'Which lifestyle factor can increase breast cancer risk?'**
  String get kc3Q5Prompt;

  /// Knowledge Check 3, question 5, option 1.
  ///
  /// In en, this message translates to:
  /// **'Alcohol consumption'**
  String get kc3Q5Option1;

  /// Knowledge Check 3, question 5, option 2.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get kc3Q5Option2;

  /// Knowledge Check 3, question 5, option 3.
  ///
  /// In en, this message translates to:
  /// **'Drinking water'**
  String get kc3Q5Option3;

  /// Knowledge Check 3, question 5, option 4.
  ///
  /// In en, this message translates to:
  /// **'Sleeping'**
  String get kc3Q5Option4;

  /// Knowledge Check 3, question 6.
  ///
  /// In en, this message translates to:
  /// **'Breast cancer risk is determined by only one factor.'**
  String get kc3Q6Prompt;

  /// Heading of Knowledge Check 4, with its title.
  ///
  /// In en, this message translates to:
  /// **'Knowledge Check 4 — Screening & Early Detection'**
  String get knowledgeCheck4Heading;

  /// Knowledge Check 4, question 1.
  ///
  /// In en, this message translates to:
  /// **'What is the purpose of breast cancer screening?'**
  String get kc4Q1Prompt;

  /// Knowledge Check 4, question 1, option 1.
  ///
  /// In en, this message translates to:
  /// **'To treat cancer'**
  String get kc4Q1Option1;

  /// Knowledge Check 4, question 1, option 2.
  ///
  /// In en, this message translates to:
  /// **'To look for cancer before symptoms appear'**
  String get kc4Q1Option2;

  /// Knowledge Check 4, question 1, option 3.
  ///
  /// In en, this message translates to:
  /// **'To prevent all breast cancer'**
  String get kc4Q1Option3;

  /// Knowledge Check 4, question 1, option 4.
  ///
  /// In en, this message translates to:
  /// **'To diagnose every breast lump'**
  String get kc4Q1Option4;

  /// Knowledge Check 4, question 2.
  ///
  /// In en, this message translates to:
  /// **'What is a mammogram?'**
  String get kc4Q2Prompt;

  /// Knowledge Check 4, question 2, option 1.
  ///
  /// In en, this message translates to:
  /// **'An X-ray image of the breast'**
  String get kc4Q2Option1;

  /// Knowledge Check 4, question 2, option 2.
  ///
  /// In en, this message translates to:
  /// **'A blood test'**
  String get kc4Q2Option2;

  /// Knowledge Check 4, question 2, option 3.
  ///
  /// In en, this message translates to:
  /// **'An ultrasound of the heart'**
  String get kc4Q2Option3;

  /// Knowledge Check 4, question 2, option 4.
  ///
  /// In en, this message translates to:
  /// **'A genetic test'**
  String get kc4Q2Option4;

  /// Knowledge Check 4, question 3.
  ///
  /// In en, this message translates to:
  /// **'Mammograms can sometimes detect breast cancer before a lump can be felt.'**
  String get kc4Q3Prompt;

  /// Knowledge Check 4, question 4.
  ///
  /// In en, this message translates to:
  /// **'Does everyone need exactly the same breast cancer screening schedule?'**
  String get kc4Q4Prompt;

  /// Knowledge Check 4, question 5.
  ///
  /// In en, this message translates to:
  /// **'Which test is commonly used for breast cancer screening?'**
  String get kc4Q5Prompt;

  /// Knowledge Check 4, question 5, option 1.
  ///
  /// In en, this message translates to:
  /// **'Mammogram'**
  String get kc4Q5Option1;

  /// Knowledge Check 4, question 5, option 2.
  ///
  /// In en, this message translates to:
  /// **'ECG'**
  String get kc4Q5Option2;

  /// Knowledge Check 4, question 5, option 3.
  ///
  /// In en, this message translates to:
  /// **'Eye examination'**
  String get kc4Q5Option3;

  /// Knowledge Check 4, question 5, option 4.
  ///
  /// In en, this message translates to:
  /// **'Urine test'**
  String get kc4Q5Option4;

  /// Knowledge Check 4, question 6.
  ///
  /// In en, this message translates to:
  /// **'If you notice a new breast lump, should you wait until your next screening appointment?'**
  String get kc4Q6Prompt;

  /// Knowledge Check 4, question 7.
  ///
  /// In en, this message translates to:
  /// **'Early detection can help make breast cancer easier to treat.'**
  String get kc4Q7Prompt;

  /// Diet guide "do" item 1.
  ///
  /// In en, this message translates to:
  /// **'Eat plenty of fruits and vegetables, such as broccoli, spinach, carrots and berries.'**
  String get dietDo1;

  /// Diet guide "do" item 2.
  ///
  /// In en, this message translates to:
  /// **'Include whole grains such as oats, whole-wheat roti, millets and brown rice.'**
  String get dietDo2;

  /// Diet guide "do" item 3.
  ///
  /// In en, this message translates to:
  /// **'Eat protein-rich foods such as dal, beans, chickpeas, eggs and fish.'**
  String get dietDo3;

  /// Diet guide "do" item 4.
  ///
  /// In en, this message translates to:
  /// **'Include healthy fats from nuts, seeds and unsaturated oils.'**
  String get dietDo4;

  /// Diet guide "do" item 5.
  ///
  /// In en, this message translates to:
  /// **'Drink plenty of water and limit sugary beverages.'**
  String get dietDo5;

  /// Diet guide "do" item 6.
  ///
  /// In en, this message translates to:
  /// **'Maintain a balanced diet to help maintain a healthy weight.'**
  String get dietDo6;

  /// Diet guide "do" item 7.
  ///
  /// In en, this message translates to:
  /// **'Choose fresh, minimally processed foods more often.'**
  String get dietDo7;

  /// Diet guide "don't" item 1.
  ///
  /// In en, this message translates to:
  /// **'Avoid alcohol, as it increases breast cancer risk.'**
  String get dietDont1;

  /// Diet guide "don't" item 2.
  ///
  /// In en, this message translates to:
  /// **'Limit processed meats such as sausages, bacon and salami.'**
  String get dietDont2;

  /// Diet guide "don't" item 3.
  ///
  /// In en, this message translates to:
  /// **'Limit red meat consumption.'**
  String get dietDont3;

  /// Diet guide "don't" item 4.
  ///
  /// In en, this message translates to:
  /// **'Reduce sugary drinks and foods high in added sugar.'**
  String get dietDont4;

  /// Diet guide "don't" item 5.
  ///
  /// In en, this message translates to:
  /// **'Avoid eating fast food and heavily processed snacks too frequently.'**
  String get dietDont5;

  /// Diet guide "don't" item 6.
  ///
  /// In en, this message translates to:
  /// **'Don’t rely on supplements or herbal products to prevent cancer.'**
  String get dietDont6;

  /// Diet guide "don't" item 7.
  ///
  /// In en, this message translates to:
  /// **'Don’t follow extreme diets or eliminate entire food groups unnecessarily.'**
  String get dietDont7;

  /// Self-check tab sub-nav label for the guided self-check.
  ///
  /// In en, this message translates to:
  /// **'Self-check'**
  String get selfCheckTabSelfCheck;

  /// Self-check tab sub-nav label for the pre-quiz.
  ///
  /// In en, this message translates to:
  /// **'Pre-Quiz'**
  String get selfCheckTabPreQuiz;

  /// Self-check tab sub-nav label for the post-quiz.
  ///
  /// In en, this message translates to:
  /// **'Post-Quiz'**
  String get selfCheckTabPostQuiz;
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
