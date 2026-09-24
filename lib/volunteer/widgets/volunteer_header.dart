import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../l10n/locale_scope.dart';
import '../../theme/app_colors.dart';
import '../../theme/responsive.dart';

/// Volunteer Mode's header: same gradient/logo/sign-out/translate
/// shell as [PinkPathHeader].
///
/// This is just the header bar — the tab row is deliberately NOT
/// embedded here. [VolunteerHomePage] places the icon tab row
/// ([VolunteerBottomNav]) directly under this header instead.
class VolunteerHeader extends StatelessWidget {
  final VoidCallback onSignOut;

  const VolunteerHeader({super.key, required this.onSignOut});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final signOutSlotWidth = r.font(48);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: r.font(4),
                vertical: r.font(4),
              ),
              child: Row(
                children: [
                  SizedBox(width: signOutSlotWidth),
                  Expanded(
                    child: Center(
                      child: Image.asset(
                        'assets/images/flower-pink.png',
                        height: r.font(28),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.logout,
                        color: Colors.white, size: r.font(24)),
                    tooltip: l10n.signOutTooltip,
                    onPressed: onSignOut,
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () => LocaleScope.of(context).toggleLocale(),
              child: Container(
                width: double.infinity,
                color: AppColors.primaryPink,
                padding: EdgeInsets.symmetric(vertical: r.font(6)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.translate, color: Colors.white, size: r.font(14)),
                    SizedBox(width: r.font(6)),
                    Text(
                      l10n.switchLanguage,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: r.font(12),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
