import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/responsive.dart';
import '../../widgets/account_actions.dart';
import '../../widgets/app_background.dart';
import '../../widgets/pinkpath_card.dart';

/// "Volunteer" — the 4th top-level Volunteer Mode tab: a "Why
/// Volunteer?" heading with the foundation's message underneath.
///
/// The bottom of the page holds [AccountActions]: the medical
/// disclaimer, the privacy policy link and "Delete my account"
/// (required by Google Play). It uses dark text here because this
/// page has a light background.
class VolunteerPage extends StatelessWidget {
  const VolunteerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    return AppBackground(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: r.horizontalPadding,
          vertical: r.font(20),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: r.maxContentWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Text(
                    l10n.volunteerPageTitle,
                    style: TextStyle(
                      fontSize: r.font(24),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: r.font(16)),
                Center(
                  child: Text(
                    l10n.volunteerWhyHeading,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: r.font(16),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: r.font(16)),
                PinkPathCard(
                  child: Text(
                    l10n.volunteerWhyBody,
                    style: TextStyle(
                      fontSize: r.font(14),
                      color: AppColors.textDark,
                      height: 1.5,
                    ),
                  ),
                ),
                SizedBox(height: r.font(24)),

                // Disclaimer + Privacy policy + Delete my account.
                const AccountActions(onDarkBackground: false),

                SizedBox(height: r.font(8)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
