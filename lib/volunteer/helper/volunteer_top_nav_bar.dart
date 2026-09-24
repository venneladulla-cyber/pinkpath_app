import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/volunteer_tab.dart';
import '../../theme/app_colors.dart';
import '../../theme/responsive.dart';
import '../../helper/nav_item.dart';

/// The pink top navigation bar for Volunteer Mode (Home / Sessions /
/// Resources / Volunteer) — mirrors [TopNavBar], reusing the same
/// [NavItem] widget with a different tab set.
class VolunteerTopNavBar extends StatelessWidget {
  final VolunteerTab selectedTab;
  final ValueChanged<VolunteerTab> onTabSelected;

  const VolunteerTopNavBar({
    super.key,
    required this.selectedTab,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    return Container(
      width: double.infinity,
      color: AppColors.navBar,
      padding: EdgeInsets.symmetric(
        vertical: r.font(14),
        horizontal: r.font(12),
      ),
      child: Row(
        children: VolunteerTab.values.map((tab) {
          final bool isSelected = tab == selectedTab;
          return Expanded(
            child: NavItem(
              label: tab.label(l10n),
              isSelected: isSelected,
              onTap: () => onTabSelected(tab),
            ),
          );
        }).toList(),
      ),
    );
  }
}
