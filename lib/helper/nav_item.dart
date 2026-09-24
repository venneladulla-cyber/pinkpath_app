import 'package:flutter/material.dart';

import '../theme/responsive.dart';

/// A single tappable label inside the [TopNavBar].
class NavItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const NavItem({
    super.key,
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
          horizontal: r.font(6),
          vertical: r.font(4),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white,
                fontSize: r.font(13),
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
              ),
            ),
            SizedBox(height: r.font(3)),
            // Underline indicator that only shows for the active tab.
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
