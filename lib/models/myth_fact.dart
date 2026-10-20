import '../l10n/generated/app_localizations.dart';

/// A single myth/fact pair shown on a flip card.
class MythFact {
  final String myth;
  final String fact;

  const MythFact({required this.myth, required this.fact});
}

/// Content for the Myth vs Fact cards screen, in the app's current
/// language. Shared by User Mode (Learn tab) and Volunteer Mode
/// (Resources tab), since both show the same [MythVsFactPage]. The copy
/// itself lives in lib/l10n/*.arb — add a mythN/factN pair to every arb
/// file to add a card here.
List<MythFact> mockMythFacts(AppLocalizations l10n) => [
      MythFact(myth: l10n.myth1, fact: l10n.fact1),
      MythFact(myth: l10n.myth2, fact: l10n.fact2),
      MythFact(myth: l10n.myth3, fact: l10n.fact3),
      MythFact(myth: l10n.myth4, fact: l10n.fact4),
      MythFact(myth: l10n.myth5, fact: l10n.fact5),
      MythFact(myth: l10n.myth6, fact: l10n.fact6),
      MythFact(myth: l10n.myth7, fact: l10n.fact7),
      MythFact(myth: l10n.myth8, fact: l10n.fact8),
      MythFact(myth: l10n.myth9, fact: l10n.fact9),
      MythFact(myth: l10n.myth10, fact: l10n.fact10),
    ];
