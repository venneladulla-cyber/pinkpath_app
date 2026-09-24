import 'package:firebase_auth/firebase_auth.dart';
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

/// Screen 2 — "Let's get started!" with a User card and a Volunteer
/// card, each with its own "Continue with Google" button plus an
/// expandable "or sign in with email" section. Both sign-in methods
/// funnel into the same [_handleSignedInUser] logic once they produce
/// a Firebase [User] — [AuthService] looks the account up in
/// Firestore: brand new → creates a record tagged with whichever card
/// was tapped; existing account under the SAME mode → proceeds;
/// existing account under the OTHER mode → rejected with an error,
/// rather than silently switching them into whichever mode is
/// actually stored.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  /// Which card is mid-sign-in (via either method), so both cards can
  /// be disabled while it's in flight. Null means nothing in progress.
  UserType? _signingInAs;

  /// Whether the in-flight operation is the email path specifically —
  /// distinguishes which of a card's two buttons should show its
  /// spinner (both share [_signingInAs], but only one method is
  /// actually running at a time).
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

  /// Shared by both sign-in methods once either produces a signed-in
  /// [User] — looks the account up in Firestore and either rejects a
  /// mode mismatch, registers a brand-new account, or routes an
  /// existing one to its stored mode's home page.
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

  Future<void> _continueWithGoogle(UserType requestedType) async {
    if (_signingInAs != null) return; // an attempt is already in flight
    setState(() {
      _signingInAs = requestedType;
      _emailInProgress = false;
    });
    final l10n = AppLocalizations.of(context);

    try {
      final user = await AuthService.signInWithGoogle();
      if (user == null) {
        // Person cancelled the Google account picker — not an error.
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
        case 'invalid-credential':
          message = l10n.wrongPasswordError;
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
                          onGoogleContinue: () =>
                              _continueWithGoogle(UserType.user),
                          onEmailContinue: (email, password) =>
                              _continueWithEmail(
                                UserType.user,
                                email,
                                password,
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
                          onGoogleContinue: () =>
                              _continueWithGoogle(UserType.volunteer),
                          onEmailContinue: (email, password) =>
                              _continueWithEmail(
                                UserType.volunteer,
                                email,
                                password,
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

/// One mode card: an icon, a title + description, a "Continue with
/// Google" button, and an expandable "or sign in with email" section
/// (email + password fields + its own submit button).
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

  const _ModeCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.isGoogleLoading,
    required this.isEmailLoading,
    required this.enabled,
    required this.onGoogleContinue,
    required this.onEmailContinue,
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
              style: TextStyle(fontSize: r.font(14)),
              decoration: InputDecoration(
                isDense: true,
                hintText: l10n.emailFieldHint,
                prefixIcon: const Icon(Icons.email_outlined),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: r.font(12),
                  vertical: r.font(12),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: r.font(10)),
            TextField(
              controller: _passwordController,
              enabled: widget.enabled,
              obscureText: true,
              style: TextStyle(fontSize: r.font(14)),
              decoration: InputDecoration(
                isDense: true,
                hintText: l10n.passwordFieldHint,
                prefixIcon: const Icon(Icons.lock_outline),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: r.font(12),
                  vertical: r.font(12),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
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
        ],
      ),
    );
  }
}
