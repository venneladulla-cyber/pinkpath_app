import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/app_background.dart';

/// "Life Style" — Health's 3rd sub-tab. Shows both an English and a
/// Telugu animation slot at once (not gated by the app's translate
/// toggle — this page is meant to hold two separate language-specific
/// animation assets side by side, not one translated string).
class LifeStylePage extends StatelessWidget {
  const LifeStylePage({super.key});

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
                Text(
                  l10n.lifeStyleTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: r.font(18),
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: r.font(16)),
                _AnimationSlot(label: l10n.lifeStyleEnglishLabel, r: r),
                SizedBox(height: r.font(20)),
                _AnimationSlot(label: l10n.lifeStyleTeluguLabel, r: r),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A language label above a placeholder box for that language's
/// animation. TODO: swap the placeholder for the real embedded
/// animation/video once each language's asset is ready.
class _AnimationSlot extends StatelessWidget {
  final String label;
  final Responsive r;

  const _AnimationSlot({required this.label, required this.r});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: r.font(14),
            color: AppColors.textDark,
          ),
        ),
        SizedBox(height: r.font(8)),
        Container(
          width: double.infinity,
          height: r.font(180),
          decoration: BoxDecoration(
            color: AppColors.lightPinkBg,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(
            l10n.animationPlaceholder,
            style: TextStyle(
              fontSize: r.font(14),
              fontStyle: FontStyle.italic,
              color: AppColors.textDark,
            ),
          ),
        ),
      ],
    );
  }
}
