import 'dart:async';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';

/// Lets a page pause, resume and replay the animation shown by an
/// [HtmlAnimationView]. Create one, pass it to the view, and dispose it
/// with the page.
class HtmlAnimationController {
  _HtmlAnimationViewState? _state;

  /// True while the animation is paused. Goes back to false whenever a page
  /// (re)loads, since a freshly loaded animation plays from the start.
  final ValueNotifier<bool> isPaused = ValueNotifier<bool>(false);

  Future<void> pause() async => _state?._pause();
  Future<void> play() async => _state?._play();
  Future<void> restart() async => _state?._restart();

  void dispose() => isPaused.dispose();
}

/// Shows an HTML file that is bundled with the app (an animation, say) in
/// a rounded box of the given [height].
///
/// [assetPath] is the file's path as listed in pubspec.yaml, for example
/// `assets/images/healthy-lifestyle-english.html`. If that file pulls in
/// other local files (images, scripts, styles), keep them in the same
/// folder so their relative links still work.
///
/// If [fallbackAssetPath] is given and [assetPath] can't be loaded (say a
/// Telugu version hasn't been added yet), that file is shown instead.
///
/// A spinner shows while the page loads, and a short message replaces
/// the box if nothing can be loaded at all. Passing a different
/// [assetPath] later loads the new file in the same web view. Give it a
/// [controller] to pause, resume or replay the animation.
///
/// With [fitContentHeight], [height] becomes a maximum: once the page has
/// loaded, the box shrinks to the height of what the page actually shows, so
/// there's no empty white space under a short animation. (Until then, and
/// if the content can't be measured, the box stays [height] tall.)
class HtmlAnimationView extends StatefulWidget {
  final String assetPath;
  final String? fallbackAssetPath;
  final double height;
  final bool fitContentHeight;
  final HtmlAnimationController? controller;

  const HtmlAnimationView({
    super.key,
    required this.assetPath,
    required this.height,
    this.fallbackAssetPath,
    this.fitContentHeight = false,
    this.controller,
  });

  @override
  State<HtmlAnimationView> createState() => _HtmlAnimationViewState();
}

class _HtmlAnimationViewState extends State<HtmlAnimationView> {
  late final WebViewController _controller;
  bool _loading = true;
  bool _failed = false;
  bool _triedFallback = false;
  late String _currentPath;
  double? _contentHeight;
  Timer? _measureTimer;

  /// Finds how far down the page's visible content reaches. Containers that
  /// merely fill the whole window are ignored (they'd always report the
  /// window's height), but images, SVGs, canvases and video count even when
  /// they fill it. Returns 0 when it can't tell.
  static const String _measureJs = r'''
(function () {
  try {
    var vh = window.innerHeight || document.documentElement.clientHeight;
    var scrollY = window.pageYOffset || 0;
    var media = { IMG: 1, SVG: 1, CANVAS: 1, VIDEO: 1, IFRAME: 1 };
    var other = { BUTTON: 1, INPUT: 1, SELECT: 1, TEXTAREA: 1 };
    var maxBottom = 0;
    var all = document.body.querySelectorAll('*');
    for (var i = 0; i < all.length; i++) {
      var el = all[i];
      var cs = window.getComputedStyle(el);
      if (cs.display === 'none' || cs.visibility === 'hidden' || cs.position === 'fixed') { continue; }
      var rect = el.getBoundingClientRect();
      if (rect.height < 1 || rect.width < 1) { continue; }
      var tag = el.tagName.toUpperCase();
      var isMedia = !!media[tag];
      if (!isMedia && rect.height >= vh * 0.92) { continue; }
      var painted = isMedia || !!other[tag] || cs.backgroundImage !== 'none' ||
        (cs.backgroundColor !== 'rgba(0, 0, 0, 0)' && cs.backgroundColor !== 'transparent') ||
        parseFloat(cs.borderBottomWidth) > 0 || cs.boxShadow !== 'none';
      var hasText = false;
      for (var c = el.firstChild; c; c = c.nextSibling) {
        if (c.nodeType === 3 && c.textContent.trim().length > 0) { hasText = true; break; }
      }
      if (!painted && !hasText) { continue; }
      var bottom = rect.bottom + scrollY;
      if (bottom > maxBottom) { maxBottom = bottom; }
    }
    return Math.ceil(maxBottom);
  } catch (e) { return 0; }
})();
''';

