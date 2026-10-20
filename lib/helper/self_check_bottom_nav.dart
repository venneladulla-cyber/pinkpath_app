import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import 'nav_item.dart';

/// Bottom nav shown only while the Self-check tab is active — its three
/// sub-sections (Self-check / Pre-Quiz / Post-Quiz), styled like
/// [LearnBottomNav] and [HealthBottomNav].
class SelfCheckBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const SelfCheckBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final labels = [
      l10n.selfCheckTabSelfCheck,
      l10n.selfCheckTabPreQuiz,
      l10n.selfCheckTabPostQuiz,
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
            // Flex scales with the label's length, so longer labels claim
            // proportionally more of the row.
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
