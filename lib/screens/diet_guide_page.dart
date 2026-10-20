import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/app_background.dart';

/// "Diet Guide" — Health's 1st sub-tab. A "Do's" list (green) and a
/// "Don'ts" list (red), each with a heading and seven items. The text
/// lives in lib/l10n/*.arb as dietDo1..7 and dietDont1..7.
class DietGuidePage extends StatelessWidget {
  const DietGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    final dos = [
      l10n.dietDo1,
      l10n.dietDo2,
      l10n.dietDo3,
      l10n.dietDo4,
      l10n.dietDo5,
      l10n.dietDo6,
      l10n.dietDo7,
    ];
    final donts = [
      l10n.dietDont1,
      l10n.dietDont2,
      l10n.dietDont3,
      l10n.dietDont4,
      l10n.dietDont5,
      l10n.dietDont6,
      l10n.dietDont7,
    ];

    return AppBackground(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: r.horizontalPadding,
          vertical: r.font(20),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: r.maxContentWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Text(
                    l10n.dietGuideTitle,
                    style: TextStyle(
                      fontSize: r.font(24),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: r.font(20)),
                _DietList(
                  headerText: l10n.dietGuideDosHeader,
                  headerColor: AppColors.factGreen,
                  headerIcon: Icons.check,
                  rowIcon: Icons.check,
                  items: dos,
                  r: r,
                ),
                SizedBox(height: r.font(20)),
                _DietList(
                  headerText: l10n.dietGuideDontsHeader,
                  headerColor: AppColors.mythRed,
                  headerIcon: Icons.close,
                  rowIcon: Icons.close,
                  items: donts,
                  r: r,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One colored header pill + a card listing the items underneath, each
/// with the list's check or cross icon in front.
class _DietList extends StatelessWidget {
  final String headerText;
  final Color headerColor;
  final IconData headerIcon;
  final IconData rowIcon;
  final List<String> items;
  final Responsive r;

  const _DietList({
    required this.headerText,
    required this.headerColor,
    required this.headerIcon,
    required this.rowIcon,
    required this.items,
    required this.r,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: r.font(16),
            vertical: r.font(10),
          ),
          decoration: BoxDecoration(
            color: headerColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Flexible so a long heading wraps instead of overflowing.
              Flexible(
                child: Text(
                  headerText,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: r.font(15),
                  ),
                ),
              ),
              SizedBox(width: r.font(6)),
              Icon(headerIcon, color: Colors.white, size: r.font(16)),
            ],
          ),
        ),
        SizedBox(height: r.font(10)),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: r.font(20),
            vertical: r.font(12),
          ),
          decoration: BoxDecoration(
            color: AppColors.lightPinkBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final item in items)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: r.font(6)),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: r.font(1)),
                        child: Icon(
                          rowIcon,
                          color: headerColor,
                          size: r.font(18),
                        ),
                      ),
                      SizedBox(width: r.font(10)),
                      Expanded(
                        child: Text(
                          item,
                          style: TextStyle(
                            fontSize: r.font(14),
                            color: AppColors.textDark,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
