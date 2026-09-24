import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/pinkpath_card.dart';

/// A rounded content card. If [highlighted], shows the icon + tinted
/// layout used for the "Why Early Detection" section; otherwise plain
/// white card. Uses [PinkPathCard] for the shell instead of redefining
/// its own BoxDecoration.
class SectionCard extends StatelessWidget {
  final String title;
  final String body;
  final double fontSize;
  final bool highlighted;

  const SectionCard({
    super.key,
    required this.title,
    required this.body,
    required this.fontSize,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    final bodyText = Text(
      body,
      style: TextStyle(
        fontSize: fontSize,
        height: 1.5,
        color: AppColors.textDark,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: r.font(15),
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        SizedBox(height: r.font(10)),
        PinkPathCard(
          padding: EdgeInsets.all(r.font(14)),
          color: highlighted
              ? AppColors.primaryPink.withOpacity(0.12)
              : AppColors.cardWhite,
          child: highlighted
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: r.font(90),
                      height: r.font(110),
                      decoration: BoxDecoration(
                        color: AppColors.primaryPink,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Icon(Icons.info_outline,
                            color: Colors.white, size: r.font(32)),
                      ),
                    ),
                    SizedBox(width: r.font(14)),
                    Expanded(child: bodyText),
                  ],
                )
              : bodyText,
        ),
      ],
    );
  }
}
