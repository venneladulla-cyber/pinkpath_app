import '../l10n/generated/app_localizations.dart';

/// A single resource box on the Help page (e.g. "Contact SLCF") — a
/// heading, an optional lead-in question, and a list of entries. A box
/// with no `items` shows a "coming soon" placeholder instead.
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

/// The Stargazer Lily Cancer Foundation's contact email, shown under
/// "Contact SLCF". An address isn't translated, so it isn't in the .arb files.
const String slcfEmail = 'stargazerlily.cancerfoundation@gmail.com';

/// The resource boxes shown below the Help page intro.
List<HelpResourceSection> helpSections(AppLocalizations l10n) => [
      HelpResourceSection(
        subtitle: l10n.helpSection2Subtitle,
        title: l10n.helpSection2Title,
        items: const [slcfEmail],
      ),
    ];
