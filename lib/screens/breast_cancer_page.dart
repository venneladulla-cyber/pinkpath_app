import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../models/symptom.dart';
import '../widgets/app_background.dart';
import '../widgets/pinkpath_card.dart';

/// "Symptoms of Breast Cancer" — Learn's second sub-tab. Each symptom
/// gets its own nipple{n}.png illustration alongside its text.
class BreastCancerPage extends StatelessWidget {
  const BreastCancerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final symptoms = breastCancerSymptoms(l10n);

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
                    l10n.symptomsTitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: r.font(20),
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: r.font(16)),
                for (int i = 0; i < symptoms.length; i++) ...[
                  _SymptomRow(
                    symptom: symptoms[i],
                    iconAsset: 'assets/images/nipple${i + 1}.png',
                    fontSize: r.font(13),
                  ),
                  SizedBox(height: r.font(14)),
                ],
                Text(
                  l10n.symptomsImportantNote,
                  style: TextStyle(
                    fontSize: r.font(14),
                    color: AppColors.textDark,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One row: the matching nipple{n}.png illustration beside a tinted
/// card with the symptom's underlined label + description.
class _SymptomRow extends StatelessWidget {
  final Symptom symptom;
  final String iconAsset;
  final double fontSize;

  const _SymptomRow({
    required this.symptom,
    required this.iconAsset,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final iconSize = r.font(64);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipOval(
          child: Image.asset(
            iconAsset,
            width: iconSize,
            height: iconSize,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(width: r.font(12)),
        Expanded(
          child: PinkPathCard(
            color: AppColors.lightPinkBg,
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: fontSize,
                  color: AppColors.textDark,
                  height: 1.4,
                ),
                children: [
                  TextSpan(
                    text: '${symptom.label}: ',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  TextSpan(text: symptom.description),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
