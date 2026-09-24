import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../l10n/locale_scope.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';

/// Shared gradient header: the centered PinkPath logo image (the same
/// assets/images/flower.png used on the splash screen — it already
/// has the "PinkPath" wordmark baked in, so no separate Text is added
/// next to it) with a sign-out button, then a translate control
/// underneath.
///
/// The translate button lives here — once — instead of being
/// duplicated on every individual page (Home, Learn, Self-check,
/// Health, Help all share this one header via [HomePage]).
///
/// This is just the header bar — the tab row is deliberately NOT
/// embedded here. [HomePage] places the icon tab row directly under
/// this header and the text tab row ([TopNavBar]) at the very bottom
/// of the screen instead, so callers control tab placement.
class PinkPathHeader extends StatelessWidget {
  final VoidCallback onSignOut;

  const PinkPathHeader({super.key, required this.onSignOut});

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
                  // Balances the sign-out button on the right so the
                  // centered logo below doesn't shift off-center.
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
                    icon: Icon(
                      Icons.logout,
                      color: Colors.white,
                      size: r.font(24),
                    ),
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
                    Icon(
                      Icons.translate,
                      color: Colors.white,
                      size: r.font(14),
                    ),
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
