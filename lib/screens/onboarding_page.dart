import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../models/user_mode.dart';
import '../services/auth_service.dart';
import '../widgets/app_background.dart';
import '../widgets/pinkpath_card.dart';
import 'home_page.dart';
import '../volunteer/screens/volunteer_home_page.dart';

/// Whether each card shows the "New to Google? Create a Google account"
/// link (under "or sign in with email"). On. The link opens Google's web
/// sign-in page in a browser sheet, which came up black on the old test
/// emulator, so check it on a real phone or a standard emulator before
/// publishing — and set this to `false` if it misbehaves there.
const bool kShowCreateGoogleAccountLink = true;

/// Screen 2 — "Let's get started!" with a User card and a Volunteer
/// card. Each card offers, top to bottom: "Continue with Google", an
/// expandable "or sign in with email" form, and (on Android/iOS) a "New to
/// Google? Create a Google account" link.
///
/// Both sign-in methods funnel into the same [_handleSignedInUser] once
/// they produce a Firebase [User]: [AuthService] looks the account up
/// in Firestore — brand new → creates a record tagged with whichever
/// card was tapped; existing account under the SAME mode → proceeds;
/// existing account under the OTHER mode → rejected with an error,
/// rather than silently switching them into whichever mode is stored.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  /// Which card is mid-sign-in (by either method), so both cards can be
  /// disabled while it's in flight. Null means nothing in progress.
  UserType? _signingInAs;

  /// Whether the in-flight attempt is the email one — tells a card
  /// which of its two buttons should show the spinner.
  bool _emailInProgress = false;

  late final TapGestureRecognizer _termsRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;

  @override
  void initState() {
    super.initState();
    _termsRecognizer = TapGestureRecognizer()..onTap = _showLegalComingSoon;
    _privacyRecognizer = TapGestureRecognizer()..onTap = _showLegalComingSoon;
  }

  @override
  void dispose() {
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    super.dispose();
  }

  void _showLegalComingSoon() {
    final l10n = AppLocalizations.of(context);
    _showSnack(l10n.legalPageComingSoon);
  }

  void _showSnack(String message, {Duration? duration}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration ?? const Duration(seconds: 4),
      ),
    );
  }

  void _resetInProgress() {
    if (!mounted) return;
    setState(() {
      _signingInAs = null;
      _emailInProgress = false;
    });
  }

  /// Once either sign-in method produces a signed-in [User], looks the
  /// account up in Firestore and either rejects a mode mismatch,
  /// registers a brand-new account, or routes an existing one to its
  /// stored mode's home page.
  Future<void> _handleSignedInUser(User user, UserType requestedType) async {
    final l10n = AppLocalizations.of(context);

    final existingType = await AuthService.lookUpUserType(user.uid);
    if (existingType != null && existingType != requestedType) {
      if (!mounted) return;
      final existingModeLabel = existingType == UserType.user
          ? l10n.userCardTitle
          : l10n.volunteerCardTitle;
      _showSnack(
        l10n.accountModeMismatchError(existingModeLabel),
        duration: const Duration(seconds: 6),
      );
      _resetInProgress();
      return;
    }

    var type = existingType;
    if (type == null) {
      await AuthService.createUserRecord(
        uid: user.uid,
        email: user.email ?? '',
        type: requestedType,
      );
      type = requestedType;
    }

    if (!mounted) return;
    if (type == UserType.user) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomePage()),
        (route) => false,
      );
    } else {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const VolunteerHomePage()),
        (route) => false,
      );
    }
  }

  /// Runs one Google sign-in attempt for [requestedType]'s card. [signIn]
  /// is either [AuthService.signInWithGoogle] (the device's account
  /// picker) or [AuthService.signInWithGoogleWeb] (Google's web page,
  /// which offers "Create account"). Both end the same way: Firestore
  /// check, then the matching home page.
  Future<void> _signInWithGoogle(
    UserType requestedType,
    Future<User?> Function() signIn,
  ) async {
    if (_signingInAs != null) return; // an attempt is already in flight
    setState(() {
      _signingInAs = requestedType;
      _emailInProgress = false;
    });
    final l10n = AppLocalizations.of(context);

    try {
      final user = await signIn();
      if (user == null) {
        // Person cancelled the Google account picker / sheet — not an error.
        _resetInProgress();
        return;
      }
      await _handleSignedInUser(user, requestedType);
    } catch (e) {
      // TODO: remove this debugPrint once sign-in is confirmed working
      // end-to-end — it's here so the real exception (not just the
      // generic user-facing message) shows up in the terminal while
      // diagnosing setup issues.
      debugPrint('Google sign-in failed: $e');
      if (!mounted) return;
      _showSnack(l10n.googleSignInFailed);
      _resetInProgress();
    }
  }

  Future<void> _continueWithEmail(
    UserType requestedType,
    String email,
    String password,
  ) async {
    if (_signingInAs != null) return; // an attempt is already in flight
    final l10n = AppLocalizations.of(context);

    final trimmedEmail = email.trim();
    if (trimmedEmail.isEmpty) {
      _showSnack(l10n.emailRequiredError);
      return;
    }
    if (password.isEmpty) {
      _showSnack(l10n.passwordRequiredError);
      return;
    }

    setState(() {
      _signingInAs = requestedType;
      _emailInProgress = true;
    });

    try {
      final user = await AuthService.signInOrSignUpWithEmail(
        email: trimmedEmail,
        password: password,
      );
      if (user == null) {
        _resetInProgress();
        return;
      }
      await _handleSignedInUser(user, requestedType);
    } on FirebaseAuthException catch (e) {
      debugPrint('Email sign-in failed: ${e.code} — $e');
      if (!mounted) return;
      final String message;
      switch (e.code) {
        case 'wrong-password':
          message = l10n.wrongPasswordError;
          break;
        case 'email-already-in-use':
        case 'invalid-credential':
          message = l10n.emailAlreadyInUseError;
          break;
        case 'invalid-email':
          message = l10n.invalidEmailError;
          break;
        case 'weak-password':
          message = l10n.weakPasswordError;
          break;
        default:
          message = l10n.emailSignInFailedError;
      }
      _showSnack(message);
      _resetInProgress();
    } catch (e) {
      debugPrint('Email sign-in failed: $e');
      if (!mounted) return;
      _showSnack(l10n.emailSignInFailedError);
      _resetInProgress();
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final enabled = _signingInAs == null;

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Stack(
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: r.maxContentWidth),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: r.horizontalPadding,
                      vertical: r.font(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: r.font(12)),
                        Center(
                          child: Text(
                            l10n.gettingStartedTitle,
                            style: TextStyle(
                              color: AppColors.textDark,
                              fontSize: r.font(30),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: r.font(6)),
                        Center(
                          child: Text(
                            l10n.onboardingSubtitle,
                            style: TextStyle(
                              color: AppColors.textDark,
                              fontSize: r.font(15),
                            ),
                          ),
                        ),
                        SizedBox(height: r.font(32)),
                        _ModeCard(
                          icon: Icons.favorite,
                          title: l10n.userCardTitle,
                          description: l10n.userCardDescription,
                          isGoogleLoading:
                              _signingInAs == UserType.user &&
                              !_emailInProgress,
                          isEmailLoading:
                              _signingInAs == UserType.user && _emailInProgress,
                          enabled: enabled,
                          onGoogleContinue: () => _signInWithGoogle(
                            UserType.user,
                            AuthService.signInWithGoogle,
                          ),
                          onEmailContinue: (email, password) =>
                              _continueWithEmail(
                                UserType.user,
                                email,
                                password,
                              ),
                          onCreateAccount: () => _signInWithGoogle(
                            UserType.user,
                            AuthService.signInWithGoogleWeb,
                          ),
                        ),
                        SizedBox(height: r.font(20)),
                        _ModeCard(
                          icon: Icons.volunteer_activism,
                          title: l10n.volunteerCardTitle,
                          description: l10n.volunteerCardDescription,
                          isGoogleLoading:
                              _signingInAs == UserType.volunteer &&
                              !_emailInProgress,
                          isEmailLoading:
                              _signingInAs == UserType.volunteer &&
                              _emailInProgress,
                          enabled: enabled,
                          onGoogleContinue: () => _signInWithGoogle(
                            UserType.volunteer,
                            AuthService.signInWithGoogle,
                          ),
                          onEmailContinue: (email, password) =>
                              _continueWithEmail(
                                UserType.volunteer,
                                email,
                                password,
                              ),
                          onCreateAccount: () => _signInWithGoogle(
                            UserType.volunteer,
                            AuthService.signInWithGoogleWeb,
                          ),
                        ),
                        SizedBox(height: r.font(28)),
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: r.font(12),
                              color: AppColors.textDark,
                            ),
                            children: [
                              TextSpan(text: '${l10n.agreeToTermsPrefix} '),
                              TextSpan(
                                text: l10n.termsOfServiceLink,
                                style: const TextStyle(
                                  color: AppColors.primaryPink,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: _termsRecognizer,
                              ),
                              TextSpan(text: ' ${l10n.andConnector} '),
                              TextSpan(
                                text: l10n.privacyPolicyLink,
                                style: const TextStyle(
                                  color: AppColors.primaryPink,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: _privacyRecognizer,
                              ),
                              const TextSpan(text: '.'),
                            ],
                          ),
                        ),
                        SizedBox(height: r.font(24)),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  icon: Icon(Icons.arrow_back, color: AppColors.textDark),
                  tooltip: l10n.backTooltip,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One mode card: an icon, a title + description, then — top to bottom —
/// a "Continue with Google" button, an expandable "or sign in with
/// email" form, and (on Android/iOS) a "New to Google? Create a Google
/// account" link.
///
/// TODO: `icon` is a placeholder (a generic Material icon) standing in
/// for the reference design's custom illustrations (a woman icon for
/// User, hands-holding-a-heart for Volunteer) — swap for
/// Image.asset(...) once real icon assets exist. (The Google "G" logo
/// itself is already real — assets/images/google_logo.png.)
class _ModeCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool isGoogleLoading;
  final bool isEmailLoading;
  final bool enabled;
  final VoidCallback onGoogleContinue;
  final Future<void> Function(String email, String password) onEmailContinue;
  final VoidCallback onCreateAccount;

  const _ModeCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.isGoogleLoading,
    required this.isEmailLoading,
    required this.enabled,
    required this.onGoogleContinue,
    required this.onEmailContinue,
    required this.onCreateAccount,
  });

  @override
  State<_ModeCard> createState() => _ModeCardState();
}

