import '../../l10n/generated/app_localizations.dart';

/// One content section on the Volunteer home page (e.g. "What is
/// Breast Cancer?") — a title with body copy. `body` may be left empty,
/// in which case the page shows a "coming soon" placeholder instead.
class VolunteerSection {
  final String title;
  final String body;

  const VolunteerSection({required this.title, this.body = ''});
}

/// The sections shown on the Volunteer home page, in order. "What is
/// Breast Cancer?" reuses the User Mode Home tab's copy (the same ARB
/// keys), so both modes always say the same thing. The second section,
/// "Why Early Detection Matters", has no `body` here because the page
/// draws it from the shared [EarlyDetectionPoints] widget instead.
List<VolunteerSection> volunteerSections(AppLocalizations l10n) => [
      VolunteerSection(title: l10n.homeCard1Title, body: l10n.homeCard1Body),
      VolunteerSection(title: l10n.homeCard2Title),
    ];
