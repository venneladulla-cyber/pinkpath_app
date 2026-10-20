import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import 'nav_item.dart';

/// Bottom nav shown only while the Learn tab is active — its four
/// sub-sections (Myth vs Fact / Breast Cancer / Common Questions /
/// Knowledge),
/// styled like [TopNavBar] so switching to Learn doesn't feel like a
/// different navigation system, even though it replaces the main tab
/// row rather than sitting alongside it.
class LearnBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const LearnBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final labels = [
      l10n.learnTabMythVsFact,
      l10n.learnTabBreastCancer,
      l10n.learnTabCommonQuestions,
      l10n.learnTabKnowledge,
    ];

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
            // Flex scales with the label's length, so a longer label
            // (e.g. "Breast Cancer") automatically claims more of the
            // row's width instead of every item splitting it equally
            // — that equal split was what truncated it before.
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
