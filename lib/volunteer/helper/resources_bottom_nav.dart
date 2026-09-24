import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/responsive.dart';
import '../../helper/nav_item.dart';

/// Bottom nav shown only while Volunteer's Resources tab is active —
/// its two sub-sections (Myth vs Facts / Questions), styled like
/// [LearnBottomNav]/[HealthBottomNav] so it doesn't feel like a
/// different navigation system, even though it replaces the main tab
/// row rather than sitting alongside it.
class ResourcesBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const ResourcesBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final labels = [l10n.resourcesTabMythVsFacts, l10n.resourcesTabQuestions];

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
            // Flex scales with label length, same fix used in
            // LearnBottomNav/HealthBottomNav.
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
