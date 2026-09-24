import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/app_background.dart';

/// Simple placeholder body so you can see the nav bar switching pages.
/// Replace each of these with the real page content (symptoms grid,
/// self-check checklist, etc.) as you build them out.
class PlaceholderPage extends StatelessWidget {
  final String title;

  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return AppBackground(
      child: Padding(
        padding: EdgeInsets.all(r.horizontalPadding),
        child: Align(
          alignment: Alignment.topCenter,
          child: Text(
            title,
            style: TextStyle(
              fontSize: r.font(20),
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
        ),
      ),
    );
  }
}
