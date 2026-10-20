import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';

/// The five "why early detection matters" points, followed by a
/// highlighted "Remember" note. Shared by the User Mode Home tab and the
/// Volunteer Mode home page so both show exactly the same wording — the
/// text itself lives in the .arb files (English and Telugu).
class EarlyDetectionPoints extends StatelessWidget {
  final double fontSize;

  const EarlyDetectionPoints({super.key, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    final points = <(String, String)>[
      (l10n.earlyDetectionPoint1Title, l10n.earlyDetectionPoint1Body),
      (l10n.earlyDetectionPoint2Title, l10n.earlyDetectionPoint2Body),
      (l10n.earlyDetectionPoint3Title, l10n.earlyDetectionPoint3Body),
      (l10n.earlyDetectionPoint4Title, l10n.earlyDetectionPoint4Body),
      (l10n.earlyDetectionPoint5Title, l10n.earlyDetectionPoint5Body),
    ];

    final baseStyle = TextStyle(
      fontSize: fontSize,
      color: AppColors.textDark,
      height: 1.4,
    );
    final boldStyle = baseStyle.copyWith(fontWeight: FontWeight.bold);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < points.length; i++) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: r.font(22),
                child: Text('${i + 1}.', style: boldStyle),
              ),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    style: baseStyle,
                    children: [
                      TextSpan(text: '${points[i].$1}: ', style: boldStyle),
                      TextSpan(text: points[i].$2),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: r.font(8)),
        ],
        SizedBox(height: r.font(4)),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(r.font(12)),
          decoration: BoxDecoration(
            color: AppColors.lightPinkBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text.rich(
            TextSpan(
              style: baseStyle,
              children: [
                TextSpan(
                  text: '${l10n.earlyDetectionRememberTitle}: ',
                  style: boldStyle,
                ),
                TextSpan(text: l10n.earlyDetectionRememberBody),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
