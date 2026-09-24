import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../helper/section_card.dart';
import '../widgets/app_background.dart';
import '../widgets/pinkpath_card.dart';

/// The "Home" tab content — info sections shown on the main home page.
/// The header, top tab row, and bottom nav bar are all rendered by
/// [HomePage] via the shared widgets — this is just the scrollable body.
///
/// Stateless — there are exactly 3 fixed cards here (illustrated,
/// stat, plain), so unlike before there's no need for a generic
/// `Section` list/model; each card reads its own l10n keys directly.
class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final bodyFontSize = r.font(13);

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
                _IllustratedCard(
                  title: l10n.homeCard1Title,
                  body: l10n.homeCard1Body,
                  fontSize: bodyFontSize,
                ),
                SizedBox(height: r.font(18)),
                _StatCard(fontSize: bodyFontSize),
                SizedBox(height: r.font(18)),
                SectionCard(
                  title: l10n.homeCard3Title,
                  body: l10n.homeCard3Body,
                  fontSize: bodyFontSize,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Card 1 layout: title + body text, with a person illustration on the
/// right.
class _IllustratedCard extends StatelessWidget {
  final String title;
  final String body;
  final double fontSize;

  const _IllustratedCard({
    required this.title,
    required this.body,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return PinkPathCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: r.font(16),
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: r.font(6)),
                Text(
                  body,
                  style: TextStyle(
                    fontSize: fontSize,
                    color: AppColors.textDark,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: r.font(10)),
          const _PersonIllustration(),
        ],
      ),
    );
  }
}

/// Card 2 layout: title on top, then a dark "DID YOU KNOW?" stat box
/// next to a plain paragraph.
class _StatCard extends StatelessWidget {
  final double fontSize;

  const _StatCard({required this.fontSize});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    return PinkPathCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.homeCard2Title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: r.font(16),
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: r.font(12)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: r.font(130),
                padding: EdgeInsets.all(r.font(12)),
                decoration: BoxDecoration(
                  color: AppColors.darkPink,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.homeCard2StatTitle,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: r.font(11),
                        letterSpacing: 0.3,
                      ),
                    ),
                    SizedBox(height: r.font(6)),
                    Text(
                      l10n.homeCard2StatBody,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: r.font(11),
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: r.font(12)),
              Expanded(
                child: Text(
                  l10n.homeCard2SideBody,
                  style: TextStyle(
                    fontSize: fontSize,
                    color: AppColors.textDark,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The woman/person illustration next to the first card's text —
/// assets/images/person.png, clipped to a circle.
class _PersonIllustration extends StatelessWidget {
  const _PersonIllustration();

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final size = r.font(56);

    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.lightPinkBg,
        shape: BoxShape.circle,
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/person.png',
          width: size,
          height: size,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
      ),
    );
  }
}
