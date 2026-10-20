import 'dart:math';

import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/myth_fact.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/pinkpath_card.dart';

/// A card that starts on its "myth" (red) side and flips with a 3D
/// rotation to reveal the "fact" (green) side when tapped. Tapping again
/// flips it back. Each card manages its own flip state independently.
///
/// [height] is the card's MINIMUM height. A card whose myth or fact text
/// needs more room than that grows to fit the taller of the two sides, so
/// long facts are never cut off, and both sides always stay the same size
/// (so the card doesn't jump in height as it flips).
class MythFactCard extends StatefulWidget {
  final MythFact data;
  final double height;

  const MythFactCard({super.key, required this.data, this.height = 150});

  @override
  State<MythFactCard> createState() => _MythFactCardState();
}

class _MythFactCardState extends State<MythFactCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _showingFact = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (_showingFact) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() {
      _showingFact = !_showingFact;
    });
  }

  /// The height this card needs: the larger of the myth side and the fact
  /// side (header strip + padded text), but never less than [widget.height].
  /// The text is measured with the same style, width and text scale the
  /// card faces use, so what's measured is what gets drawn.
  double _neededHeight(
    BuildContext context,
    Responsive r,
    AppLocalizations l10n,
    double cardWidth,
  ) {
    final baseStyle = DefaultTextStyle.of(context).style;
    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);

    double measure(String text, TextStyle style, double maxWidth, TextAlign align) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: baseStyle.merge(style)),
        textDirection: direction,
        textAlign: align,
        textScaler: scaler,
      )..layout(maxWidth: maxWidth);
      return painter.height;
    }

    final bodyStyle = TextStyle(
      fontSize: r.font(13),
      fontWeight: FontWeight.w600,
    );
    final headerStyle = TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: r.font(13),
      letterSpacing: 0.5,
    );

    final bodyWidth = max(50.0, cardWidth - 2 * r.font(12));
    final bodyHeight = max(
      measure(widget.data.myth, bodyStyle, bodyWidth, TextAlign.center),
      measure(widget.data.fact, bodyStyle, bodyWidth, TextAlign.center),
    );
    final labelHeight = max(
      max(
        measure(l10n.mythLabel, headerStyle, double.infinity, TextAlign.start),
        measure(l10n.factLabel, headerStyle, double.infinity, TextAlign.start),
      ),
      r.font(14), // the icon next to the label
    );

    final headerHeight = labelHeight + 2 * r.font(6);
    final bodyPadding = 2 * r.font(12);
    const safety = 6.0; // absorbs tiny rounding differences
    return max(widget.height, headerHeight + bodyHeight + bodyPadding + safety);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final r = Responsive(context);

    return LayoutBuilder(builder: (context, constraints) {
      final height = _neededHeight(context, r, l10n, constraints.maxWidth);
      return _buildFlipCard(l10n, height);
    });
  }

  Widget _buildFlipCard(AppLocalizations l10n, double height) {
    return GestureDetector(
      onTap: _handleTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          // Controller goes 0 -> 1 across the whole flip (0 -> pi radians).
          final angle = _controller.value * pi;
          final showFrontFace = angle <= pi / 2;

          final content = showFrontFace
              ? _CardFace(
                  height: height,
                  label: l10n.mythLabel,
                  icon: Icons.close,
                  headerColor: AppColors.mythRed,
                  bodyText: widget.data.myth,
                )
              : Transform(
                  // Counter-rotate the back face so its text isn't mirrored.
                  transform: Matrix4.identity()..rotateY(pi),
                  alignment: Alignment.center,
                  child: _CardFace(
                    height: height,
                    label: l10n.factLabel,
                    icon: Icons.check,
                    headerColor: AppColors.factGreen,
                    bodyText: widget.data.fact,
                  ),
                );

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) // perspective
              ..rotateY(angle),
            child: content,
          );
        },
      ),
    );
  }
}

/// One visual face (front or back) of the flip card: a colored header
/// strip with a label/icon, and a white body with the statement text.
/// Built on [PinkPathCard] (zero padding on the shell itself — the
/// header strip needs to span edge-to-edge, so padding is applied only
/// around the body text inside).
class _CardFace extends StatelessWidget {
  final double height;
  final String label;
  final IconData icon;
  final Color headerColor;
  final String bodyText;

  const _CardFace({
    required this.height,
    required this.label,
    required this.icon,
    required this.headerColor,
    required this.bodyText,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return PinkPathCard(
      height: height,
      padding: EdgeInsets.zero,
      borderRadius: 10,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: headerColor,
            padding: EdgeInsets.symmetric(vertical: r.font(6)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: r.font(13),
                    letterSpacing: 0.5,
                  ),
                ),
                SizedBox(width: r.font(4)),
                Icon(icon, color: Colors.white, size: r.font(14)),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(r.font(12)),
              child: Center(
                child: Text(
                  bodyText,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: r.font(13),
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
