import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../models/self_check_step.dart';
import '../widgets/app_background.dart';
import '../widgets/pinkpath_card.dart';

/// Self-check section — a guided monthly self-exam: numbered steps
/// with a video slot and an optional checkpoint quiz each, followed by
/// guidance notes.
class SelfCheckPage extends StatelessWidget {
  const SelfCheckPage({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final steps = selfCheckSteps(l10n);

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
                Center(
                  child: Text(
                    l10n.selfCheckHeaderTitle,
                    style: TextStyle(
                      fontSize: r.font(24),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: r.font(12)),
                Text(
                  l10n.selfCheckSubtitle,
                  style: TextStyle(
                    fontSize: r.font(14),
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    color: AppColors.textDark,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: r.font(20)),
                for (final step in steps) ...[
                  _SelfCheckStepCard(step: step, fontSize: r.font(14)),
                  SizedBox(height: r.font(20)),
                ],
                Text(
                  l10n.selfCheckFootNote1,
                  style: TextStyle(
                    fontSize: r.font(13),
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: r.font(14)),
                Text(
                  l10n.selfCheckFootNote2,
                  style: TextStyle(
                    fontSize: r.font(13),
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: r.font(16)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One numbered step: "N." beside a video-slot card, with an optional
/// checkpoint quiz card underneath.
class _SelfCheckStepCard extends StatelessWidget {
  final SelfCheckStep step;
  final double fontSize;

  const _SelfCheckStepCard({required this.step, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${step.stepNumber}.',
              style: TextStyle(
                fontSize: r.font(18),
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            SizedBox(width: r.font(10)),
            Expanded(
              child: PinkPathCard(
                color: AppColors.lightPinkBg,
                child: Text(
                  step.videoDescription,
                  style: TextStyle(
                    fontSize: fontSize,
                    color: AppColors.textDark,
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
        if (step.checkpoint != null) ...[
          SizedBox(height: r.font(12)),
          Padding(
            padding: EdgeInsets.only(left: r.font(28)),
            child: _CheckpointQuiz(
              stepNumber: step.stepNumber,
              checkpoint: step.checkpoint!,
              fontSize: fontSize,
            ),
          ),
        ],
      ],
    );
  }
}

/// The pink checkpoint-question card: a prompt, tappable options, and
/// a correct/wrong result once one is selected.
///
/// Still a [StatefulWidget] — `_selectedIndex` is genuine UI interaction
/// state (which option the user tapped), unrelated to which language
/// is active, so it keeps its own state exactly as before.
class _CheckpointQuiz extends StatefulWidget {
  final int stepNumber;
  final CheckpointQuestion checkpoint;
  final double fontSize;

  const _CheckpointQuiz({
    required this.stepNumber,
    required this.checkpoint,
    required this.fontSize,
  });

  @override
  State<_CheckpointQuiz> createState() => _CheckpointQuizState();
}

class _CheckpointQuizState extends State<_CheckpointQuiz> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final checkpoint = widget.checkpoint;
    final isCorrect =
        _selectedIndex != null && _selectedIndex == checkpoint.correctIndex;

    return PinkPathCard(
      color: const Color(0xFFF3A9D6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.selfCheckCheckpointLabel(widget.stepNumber),
            style: TextStyle(
              fontSize: widget.fontSize,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: r.font(10)),
          Text(
            checkpoint.prompt,
            style: TextStyle(
              fontSize: widget.fontSize,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: r.font(8)),
          for (int i = 0; i < checkpoint.options.length; i++)
            InkWell(
              onTap: () => setState(() => _selectedIndex = i),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: r.font(4)),
                child: Row(
                  children: [
                    Icon(
                      _selectedIndex == i
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                      size: r.font(18),
                      color: AppColors.textDark,
                    ),
                    SizedBox(width: r.font(8)),
                    Expanded(
                      child: Text(
                        checkpoint.options[i],
                        style: TextStyle(
                          fontSize: widget.fontSize,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (_selectedIndex != null) ...[
            SizedBox(height: r.font(8)),
            Text(
              isCorrect ? l10n.selfCheckQuizCorrect : l10n.selfCheckQuizWrong,
              style: TextStyle(
                fontSize: widget.fontSize,
                fontWeight: FontWeight.bold,
                color: isCorrect ? AppColors.factGreen : AppColors.mythRed,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
