import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import 'html_animation_view.dart';

/// A small row of buttons for an [HtmlAnimationView] that a page steps
/// through one item at a time: Previous, Pause (which becomes Play while the
/// animation is paused) and Next. Previous is disabled on the first item and
/// Next on the last.
///
/// Pause can be left out with [showPause] false — for animations that
/// already carry their own Pause button, so it doesn't appear twice. When
/// it's shown, the page must pass the [animation] controller it gave the view.
class AnimationControls extends StatelessWidget {
  final bool hasPrevious;
  final bool hasNext;
  final bool showPause;
  final HtmlAnimationController? animation;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const AnimationControls({
    super.key,
    required this.hasPrevious,
    required this.hasNext,
    required this.onPrevious,
    required this.onNext,
    this.showPause = true,
    this.animation,
  }) : assert(!showPause || animation != null,
            'showPause needs the animation controller');

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    // Wrap, so the buttons drop onto a second line instead of overflowing on
    // a narrow screen or with longer Telugu labels.
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: r.font(10),
      runSpacing: r.font(8),
      children: [
        _ControlButton(
          label: l10n.previousButton,
          onPressed: hasPrevious ? onPrevious : null,
        ),
        if (showPause)
          ValueListenableBuilder<bool>(
            valueListenable: animation!.isPaused,
            builder: (context, paused, _) => _ControlButton(
              label: paused ? l10n.playButton : l10n.pauseButton,
              onPressed: paused ? animation!.play : animation!.pause,
            ),
          ),
        _ControlButton(
          label: l10n.nextButton,
          onPressed: hasNext ? onNext : null,
        ),
      ],
    );
  }
}

/// One small outlined, rounded control button.
class _ControlButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const _ControlButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final enabled = onPressed != null;

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.darkPink,
        minimumSize: Size(0, r.font(36)),
        padding: EdgeInsets.symmetric(
          horizontal: r.font(18),
          vertical: r.font(6),
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        side: BorderSide(
          color: enabled ? AppColors.darkPink : AppColors.hintGrey,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(
        label,
        maxLines: 1,
        style: TextStyle(fontSize: r.font(13), fontWeight: FontWeight.w600),
      ),
    );
  }
}
