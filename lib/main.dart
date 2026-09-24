import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'l10n/generated/app_localizations.dart';
import 'l10n/locale_scope.dart';
import 'theme/app_theme.dart';
import 'screens/splash_page.dart';

Future<void> main() async {
  // Firebase must be initialized before any FirebaseAuth/Firestore
  // call (AuthService uses both), so this has to happen before
  // runApp() — which means main() has to be async.
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const PinkPathApp());
}

class PinkPathApp extends StatefulWidget {
  const PinkPathApp({super.key});

  @override
  State<PinkPathApp> createState() => _PinkPathAppState();
}

class _PinkPathAppState extends State<PinkPathApp> {
  /// Which language the whole app renders in. Starts on English; the
  /// "Translate to..." button (via [LocaleScope.toggleLocale]) swaps it
  /// at runtime — no page holds its own translation state anymore.
  Locale _locale = const Locale('en');

  void _setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LocaleScope(
      locale: _locale,
      setLocale: _setLocale,
      child: MaterialApp(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        debugShowCheckedModeBanner: false,
        locale: _locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.theme,
        home: const SplashPage(),
      ),
    );
  }
}
