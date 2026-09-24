import '../../l10n/generated/app_localizations.dart';

/// One content section on the Volunteer home page (e.g. "What is
/// Breast Cancer?", "Our Mission") — a title with body copy still
/// pending. `body` is left empty until real copy is ready; the page
/// shows a "coming soon" placeholder for any empty section.
class VolunteerSection {
  final String title;
  final String body;

  const VolunteerSection({required this.title, this.body = ''});
}

/// TODO: fill in `body` for each section once real copy is ready — all
/// three are currently placeholder boxes in the reference design.
List<VolunteerSection> volunteerSections(AppLocalizations l10n) => [
      VolunteerSection(title: l10n.homeCard1Title),
      VolunteerSection(title: l10n.homeCard2Title),
      VolunteerSection(title: l10n.ourMissionTitle),
    ];
