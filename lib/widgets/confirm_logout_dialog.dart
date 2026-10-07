import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';

/// Asks "Are you sure you want to logout?" with Yes / Cancel and
/// returns true only if the person taps Yes. Tapping Cancel, tapping
/// outside the dialog, or pressing back all count as cancelling.
///
/// Shared by [HomePage] (User Mode) and [VolunteerHomePage] so both
/// modes confirm the same way before signing out.
Future<bool> confirmLogout(BuildContext context) async {
  final l10n = AppLocalizations.of(context);

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.logoutDialogTitle),
      content: Text(l10n.logoutDialogMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.logoutDialogCancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(
            l10n.logoutDialogConfirm,
            style: const TextStyle(
              color: AppColors.primaryPink,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ),
  );

  return confirmed ?? false;
}
