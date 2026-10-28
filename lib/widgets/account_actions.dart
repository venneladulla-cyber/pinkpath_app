import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/app_links.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../screens/splash_page.dart';
import '../services/auth_service.dart';

/// Disclaimer + "Privacy policy" link + "Delete my account" button.
///
/// Add `const AccountActions()` as the LAST child of the main scrolling
/// Column/ListView on both the User home page and the Volunteer home
/// page (or on a Settings/Profile screen if you have one).
class AccountActions extends StatelessWidget {
  /// true  → white text, for dark pink areas (User Help tab bottom bar).
  /// false → dark text + pink links, for light pages (Volunteer tab).
  final bool onDarkBackground;

  const AccountActions({super.key, this.onDarkBackground = true});

  Future<void> _openPrivacyPolicy(BuildContext context) async {
    final ok = await launchUrl(
      Uri.parse(kPrivacyPolicyUrl),
      mode: LaunchMode.inAppBrowserView,
    );
    if (!ok) debugPrint('Could not open $kPrivacyPolicyUrl');
  }

  /// Sends the person back to the sign-in screen, clearing every
  /// screen behind it so the back button can't return to the app.
  void _goToSignIn(NavigatorState navigator) {
    navigator.pushAndRemoveUntil(
      // Same destination as Sign out in home_page.dart.
      MaterialPageRoute(builder: (_) => const SplashPage()),
      (route) => false,
    );
  }

  Future<void> _confirmAndDelete(BuildContext context) async {
    final l10n = AppLocalizations.of(context);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteAccountTitle),
        content: Text(l10n.deleteAccountMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancelButton),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(l10n.deleteButton),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    // Grab these before any awaits so we don't use `context` after the
    // widget may have been removed.
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    try {
      await AuthService.deleteAccount();
      messenger.showSnackBar(SnackBar(content: Text(l10n.deleteAccountDone)));
      _goToSignIn(navigator);
    } on FirebaseAuthException catch (e) {
      debugPrint('Delete account failed: ${e.code} — $e');
      if (e.code == 'requires-recent-login') {
        // Nothing has been deleted yet. Sign them out so they can sign
        // in fresh and delete straight away.
        await AuthService.signOut();
        messenger.showSnackBar(
          SnackBar(
            content: Text(l10n.deleteAccountReloginNeeded),
            duration: const Duration(seconds: 7),
          ),
        );
        _goToSignIn(navigator);
      } else {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.deleteAccountFailed)),
        );
      }
    } on FirebaseException catch (e) {
      // Firestore errors land here — most often 'permission-denied',
      // meaning the Firestore rules don't allow deleting users/{uid}.
      debugPrint('Delete account failed (Firestore): ${e.code} — $e');
      messenger.showSnackBar(SnackBar(content: Text(l10n.deleteAccountFailed)));
    } catch (e) {
      debugPrint('Delete account failed: $e');
      messenger.showSnackBar(SnackBar(content: Text(l10n.deleteAccountFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final Color textColor = onDarkBackground
        ? Colors.white
        : AppColors.textDark;
    final Color linkColor = onDarkBackground
        ? Colors.white
        : AppColors.primaryPink;
    final Color deleteColor = onDarkBackground
        ? Colors.white
        : Colors.red.shade700;
    final Color dividerColor = onDarkBackground
        ? Colors.white54
        : Colors.black12;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Divider(color: dividerColor, height: 1),
          const SizedBox(height: 12),
          Text(
            l10n.medicalDisclaimer,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: textColor),
          ),
          const SizedBox(height: 4),
          // Wrap (not Row) so longer Telugu text moves to a new line
          // instead of overflowing.
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              TextButton(
                onPressed: () => _openPrivacyPolicy(context),
                style: TextButton.styleFrom(foregroundColor: linkColor),
                child: Text(
                  l10n.privacyPolicyLink,
                  style: TextStyle(
                    color: linkColor,
                    decoration: TextDecoration.underline,
                    decorationColor: linkColor,
                  ),
                ),
              ),
              Text('|', style: TextStyle(color: dividerColor)),
              TextButton(
                onPressed: () => _confirmAndDelete(context),
                style: TextButton.styleFrom(foregroundColor: deleteColor),
                child: Text(
                  l10n.deleteAccountButton,
                  style: TextStyle(
                    color: deleteColor,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                    decorationColor: deleteColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
