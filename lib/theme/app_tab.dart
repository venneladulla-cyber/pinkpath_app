import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';

/// The 5 top-level sections shown in the nav bar.
enum AppTab { home, learn, selfCheck, healthyLiving, help }

extension AppTabInfo on AppTab {
  /// The nav bar label in the app's current language.
  String label(AppLocalizations l10n) {
    switch (this) {
      case AppTab.home:
        return l10n.navHome;
      case AppTab.learn:
        return l10n.navLearn;
      case AppTab.selfCheck:
        return l10n.navSelfCheck;
      case AppTab.healthyLiving:
        return l10n.navHealthyLiving;
      case AppTab.help:
        return l10n.navHelp;
    }
  }

  IconData get icon {
    switch (this) {
      case AppTab.home:
        return Icons.home;
      case AppTab.learn:
        return Icons.menu_book_outlined;
      case AppTab.selfCheck:
        return Icons.fact_check_outlined;
      case AppTab.healthyLiving:
        return Icons.favorite_border;
      case AppTab.help:
        return Icons.help_outline;
    }
  }
}
