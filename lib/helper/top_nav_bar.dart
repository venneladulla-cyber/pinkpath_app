import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_tab.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import 'nav_item.dart';

/// The pink top navigation bar with tappable section labels.
class TopNavBar extends StatelessWidget {
  final AppTab selectedTab;
  final ValueChanged<AppTab> onTabSelected;

  const TopNavBar({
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
        children: AppTab.values.map((tab) {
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