class _ModeCardState extends State<_ModeCard> {
  bool _emailExpanded = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration(Responsive r, String hint, IconData icon) {
    return InputDecoration(
      isDense: true,
      hintText: hint,
      prefixIcon: Icon(icon),
      contentPadding: EdgeInsets.symmetric(
        horizontal: r.font(12),
        vertical: r.font(12),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    return PinkPathCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: r.font(28),
                backgroundColor: AppColors.lightPinkBg,
                child: Icon(
                  widget.icon,
                  color: AppColors.primaryPink,
                  size: r.font(28),
                ),
              ),
              SizedBox(width: r.font(14)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: TextStyle(
                        fontSize: r.font(20),
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: r.font(4)),
                    Text(
                      widget.description,
                      style: TextStyle(
                        fontSize: r.font(13),
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: r.font(16)),
          // 1. Continue with Google
          SizedBox(
            width: double.infinity,
            height: r.font(48),
            child: OutlinedButton.icon(
              onPressed: widget.enabled ? widget.onGoogleContinue : null,
              icon: widget.isGoogleLoading
                  ? SizedBox(
                      width: r.font(18),
                      height: r.font(18),
                      child: const CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Image.asset(
                      'assets/images/google_logo.png',
                      height: r.font(22),
                    ),
              label: Text(
                l10n.continueWithGoogle,
                style: TextStyle(fontSize: r.font(15)),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textDark,
                side: const BorderSide(color: AppColors.primaryPink),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ),
          SizedBox(height: r.font(8)),
          // 2. Sign in with email (expands the form)
          Center(
            child: TextButton(
              onPressed: widget.enabled
                  ? () => setState(() => _emailExpanded = !_emailExpanded)
                  : null,
              child: Text(
                l10n.signInWithEmailLink,
                style: TextStyle(
                  fontSize: r.font(13),
                  color: AppColors.primaryPink,
                ),
              ),
            ),
          ),
          if (_emailExpanded) ...[
            SizedBox(height: r.font(4)),
            TextField(
              controller: _emailController,
              enabled: widget.enabled,
              keyboardType: TextInputType.emailAddress,
              autocorrect: false,
              enableSuggestions: false,
              style: TextStyle(fontSize: r.font(14)),
              decoration: _fieldDecoration(
                r,
                l10n.emailFieldHint,
                Icons.email_outlined,
              ),
            ),
            SizedBox(height: r.font(10)),
            TextField(
              controller: _passwordController,
              enabled: widget.enabled,
              obscureText: true,
              autocorrect: false,
              enableSuggestions: false,
              style: TextStyle(fontSize: r.font(14)),
              decoration: _fieldDecoration(
                r,
                l10n.passwordFieldHint,
                Icons.lock_outline,
              ),
            ),
            SizedBox(height: r.font(10)),
            SizedBox(
              width: double.infinity,
              height: r.font(44),
              child: ElevatedButton(
                onPressed: widget.enabled
                    ? () => widget.onEmailContinue(
                        _emailController.text,
                        _passwordController.text,
                      )
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryPink,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: widget.isEmailLoading
                    ? SizedBox(
                        width: r.font(18),
                        height: r.font(18),
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        l10n.emailContinueButton,
                        style: TextStyle(fontSize: r.font(15)),
                      ),
              ),
            ),
          ],
          // 3. New to Google? Create a Google account. Opens Google's
          // web sign-in page (which offers "Create account") and signs in
          // with the new account — see AuthService.signInWithGoogleWeb.
          // The browser-sheet sign-in is only supported on Android/iOS.
          if (kShowCreateGoogleAccountLink &&
              (defaultTargetPlatform == TargetPlatform.android ||
                  defaultTargetPlatform == TargetPlatform.iOS)) ...[
            SizedBox(height: r.font(4)),
            Center(
              child: TextButton(
                onPressed: widget.enabled ? widget.onCreateAccount : null,
                child: Text(
                  l10n.createGoogleAccountLink,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: r.font(13),
                    color: AppColors.primaryPink,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
