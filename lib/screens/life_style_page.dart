import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/app_background.dart';
import '../widgets/html_animation_view.dart';

/// "Life Style" — Health's 3rd sub-tab. Plays ONE bundled HTML animation,
/// chosen by the app's current language: the English file while the app
/// is in English, the Telugu file after "Translate to Telugu" is tapped
/// (and back again when it's switched back).
///
/// The two animation files live in assets/images/, which pubspec.yaml
/// already lists as an asset folder.
class LifeStylePage extends StatelessWidget {
  const LifeStylePage({super.key});

  static const String _englishAsset =
      'assets/images/healthy-lifestyle-english.html';
  static const String _teluguAsset =
      'assets/images/healthy-lifestyle-telugu.html';

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    // Reading the locale here also makes this page rebuild whenever the
    // language is switched, so the matching file is shown straight away.
    final isTelugu = Localizations.localeOf(context).languageCode == 'te';
    final assetPath = isTelugu ? _teluguAsset : _englishAsset;

    // About 60% of the screen height, kept within a sensible range.
    final animationHeight =
        (MediaQuery.sizeOf(context).height * 0.6).clamp(320.0, 560.0).toDouble();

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
                HtmlAnimationView(assetPath: assetPath, height: animationHeight),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
