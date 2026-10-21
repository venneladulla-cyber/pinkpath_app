import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../models/exercise.dart';
import '../widgets/animation_controls.dart';
import '../widgets/app_background.dart';
import '../widgets/html_animation_view.dart';
import '../widgets/pinkpath_card.dart';

/// Exercises section (Health's 2nd sub-tab) — an "EXERCISES" banner, an
/// intro paragraph, then ONE exercise at a time: its title, Previous /
/// Pause / Next buttons, and its animation. The page opens on exercise 1.
///
/// The animation follows the app's language: the Telugu file after
/// "Translate to Telugu", the English file otherwise. If an exercise has
/// no Telugu file yet, the English one is shown instead.
class HealthyLivingPage extends StatefulWidget {
  const HealthyLivingPage({super.key});

  @override
  State<HealthyLivingPage> createState() => _HealthyLivingPageState();
}

class _HealthyLivingPageState extends State<HealthyLivingPage> {
  final HtmlAnimationController _animation = HtmlAnimationController();
  int _index = 0;

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final exerciseList = exercises(l10n);
    final exercise = exerciseList[_index];

    // Reading the locale here also rebuilds this page when the language
    // is switched, so the matching file is shown straight away.
    final isTelugu = Localizations.localeOf(context).languageCode == 'te';
    final assetPath = isTelugu ? exercise.teluguAsset : exercise.englishAsset;

    // About half the screen height, kept within a sensible range.
    final animationHeight =
        (MediaQuery.sizeOf(context).height * 0.5).clamp(300.0, 480.0).toDouble();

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
                // Title banner — a distinct colored card, not the whole
                // page's background.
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
                PinkPathCard(
                  color: AppColors.lightPinkBg,
                  child: Text(
                    exercise.title,
                    style: TextStyle(
                      fontSize: r.font(16),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: r.font(12)),
                AnimationControls(
                  hasPrevious: _index > 0,
                  hasNext: _index < exerciseList.length - 1,
                  animation: _animation,
                  onPrevious: () => setState(() => _index--),
                  onNext: () => setState(() => _index++),
                ),
                SizedBox(height: r.font(12)),
                HtmlAnimationView(
                  assetPath: assetPath,
                  fallbackAssetPath: exercise.englishAsset,
                  height: animationHeight,
                  controller: _animation,
                ),
                SizedBox(height: r.font(16)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
