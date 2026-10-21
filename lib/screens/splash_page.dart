import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../l10n/locale_scope.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/app_background.dart';
import 'onboarding_page.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  /// How much of the logo image's height to show, from its middle (1.0 =
  /// all of it). Lower it to cut more of the empty space above and below the
  /// artwork; raise it if the artwork starts to get clipped.
  static const double _logoVisibleHeight = 1.2;

  /// The logo's width: 65% of the screen, kept between 220 and 320.
  static double _logoWidth(BuildContext context) =>
      (MediaQuery.sizeOf(context).width * 0.65).clamp(220.0, 320.0).toDouble();

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: r.maxContentWidth),
              child: Column(
                children: [
                  // Ribbon graphic
                  Expanded(
                    flex: 5,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Image.asset(
                        'assets/images/ribbon_graphic.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  // Logo + text content
                  Expanded(
                    flex: 6,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: r.horizontalPadding,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          // Logo (flower + PinkPath wordmark already
                          // baked into the image asset)
                          // The logo image has empty margins above and below
                          // the artwork. Showing only its middle band
                          // (_logoVisibleHeight) trims that white space, and
                          // sizing it by width (_logoWidth) makes it longer.
                          // Tune the two numbers if needed.
                          ClipRect(
                            child: Align(
                              heightFactor: _logoVisibleHeight,
                              child: Image.asset(
                                'assets/images/flower.png',
                                width: _logoWidth(context),
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                          ),
                          SizedBox(height: r.font(6)),

                          Text(
                            l10n.appTagline,
                            style: TextStyle(
                              fontSize: r.font(15),
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: r.font(28)),

                          Text(
                            l10n.knowledgeAwareness,
                            style: TextStyle(
                              fontSize: r.font(16),
                              fontWeight: FontWeight.w600,
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: r.font(4)),
                          Text(
                            l10n.strongerTogether,
                            style: TextStyle(
                              fontSize: r.font(16),
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryPink,
                            ),
                          ),
                          SizedBox(height: r.font(28)),

                          // Get Started button
                          SizedBox(
                            width: double.infinity,
                            height: r.font(54),
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const OnboardingPage(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryPink,
                                foregroundColor: AppColors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                elevation: 2,
                              ),
                              child: SizedBox(
                                width: double.infinity,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Text(
                                      l10n.getStarted,
                                      style: TextStyle(
                                        fontSize: r.font(16),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Positioned(
                                      right: 0,
                                      child: Container(
                                        width: r.font(28),
                                        height: r.font(28),
                                        decoration: const BoxDecoration(
                                          color: AppColors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.arrow_forward_ios,
                                          size: r.font(14),
                                          color: AppColors.primaryPink,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: r.font(24)),

                          // Translate button
                          Center(
                            child: ElevatedButton(
                              onPressed: () =>
                                  LocaleScope.of(context).toggleLocale(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.textDark,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: r.font(20),
                                  vertical: r.font(10),
                                ),
                              ),
                              child: Text(l10n.switchLanguage),
                            ),
                          ),
                          SizedBox(height: r.font(20)),

                          // Footer note
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.verified_user_outlined,
                                size: r.font(18),
                                color: AppColors.primaryPink.withValues(
                                  alpha: 0.7,
                                ),
                              ),
                              SizedBox(width: r.font(8)),
                              Flexible(
                                child: Text(
                                  l10n.privacyFooter,
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                    fontSize: r.font(11),
                                    color: AppColors.textDark,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: r.font(12)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
