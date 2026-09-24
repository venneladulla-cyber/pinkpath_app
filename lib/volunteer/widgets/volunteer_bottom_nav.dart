import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/responsive.dart';
import '../../helper/icon_nav_item.dart';
import '../theme/volunteer_tab.dart';

/// Icon tab row for Volunteer Mode, keyed by [VolunteerTab] — mirrors
/// [PinkPathBottomNav]: a plain Row of [IconNavItem]s, matching the
/// same white-text/bold+underline highlighting as the bottom
/// sub-navs, not a color swap.
class VolunteerBottomNav extends StatelessWidget {
  final VolunteerTab selectedTab;
  final ValueChanged<VolunteerTab> onTabSelected;

  const VolunteerBottomNav({
    super.key,
    required this.selectedTab,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final tabs = VolunteerTab.values;

    return Container(
      width: double.infinity,
      color: AppColors.navBar,
      padding: EdgeInsets.symmetric(
        vertical: r.font(8),
        horizontal: r.font(8),
      ),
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
