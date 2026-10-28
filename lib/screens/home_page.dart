import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../widgets/confirm_logout_dialog.dart';
import '../theme/app_tab.dart';
import '../widgets/pinkpath_header.dart';
import '../widgets/pinkpath_bottom_nav.dart';
import '../helper/learn_bottom_nav.dart';
import '../helper/health_bottom_nav.dart';
import '../helper/self_check_bottom_nav.dart';
import '../widgets/account_actions.dart';
import 'health_page.dart';
import 'help_page.dart';
import 'learn_page.dart';
import 'self_check_tab_page.dart';
import 'home_content.dart';
import 'splash_page.dart';

/// Screen 4 — the main app "Home" page shown after a User Mode
/// login or sign up.
///
/// There's no generic bottom nav bar for the 5 main tabs anymore — the
/// icon row ([PinkPathBottomNav]) at the top, right under the header,
/// is the only way to switch between them. The bottom of the screen is
/// reserved for a tab-specific sub-nav instead: Learn shows
/// [LearnBottomNav], Self-check shows [SelfCheckBottomNav] and Health
/// shows [HealthBottomNav].
///
/// The Help tab has no sub-nav, so its bottom area holds
/// [AccountActions] instead: the medical disclaimer, the privacy policy
/// link and "Delete my account" (required by Google Play).
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  AppTab _selectedTab = AppTab.home;

  /// Which Learn sub-section is showing (0 = Myth vs Fact, 1 = Breast
  /// Cancer, 2 = Common Questions, 3 = Knowledge). Lives here, not in
  /// [LearnPage], because the bottom nav that controls it lives in
  /// this Scaffold, not in Learn's body.
  int _learnSubTabIndex = 0;

  /// Which Health sub-section is showing (0 = Diet Guide, 1 =
  /// Exercises, 2 = Life Style). Same reasoning as [_learnSubTabIndex].
  int _healthSubTabIndex = 0;

  /// Which Self-check sub-section is showing (0 = Self-check, 1 =
  /// Pre-Quiz, 2 = Post-Quiz). Same reasoning as [_learnSubTabIndex].
  int _selfCheckSubTabIndex = 0;

  void _onTabSelected(AppTab tab) => setState(() => _selectedTab = tab);

  void _onLearnSubTabSelected(int index) =>
      setState(() => _learnSubTabIndex = index);

  void _onHealthSubTabSelected(int index) =>
      setState(() => _healthSubTabIndex = index);

  void _onSelfCheckSubTabSelected(int index) =>
      setState(() => _selfCheckSubTabIndex = index);

  void _signOut() async {
    if (!await confirmLogout(context)) return;
    await AuthService.signOut();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const SplashPage()),
      (route) => false,
    );
  }

  Widget _buildBody() {
    switch (_selectedTab) {
      case AppTab.home:
        return const HomeContent();
      case AppTab.learn:
        return LearnPage(selectedIndex: _learnSubTabIndex);
      case AppTab.selfCheck:
        return SelfCheckTabPage(selectedIndex: _selfCheckSubTabIndex);
      case AppTab.healthyLiving:
        return HealthPage(selectedIndex: _healthSubTabIndex);
      case AppTab.help:
        return const HelpPage();
    }
  }

  /// The bottom bar for the currently active tab: a sub-nav for Learn,
  /// Self-check and Health; the account section for Help; nothing for
  /// Home.
  Widget? _buildBottomBar() {
    switch (_selectedTab) {
      case AppTab.learn:
        return LearnBottomNav(
          selectedIndex: _learnSubTabIndex,
          onSelected: _onLearnSubTabSelected,
        );
      case AppTab.selfCheck:
        return SelfCheckBottomNav(
          selectedIndex: _selfCheckSubTabIndex,
          onSelected: _onSelfCheckSubTabSelected,
        );
      case AppTab.healthyLiving:
        return HealthBottomNav(
          selectedIndex: _healthSubTabIndex,
          onSelected: _onHealthSubTabSelected,
        );
      case AppTab.help:
        // Disclaimer + Privacy policy + Delete my account.
        return const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: AccountActions(),
        );
      case AppTab.home:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomBar = _buildBottomBar();

    return Scaffold(
      body: Column(
        children: [
          PinkPathHeader(onSignOut: _signOut),
          // Icon tab row at the top, right under the header — this is
          // the only nav for switching between the 5 main tabs.
          PinkPathBottomNav(
            selectedTab: _selectedTab,
            onTabSelected: _onTabSelected,
          ),
          Expanded(child: _buildBody()),
        ],
      ),
      // Wrapped in SafeArea(top: false) since none of these bottom
      // widgets avoid the system gesture/home indicator area on their own.
      bottomNavigationBar: bottomBar == null
          ? null
          : SafeArea(top: false, child: bottomBar),
    );
  }
}