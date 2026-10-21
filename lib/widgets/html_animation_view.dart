import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';

/// Shows an HTML file that is bundled with the app (an animation, say) in
/// a rounded box of the given [height].
///
/// [assetPath] is the file's path as listed in pubspec.yaml, for example
/// `assets/images/healthy-lifestyle-english.html`. If that file
/// pulls in other local files (images, scripts, styles), keep them in
/// the same folder so their relative links still work.
///
/// A spinner shows while the page loads, and a short message replaces
/// the box if the file can't be loaded at all.
class HtmlAnimationView extends StatefulWidget {
  final String assetPath;
  final double height;

  const HtmlAnimationView({
    super.key,
    required this.assetPath,
    required this.height,
  });

  @override
  State<HtmlAnimationView> createState() => _HtmlAnimationViewState();
}

class _HtmlAnimationViewState extends State<HtmlAnimationView> {
  late final WebViewController _controller;
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      // Animations are driven by JavaScript/CSS, so scripts must be allowed.
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) setState(() => _loading = false);
          },
          onWebResourceError: (error) {
            // A missing font or image inside the page isn't fatal — only
            // react when the page itself couldn't load.
            if (error.isForMainFrame == false) return;
            if (mounted) {
              setState(() {
                _loading = false;
                _failed = true;
              });
            }
          },
        ),
      )
      ..loadFlutterAsset(widget.assetPath);
  }

  @override
  void didUpdateWidget(HtmlAnimationView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A different file was asked for (the app language changed while this
    // page was open): load it into the same web view.
    if (oldWidget.assetPath != widget.assetPath) {
      _loading = true;
      _failed = false;
      _controller.loadFlutterAsset(widget.assetPath);
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: double.infinity,
        height: widget.height,
        child: Stack(
          children: [
            Positioned.fill(child: Container(color: Colors.white)),
            if (!_failed)
              Positioned.fill(child: WebViewWidget(controller: _controller)),
            if (_loading) const Center(child: CircularProgressIndicator()),
            if (_failed)
              Center(
                child: Padding(
                  padding: EdgeInsets.all(r.font(16)),
                  child: Text(
                    l10n.animationLoadFailed,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: r.font(14),
                      fontStyle: FontStyle.italic,
                      color: AppColors.hintGrey,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
