import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';

/// The white/rounded/shadowed card shell reused across the Home cards,
/// SectionCard, and the myth/fact flip card faces, instead of each one
/// redefining the same BoxDecoration. Pass [color] to tint it (e.g. the
/// highlighted "Why Early Detection" card) and [height] to constrain it
/// (e.g. the flip card). [padding]/[borderRadius] default to values
/// scaled via [Responsive] — pass your own to override.
class PinkPathCard extends StatelessWidget {
  final Widget child;
  final Color? color;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final double? height;
  final Clip clipBehavior;

  const PinkPathCard({
    super.key,
    required this.child,
    this.color,
    this.padding,
    this.borderRadius,
    this.height,
    this.clipBehavior = Clip.none,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Container(
      width: double.infinity,
      height: height,
      padding: padding ?? EdgeInsets.all(r.font(16)),
      clipBehavior: clipBehavior,
      decoration: BoxDecoration(
        color: color ?? AppColors.cardWhite,
        borderRadius: BorderRadius.circular(borderRadius ?? r.font(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}
