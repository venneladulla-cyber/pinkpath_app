import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../services/auth_service.dart';
import '../../widgets/confirm_logout_dialog.dart';
import '../../theme/app_colors.dart';
import '../../theme/responsive.dart';
import '../theme/volunteer_tab.dart';
import '../models/volunteer_section.dart';
import '../../widgets/app_background.dart';
import '../../widgets/pinkpath_card.dart';
import '../../widgets/early_detection_points.dart';
import '../widgets/volunteer_header.dart';
import '../widgets/volunteer_bottom_nav.dart';
import '../helper/resources_bottom_nav.dart';
import '../helper/sessions_bottom_nav.dart';
import 'resources_page.dart';
import 'sessions_page.dart';
import 'volunteer_page.dart';
import '../../screens/splash_page.dart';

/// Landing screen shown after a Volunteer Mode login / sign up.
/// Has its own nav (Home / Sessions / Resources / Volunteer, via
/// [VolunteerTab]) distinct from User Mode's [AppTab] — kept separate
/// so the two flows can evolve independently.
///
/// The icon tab row ([VolunteerBottomNav]) at the top, right under the
/// header, is the only way to switch between the 4 main tabs. Sessions
/// and Resources each have their own sub-nav at the very bottom of the
/// screen ([SessionsBottomNav]/[ResourcesBottomNav]), same pattern as
/// [HomePage]'s Learn/Health; Home and Volunteer have no bottom bar.
class VolunteerHomePage extends StatefulWidget {
  const VolunteerHomePage({super.key});

  @override
  State<VolunteerHomePage> createState() => _VolunteerHomePageState();
}

class _VolunteerHomePageState extends State<VolunteerHomePage> {
  VolunteerTab _selectedTab = VolunteerTab.home;

  /// Which Sessions sub-section is showing (0 = Checklist, 1 =
  /// Pre-Quiz, 2 = Post-Quiz, 3 = Logging). Lives here, not in
  /// [SessionsPage], because the bottom nav that controls it lives in
  /// this Scaffold.
  int _sessionsSubTabIndex = 0;

  /// Which Resources sub-section is showing (0 = Myth vs Facts, 1 =
  /// Questions). Same reasoning as [_sessionsSubTabIndex].
  int _resourcesSubTabIndex = 0;

  void _onTabSelected(VolunteerTab tab) =>
      setState(() => _selectedTab = tab);

  void _onSessionsSubTabSelected(int index) =>
      setState(() => _sessionsSubTabIndex = index);

  void _onResourcesSubTabSelected(int index) =>
      setState(() => _resourcesSubTabIndex = index);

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
      case VolunteerTab.home:
        return const _VolunteerHomeContent();
      case VolunteerTab.sessions:
        return SessionsPage(selectedIndex: _sessionsSubTabIndex);
      case VolunteerTab.resources:
        return ResourcesPage(selectedIndex: _resourcesSubTabIndex);
      case VolunteerTab.volunteer:
        return const VolunteerPage();
    }
  }

  /// The tab-specific bottom bar for the currently active tab, or null
  /// for tabs that don't have one.
  Widget? _buildBottomBar() {
    switch (_selectedTab) {
      case VolunteerTab.sessions:
        return SessionsBottomNav(
          selectedIndex: _sessionsSubTabIndex,
          onSelected: _onSessionsSubTabSelected,
        );
      case VolunteerTab.resources:
        return ResourcesBottomNav(
          selectedIndex: _resourcesSubTabIndex,
          onSelected: _onResourcesSubTabSelected,
        );
      case VolunteerTab.home:
      case VolunteerTab.volunteer:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomBar = _buildBottomBar();

    return Scaffold(
      body: Column(
        children: [
          VolunteerHeader(onSignOut: _signOut),
          // Icon tab row now at the top, right under the header.
          VolunteerBottomNav(
            selectedTab: _selectedTab,
            onTabSelected: _onTabSelected,
          ),
          Expanded(child: _buildBody()),
        ],
      ),
      // Only shown while Resources is active; every other tab has no
      // bottom bar at all. Wrapped in SafeArea(top: false) since
      // ResourcesBottomNav is a plain Container, not a
      // BottomNavigationBar — it won't avoid the system gesture/home
      // indicator area on its own.
      bottomNavigationBar:
          bottomBar == null ? null : SafeArea(top: false, child: bottomBar),
    );
  }
}

