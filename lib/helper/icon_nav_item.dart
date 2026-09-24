import 'package:flutter/material.dart';
import '../theme/responsive.dart';

/// Icon + label version of [NavItem] — same white-always, bold +
/// underline-when-selected treatment (no color swap), just with an
/// icon above the label. Used by [PinkPathBottomNav] and
/// [VolunteerBottomNav] so the top icon row highlights exactly the
/// same way the bottom text sub-navs do.
class IconNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const IconNavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: r.font(4),
          vertical: r.font(4),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: r.font(22)),
            SizedBox(height: r.font(2)),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white,
                fontSize: r.font(11),
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
              ),
            ),
            SizedBox(height: r.font(2)),
            // Underline indicator that only shows for the active tab
            // — same mechanism as NavItem, no color change involved.
            Container(
              height: 2,
              width: r.font(24),
              color: isSelected ? Colors.white : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}
