import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../models/help_content.dart';
import '../widgets/app_background.dart';
import '../widgets/pinkpath_card.dart';

/// Help section — a short guidance paragraph, a translate toggle, and
/// resource boxes (government hospitals, SLCF contact) that currently
/// show a "coming soon" placeholder until real content is added.
class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final sections = helpSections(l10n);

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
                    l10n.helpTitle,
                    style: TextStyle(
                      fontSize: r.font(24),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: r.font(16)),
                Text(
                  l10n.helpBody,
                  style: TextStyle(
                    fontSize: r.font(14),
                    color: AppColors.textDark,
                    height: 1.5,
                  ),
                ),
                SizedBox(height: r.font(20)),
                for (int i = 0; i < sections.length; i++) ...[
                  _HelpSectionCard(section: sections[i], fontSize: r.font(14)),
                  if (i != sections.length - 1) SizedBox(height: r.font(18)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One resource box (e.g. "Government hospitals:"). Shows the item list
/// if populated, otherwise a "coming soon" placeholder.
class _HelpSectionCard extends StatelessWidget {
  final HelpResourceSection section;
  final double fontSize;

  const _HelpSectionCard({required this.section, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    return PinkPathCard(
      color: AppColors.lightPinkBg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (section.subtitle != null) ...[
            Text(
              section.subtitle!,
              style: TextStyle(fontSize: fontSize, color: AppColors.textDark),
            ),
            SizedBox(height: r.font(8)),
          ],
          Text(
            section.title,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: r.font(10)),
          if (section.items.isEmpty)
            Text(
              l10n.helpDetailsComingSoon,
              style: TextStyle(
                fontSize: fontSize,
                fontStyle: FontStyle.italic,
                color: AppColors.hintGrey,
              ),
            )
          else
            for (final item in section.items)
              Padding(
                padding: EdgeInsets.only(bottom: r.font(4)),
                child: Text(
                  '• $item',
                  style: TextStyle(
                    fontSize: fontSize,
                    color: AppColors.textDark,
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
