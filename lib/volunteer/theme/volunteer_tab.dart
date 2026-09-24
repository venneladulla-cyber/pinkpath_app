import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';

/// The top-level sections for Volunteer Mode's nav — distinct from
/// [AppTab], which is User Mode's tab set.
enum VolunteerTab { home, sessions, resources, volunteer }

extension VolunteerTabInfo on VolunteerTab {
  /// The nav bar label in the app's current language.
  String label(AppLocalizations l10n) {
    switch (this) {
      case VolunteerTab.home:
        return l10n.navHome;
      case VolunteerTab.sessions:
        return l10n.volNavSessions;
      case VolunteerTab.resources:
        return l10n.volNavResources;
      case VolunteerTab.volunteer:
        return l10n.volNavVolunteer;
    }
  }

  IconData get icon {
    switch (this) {
      case VolunteerTab.home:
        return Icons.home;
      case VolunteerTab.sessions:
        return Icons.event_outlined;
      case VolunteerTab.resources:
        return Icons.menu_book_outlined;
      case VolunteerTab.volunteer:
        return Icons.volunteer_activism;
    }
  }
}
