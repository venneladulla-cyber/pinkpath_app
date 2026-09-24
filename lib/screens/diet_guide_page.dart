import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/app_background.dart';

/// "Diet Guide" — Health's 1st sub-tab. A "Do's" list (green) and a
/// "Don'ts" list (red). Each currently has 7 blank rows — no item text
/// has been written yet, matching the reference design, which only
/// showed bare checkmarks/crosses with no content beside them.
///
/// TODO: once real diet do's/don'ts are written, turn these into a
/// data-driven list (a model + builder function, same pattern as
/// [knowledgeChecks]/[breastCancerSymptoms]) instead of blank rows.
class DietGuidePage extends StatelessWidget {
  const DietGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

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
                  r: r,
                ),
                SizedBox(height: r.font(20)),
                _DietList(
                  headerText: l10n.dietGuideDontsHeader,
                  headerColor: AppColors.mythRed,
                  headerIcon: Icons.close,
                  rowIcon: Icons.close,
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

/// One colored header pill + a card of blank icon rows underneath.
class _DietList extends StatelessWidget {
  final String headerText;
  final Color headerColor;
  final IconData headerIcon;
  final IconData rowIcon;
  final Responsive r;

  const _DietList({
    required this.headerText,
    required this.headerColor,
    required this.headerIcon,
    required this.rowIcon,
    required this.r,
  });

  static const _rowCount = 7;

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
              Text(
                headerText,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: r.font(15),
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
            vertical: r.font(16),
          ),
          decoration: BoxDecoration(
            color: AppColors.lightPinkBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int i = 0; i < _rowCount; i++)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: r.font(6)),
                  child: Icon(
                    rowIcon,
                    color: headerColor,
                    size: r.font(18),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
