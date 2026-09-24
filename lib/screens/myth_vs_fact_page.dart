import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../models/myth_fact.dart';
import '../helper/myth_fact_card.dart';
import '../widgets/app_background.dart';

/// "MYTH VS FACT CARDS" screen. Each card starts on the myth side and
/// flips to reveal the fact when tapped.
///
/// Stateless — the app's language lives in [LocaleScope] (via the
/// translate control in the shared header), not on this page, so
/// there's nothing left for this widget to track itself.
class MythVsFactPage extends StatelessWidget {
  const MythVsFactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final cards = mockMythFacts(l10n);

    return AppBackground(
      child: Column(
        children: [
          SizedBox(height: r.font(16)),
          Text(
            l10n.mythVsFactTitle,
            style: TextStyle(
              fontSize: r.font(18),
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(height: r.font(4)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: r.horizontalPadding),
            child: Text(
              l10n.mythVsFactSubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: r.font(12), color: AppColors.textDark),
            ),
          ),
          SizedBox(height: r.font(12)),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: r.maxContentWidth),
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: r.horizontalPadding,
                    vertical: 8,
                  ),
                  itemCount: cards.length,
                  separatorBuilder: (context, index) =>
                      SizedBox(height: r.font(14)),
                  itemBuilder: (context, index) {
                    return MythFactCard(data: cards[index]);
                  },
                ),
              ),
            ),
          ),
          SizedBox(height: r.font(16)),
        ],
      ),
    );
  }
}
