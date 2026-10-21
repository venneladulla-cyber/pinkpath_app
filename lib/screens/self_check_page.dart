import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/animation_controls.dart';
import '../widgets/app_background.dart';
import '../widgets/html_animation_view.dart';

/// Self-check section — a guided monthly self-exam shown as four animated
/// steps, one at a time. Previous / Next buttons move between the steps; each
/// animation carries its own step heading and Pause button. The page always
/// opens on step 1, and the animation box is only as tall as the animation
/// itself.
///
/// Each step has an English and a Telugu animation in assets/images/ (already
/// listed in pubspec.yaml); the one that matches the app's language is shown,
/// and if a Telugu file is missing the English one is shown instead.
class SelfCheckPage extends StatefulWidget {
  const SelfCheckPage({super.key});

  @override
  State<SelfCheckPage> createState() => _SelfCheckPageState();
}

class _SelfCheckPageState extends State<SelfCheckPage> {
  static const List<_StepFiles> _steps = [
    _StepFiles(
      english: 'assets/images/step-1-raise-arm.html',
      telugu: 'assets/images/step-1-raise-arm-telugu.html',
    ),
    _StepFiles(
      english: 'assets/images/step-2-small-circles.html',
      telugu: 'assets/images/step-2-small-circles-telugu.html',
    ),
    _StepFiles(
      english: 'assets/images/step-3-strips.html',
      telugu: 'assets/images/step-3-strips-telugu.html',
    ),
    _StepFiles(
      english: 'assets/images/step-4-switch-sides.html',
      telugu: 'assets/images/step-4-switch-sides-telugu.html',
    ),
  ];

  int _step = 0;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final step = _steps[_step];

    // Reading the locale here also rebuilds this page when the language is
    // switched, so the matching file is shown straight away.
    final isTelugu = Localizations.localeOf(context).languageCode == 'te';
    final assetPath = isTelugu ? step.telugu : step.english;

    // The most the animation box may grow to; it shrinks to fit the
    // animation once that has loaded.
    final animationHeight =
        (MediaQuery.sizeOf(context).height * 0.8).clamp(400.0, 720.0).toDouble();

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
                    l10n.selfCheckHeaderTitle,
                    style: TextStyle(
                      fontSize: r.font(24),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: r.font(12)),
                Text(
                  l10n.selfCheckSubtitle,
                  style: TextStyle(
                    fontSize: r.font(14),
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    color: AppColors.textDark,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: r.font(20)),
                AnimationControls(
                  hasPrevious: _step > 0,
                  hasNext: _step < _steps.length - 1,
                  // Each step's animation already has its own Pause button.
                  showPause: false,
                  onPrevious: () => setState(() => _step--),
                  onNext: () => setState(() => _step++),
                ),
                SizedBox(height: r.font(12)),
                HtmlAnimationView(
                  assetPath: assetPath,
                  fallbackAssetPath: step.english,
                  height: animationHeight,
                  fitContentHeight: true,
                ),
                SizedBox(height: r.font(20)),
                Text(
                  l10n.selfCheckFootNote1,
                  style: TextStyle(
                    fontSize: r.font(13),
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: r.font(14)),
                Text(
                  l10n.selfCheckFootNote2,
                  style: TextStyle(
                    fontSize: r.font(13),
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                    height: 1.4,
                  ),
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

/// The English and Telugu animation files of one step.
class _StepFiles {
  final String english;
  final String telugu;

  const _StepFiles({required this.english, required this.telugu});
}
