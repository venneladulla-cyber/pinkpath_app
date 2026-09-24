import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_tab.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../helper/icon_nav_item.dart';

/// Shared icon tab row keyed by [AppTab]. Both label and icon come
/// from the [AppTabInfo] extension — the same source [TopNavBar] uses —
/// so the top and bottom nav can never drift out of sync with each
/// other, and there's only one place that maps a tab to its icon.
///
/// Built the same way as [TopNavBar]/[LearnBottomNav] (a plain Row of
/// [IconNavItem]s), not Flutter's BottomNavigationBar — so it
/// highlights the active tab exactly the same way the bottom
/// sub-navs do: white text always, bold + underline when selected,
/// no color change.
class PinkPathBottomNav extends StatelessWidget {
  final AppTab selectedTab;
  final ValueChanged<AppTab> onTabSelected;

  const PinkPathBottomNav({
    super.key,
    required this.selectedTab,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final tabs = AppTab.values;

    return Container(
      width: double.infinity,
      color: AppColors.navBar,
      padding: EdgeInsets.symmetric(vertical: r.font(8), horizontal: r.font(8)),
      child: Row(
        children: [
          for (final tab in tabs)
            Expanded(
              child: IconNavItem(
                icon: tab.icon,
                label: tab.label(l10n),
                isSelected: tab == selectedTab,
                onTap: () => onTabSelected(tab),
              ),
            ),
        ],
      ),
    );
  }
}
