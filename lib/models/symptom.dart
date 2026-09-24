import '../l10n/generated/app_localizations.dart';

/// One breast-cancer symptom entry: a bold label followed by a short
/// description, shown in the Self-check symptoms list.
class Symptom {
  final String label;
  final String description;

  const Symptom({required this.label, required this.description});
}

/// The 8 symptoms shown around the diagram, in the same order as the
/// reference illustration. Copy lives in lib/l10n/*.arb.
List<Symptom> breastCancerSymptoms(AppLocalizations l10n) => [
      Symptom(label: l10n.symptom1Label, description: l10n.symptom1Desc),
      Symptom(label: l10n.symptom2Label, description: l10n.symptom2Desc),
      Symptom(label: l10n.symptom3Label, description: l10n.symptom3Desc),
      Symptom(label: l10n.symptom4Label, description: l10n.symptom4Desc),
      Symptom(label: l10n.symptom5Label, description: l10n.symptom5Desc),
      Symptom(label: l10n.symptom6Label, description: l10n.symptom6Desc),
      Symptom(label: l10n.symptom7Label, description: l10n.symptom7Desc),
      Symptom(label: l10n.symptom8Label, description: l10n.symptom8Desc),
    ];
