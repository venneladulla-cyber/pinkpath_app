import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/responsive.dart';
import '../../helper/nav_item.dart';

/// Bottom nav shown only while Volunteer's Sessions tab is active —
/// its two sub-sections (Pre-Quiz / Post-Quiz), styled like
/// [LearnBottomNav]/[HealthBottomNav]/[ResourcesBottomNav].
class SessionsBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const SessionsBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final labels = [l10n.sessionsTabPreQuiz, l10n.sessionsTabPostQuiz];

    return Container(
      width: double.infinity,
      color: AppColors.navBar,
      padding: EdgeInsets.symmetric(
        vertical: r.font(14),
        horizontal: r.font(12),
      ),
      child: Row(
        children: [
          for (int i = 0; i < labels.length; i++)
            Expanded(
              flex: labels[i].length,
              child: NavItem(
                label: labels[i],
                isSelected: i == selectedIndex,
                onTap: () => onSelected(i),
              ),
            ),
        ],
      ),
    );
  }
}
