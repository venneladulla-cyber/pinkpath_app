import '../l10n/generated/app_localizations.dart';

/// A single resource box on the Help page (e.g. "Government hospitals",
/// "Contact SLCF") — a heading, an optional lead-in question, and a
/// list of entries. Leave `items` empty until real contact info/hospital
/// lists are ready — the page shows a "coming soon" placeholder for any
/// section with no items yet.
class HelpResourceSection {
  final String title;
  final String? subtitle;
  final List<String> items;

  const HelpResourceSection({
    required this.title,
    this.subtitle,
    this.items = const [],
  });
}

/// The resource boxes shown below the Help page intro. Populate `items`
/// on each as real hospital lists / SLCF contact details are ready.
List<HelpResourceSection> helpSections(AppLocalizations l10n) => [
      HelpResourceSection(title: l10n.helpSection1Title, items: const []),
      HelpResourceSection(
        subtitle: l10n.helpSection2Subtitle,
        title: l10n.helpSection2Title,
        items: const [],
      ),
    ];
