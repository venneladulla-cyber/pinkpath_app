import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../models/exercise.dart';
import '../widgets/app_background.dart';
import '../widgets/pinkpath_card.dart';

/// Healthy living section — an "EXERCISES" title banner, an intro
/// paragraph on why physical activity matters, then a numbered list of
/// exercises (name + instruction + a video slot for each).
class HealthyLivingPage extends StatelessWidget {
  const HealthyLivingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final exerciseList = exercises(l10n);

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
                // Title banner — a distinct colored card, not the
                // whole page's background.
                PinkPathCard(
                  color: AppColors.darkPink,
                  child: Center(
                    child: Text(
                      l10n.exercisesTitle,
                      style: TextStyle(
                        fontSize: r.font(24),
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: r.font(16)),
                PinkPathCard(
                  color: AppColors.lightPinkBg,
                  child: Text(
                    l10n.exercisesIntro,
                    style: TextStyle(
                      fontSize: r.font(14),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                      height: 1.5,
                    ),
                  ),
                ),
                SizedBox(height: r.font(20)),
                for (int i = 0; i < exerciseList.length; i++) ...[
                  _ExerciseEntry(
                    number: i + 1,
                    exercise: exerciseList[i],
                    fontSize: r.font(14),
                  ),
                  SizedBox(height: r.font(20)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One "EXERCISE N: (name)" header card + instruction, followed by a
/// video-slot card underneath.
class _ExerciseEntry extends StatelessWidget {
  final int number;
  final Exercise exercise;
  final double fontSize;

  const _ExerciseEntry({
    required this.number,
    required this.exercise,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PinkPathCard(
          color: AppColors.lightPinkBg,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.exerciseHeading(number, exercise.name),
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              SizedBox(height: r.font(4)),
              Text(
                exercise.instruction,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: r.font(14)),
        PinkPathCard(
          color: AppColors.lightPinkBg.withValues(alpha: 0.6),
          padding: EdgeInsets.all(r.font(16)),
          child: SizedBox(
            height: r.font(160),
            child: Center(
              child: Text(
                l10n.exerciseVideoPlaceholder,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: fontSize,
                  fontStyle: FontStyle.italic,
                  color: AppColors.textDark,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