  /// Freezes what a web page can freeze from the outside: CSS animations and
  /// transitions, Web Animations, SVG animations, audio/video, and loops that
  /// schedule themselves with requestAnimationFrame. An animation driven by
  /// setInterval/setTimeout can't be stopped this way.
  static const String _pauseJs = r'''
(function () {
  try {
    var w = window;
    if (!w.__pp) {
      w.__pp = { paused: false, queue: [], anims: [], media: [] };
      var realRaf = w.requestAnimationFrame.bind(w);
      w.requestAnimationFrame = function (cb) {
        return realRaf(function (t) {
          if (w.__pp.paused) { w.__pp.queue.push(cb); } else { cb(t); }
        });
      };
    }
    var s = w.__pp;
    if (s.paused) { return; }
    s.paused = true;
    s.anims = [];
    if (document.getAnimations) {
      document.getAnimations().forEach(function (a) {
        if (a.playState === 'running') { s.anims.push(a); a.pause(); }
      });
    }
    document.querySelectorAll('svg').forEach(function (v) {
      try { v.pauseAnimations(); } catch (e) {}
    });
    s.media = [];
    document.querySelectorAll('video,audio').forEach(function (m) {
      if (!m.paused) { s.media.push(m); m.pause(); }
    });
  } catch (e) {}
})();
''';

  /// Undoes [_pauseJs]: only what was paused is resumed, so an animation that
  /// had already finished doesn't start over.
  static const String _playJs = r'''
(function () {
  try {
    var s = window.__pp;
    if (!s || !s.paused) { return; }
    s.paused = false;
    s.anims.forEach(function (a) { try { a.play(); } catch (e) {} });
    s.anims = [];
    document.querySelectorAll('svg').forEach(function (v) {
      try { v.unpauseAnimations(); } catch (e) {}
    });
    s.media.forEach(function (m) { try { m.play(); } catch (e) {} });
    s.media = [];
    var q = s.queue; s.queue = [];
    q.forEach(function (cb) { window.requestAnimationFrame(cb); });
  } catch (e) {}
})();
''';

  @override
  void initState() {
    super.initState();
    widget.controller?._state = this;
    _currentPath = widget.assetPath;
    _controller = WebViewController()
      // Animations are driven by JavaScript/CSS, so scripts must be allowed.
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) setState(() => _loading = false);
            if (widget.fitContentHeight) _scheduleMeasure();
          },
          onWebResourceError: (error) {
            // A missing font or image inside the page isn't fatal — only
            // react when the page itself couldn't load.
            if (error.isForMainFrame == false) return;
            _handleLoadFailure();
          },
        ),
      );
    _load(widget.assetPath);
  }

  @override
  void didUpdateWidget(HtmlAnimationView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A different file was asked for (the app language or the chosen step
    // changed): load it into the same web view.
    if (oldWidget.assetPath != widget.assetPath) {
      _loading = true;
      _failed = false;
      _triedFallback = false;
      _load(widget.assetPath);
    }
  }

  @override
  void dispose() {
    _measureTimer?.cancel();
    if (widget.controller?._state == this) widget.controller?._state = null;
    super.dispose();
  }

  /// Measures shortly after the page loads, giving its layout (and any
  /// start-up animation) a moment to settle first.
  void _scheduleMeasure() {
    _measureTimer?.cancel();
    _measureTimer = Timer(const Duration(milliseconds: 600), _measureContent);
  }

  Future<void> _measureContent() async {
    try {
      final result = await _controller.runJavaScriptReturningResult(_measureJs);
      final measured = num.tryParse(result.toString().replaceAll('"', ''));
      // Ignore a failed or implausibly small reading and keep the full height.
      if (measured == null || measured < 120 || !mounted) return;
      setState(() => _contentHeight = measured.toDouble().clamp(120.0, widget.height));
    } catch (_) {}
  }

  Future<void> _load(String path) async {
    _currentPath = path;
    // A newly loaded page plays from the start, so it is no longer paused.
    widget.controller?.isPaused.value = false;
    try {
      await _controller.loadFlutterAsset(path);
    } catch (_) {
      // Some platforms report a missing asset by throwing instead of by
      // an error callback.
      _handleLoadFailure();
    }
  }

  /// The page couldn't load: try the fallback file once, otherwise give up.
  void _handleLoadFailure() {
    if (!mounted) return;
    final fallback = widget.fallbackAssetPath;
    if (fallback != null && fallback != _currentPath && !_triedFallback) {
      _triedFallback = true;
      _load(fallback);
      return;
    }
    setState(() {
      _loading = false;
      _failed = true;
    });
  }

  Future<void> _pause() async {
    try {
      await _controller.runJavaScript(_pauseJs);
      widget.controller?.isPaused.value = true;
    } catch (_) {}
  }

  Future<void> _play() async {
    try {
      await _controller.runJavaScript(_playJs);
      widget.controller?.isPaused.value = false;
    } catch (_) {}
  }

  Future<void> _restart() async {
    if (!mounted) return;
    setState(() {
      _loading = true;
      _failed = false;
    });
    await _load(_currentPath);
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final height =
        (widget.fitContentHeight ? _contentHeight : null) ?? widget.height;

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: double.infinity,
        height: height,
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
