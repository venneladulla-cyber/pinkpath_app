import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';

/// A simple in-page segmented tab bar (e.g. the Learn tab's
/// "Myth vs Fact" / "Symptoms" sub-sections) — distinct from the
/// app-level [TopNavBar], scoped to whichever screen embeds it.
class SubTabBar extends StatelessWidget {
  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const SubTabBar({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: r.horizontalPadding,
        vertical: r.font(12),
      ),
      child: Container(
        padding: EdgeInsets.all(r.font(4)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            for (int i = 0; i < labels.length; i++)
              Expanded(
                child: GestureDetector(
                  onTap: () => onSelected(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: EdgeInsets.symmetric(vertical: r.font(10)),
                    decoration: BoxDecoration(
                      color: i == selectedIndex
                          ? AppColors.darkPink
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      labels[i],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: i == selectedIndex
                            ? Colors.white
                            : AppColors.textDark,
                        fontWeight: FontWeight.bold,
                        fontSize: r.font(13),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
