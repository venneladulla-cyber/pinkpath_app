import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/responsive.dart';
import '../../widgets/app_background.dart';
import '../../widgets/pinkpath_card.dart';

/// "Volunteer" — the 4th top-level Volunteer Mode tab. A "why
/// volunteer" blurb (pending real copy) and a "Volunteer Now!"
/// call-to-action (pending the real sign-up form/link).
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
                  child: SizedBox(
                    height: r.font(160),
                    child: Center(
                      child: Text(
                        l10n.volunteerContentComingSoon,
                        style: TextStyle(
                          fontSize: r.font(13),
                          fontStyle: FontStyle.italic,
                          color: AppColors.hintGrey,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: r.font(24)),
                Center(
                  child: Text(
                    l10n.volunteerNowHeading,
                    style: TextStyle(
                      fontSize: r.font(18),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: r.font(12)),
                Center(
                  child: Text(
                    l10n.volunteerFormComingSoon,
                    style: TextStyle(
                      fontSize: r.font(13),
                      fontStyle: FontStyle.italic,
                      color: AppColors.hintGrey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
