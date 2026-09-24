import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/app_background.dart';

/// "Survivors' Stories" — Learn's 4th sub-tab. Currently 3 identical
/// placeholder story slots (an image area + a video-or-text area);
/// nothing distinguishes them yet since no real stories are written.
///
/// TODO: once real survivor stories exist, this should become a
/// data-driven list (a model + builder function, same pattern as
/// [knowledgeChecks]/[breastCancerSymptoms]) instead of 3 identical
/// placeholder cards.
class SurvivorPage extends StatelessWidget {
  const SurvivorPage({super.key});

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
                    l10n.survivorPageTitle,
                    style: TextStyle(
                      fontSize: r.font(22),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: r.font(20)),
                for (int i = 0; i < 3; i++) ...[
                  _StoryPlaceholder(r: r, l10n: l10n),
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

/// One placeholder story slot — an "Image (maybe)" box in the corner
/// of a larger area labeled "(Video or text)".
class _StoryPlaceholder extends StatelessWidget {
  final Responsive r;
  final AppLocalizations l10n;

  const _StoryPlaceholder({required this.r, required this.l10n});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: r.font(200),
      padding: EdgeInsets.all(r.font(12)),
      decoration: BoxDecoration(
        color: const Color(0xFF8C6D82),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              width: r.font(90),
              padding: EdgeInsets.symmetric(
                horizontal: r.font(12),
                vertical: r.font(8),
              ),
              decoration: BoxDecoration(
                color: AppColors.lightPinkBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                l10n.survivorImagePlaceholder,
                style: TextStyle(
                  fontSize: r.font(13),
                  color: AppColors.textDark,
                ),
              ),
            ),
          ),
          Center(
            child: Text(
              l10n.survivorBodyPlaceholder,
              style: TextStyle(
                fontSize: r.font(14),
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