/// The Volunteer "Home" tab body: the three sections from the
/// reference design, each a title above a content card.
class _VolunteerHomeContent extends StatelessWidget {
  const _VolunteerHomeContent();

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final sections = volunteerSections(l10n);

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
                for (int i = 0; i < sections.length; i++) ...[
                  _buildSection(sections[i], i, r),
                  SizedBox(height: r.font(24)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection(VolunteerSection section, int index, Responsive r) {
    // "Why Early Detection Matters" (index 1) has the awareness box
    // above the early-detection points.
    if (index == 1) {
      return _SectionWithGraphic(section: section, r: r);
    }
    return _PlainSection(section: section, r: r);
  }
}

/// Title + single content card layout (used for "What is Breast
/// Cancer?").
class _PlainSection extends StatelessWidget {
  final VolunteerSection section;
  final Responsive r;

  const _PlainSection({required this.section, required this.r});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Text(
            section.title,
            style: TextStyle(
              fontSize: r.font(17),
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
        ),
        SizedBox(height: r.font(12)),
        PinkPathCard(
          // A card with real copy fits snugly around it (no blank space
          // underneath); only an empty "coming soon" card keeps a
          // minimum height so it doesn't collapse.
          child: section.body.isEmpty
              ? ConstrainedBox(
                  constraints: BoxConstraints(minHeight: r.font(140)),
                  child: _SectionBody(section: section, fontSize: r.font(13)),
                )
              : _SectionBody(section: section, fontSize: r.font(13)),
        ),
      ],
    );
  }
}

/// Title, then the "Did you know?" awareness box, then a card with the
/// early-detection points (used for "Why Early Detection Matters").
/// Stacked rather than side by side, because the points are too long
/// for a half-width column.
class _SectionWithGraphic extends StatelessWidget {
  final VolunteerSection section;
  final Responsive r;

  const _SectionWithGraphic({required this.section, required this.r});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Text(
            section.title,
            style: TextStyle(
              fontSize: r.font(17),
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
        ),
        SizedBox(height: r.font(12)),
        _AwarenessGraphicPlaceholder(r: r),
        SizedBox(height: r.font(12)),
        PinkPathCard(
          child: EarlyDetectionPoints(fontSize: r.font(13)),
        ),
      ],
    );
  }
}

/// Body of a section card: real copy if present, otherwise a
/// "coming soon" placeholder (matching the Help page's pattern).
class _SectionBody extends StatelessWidget {
  final VolunteerSection section;
  final double fontSize;

  const _SectionBody({required this.section, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (section.body.isEmpty) {
      return Center(
        child: Text(
          l10n.volunteerContentComingSoon,
          style: TextStyle(
            fontSize: fontSize,
            fontStyle: FontStyle.italic,
            color: AppColors.hintGrey,
          ),
        ),
      );
    }
    return Text(
      section.body,
      style: TextStyle(
        fontSize: fontSize,
        color: AppColors.textDark,
        height: 1.4,
      ),
    );
  }
}

/// The "Did You Know?" awareness box — real text (so it's translatable
/// and searchable/selectable) plus the small circular awareness logo
/// underneath (assets/images/awareness_circle.png). Reuses
/// [homeCard2StatTitle] for the "DID YOU KNOW?" header, since it's the
/// exact same phrase already used on the Home tab's stat card.
class _AwarenessGraphicPlaceholder extends StatelessWidget {
  final Responsive r;

  const _AwarenessGraphicPlaceholder({required this.r});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkPink,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.all(r.font(10)),
      alignment: Alignment.centerLeft,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.homeCard2StatTitle,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: r.font(13),
            ),
          ),
          SizedBox(height: r.font(6)),
          Text(
            l10n.volunteerAwarenessStatBody,
            style: TextStyle(
              color: Colors.white,
              fontSize: r.font(11),
              height: 1.3,
            ),
          ),
          SizedBox(height: r.font(8)),
          Center(
            child: Image.asset(
              'assets/images/awareness_circle.png',
              height: r.font(40),
            ),
          ),
        ],
      ),
    );
  }
}
