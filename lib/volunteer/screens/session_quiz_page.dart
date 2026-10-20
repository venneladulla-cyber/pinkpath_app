import 'package:firebase_core/firebase_core.dart' show FirebaseException;
import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../services/auth_service.dart';
import '../../theme/app_colors.dart';
import '../../theme/responsive.dart';
import '../../widgets/app_background.dart';
import '../../widgets/pinkpath_card.dart';
import '../models/session_quiz_question.dart';
import '../services/quiz_service.dart';
import '../widgets/quiz_question_tile.dart';
import 'session_quiz_question_editor_page.dart';

/// A Pre- or Post-Session quiz — one page serves both, told apart by
/// [quizId]. Questions are read live from Firestore, so anything an
/// admin adds or edits shows up for everyone without an app update.
///
/// Editing — adding, editing and deleting questions, and loading the
/// standard ones — is only offered when [allowEditing] is true AND the
/// signed-in user is an admin (`isAdmin: true` on their record).
/// Volunteer Mode passes `allowEditing: true`. User Mode leaves it at its
/// default of false, so User Mode only ever shows and answers the
/// questions, even for an account that happens to be marked admin.
class SessionQuizPage extends StatefulWidget {
  final String quizId;
  final String title;
  final bool allowEditing;

  const SessionQuizPage({
    super.key,
    required this.quizId,
    required this.title,
    this.allowEditing = false,
  });

  @override
  State<SessionQuizPage> createState() => _SessionQuizPageState();
}

class _SessionQuizPageState extends State<SessionQuizPage> {
  // Created once (not in build) so a rebuild doesn't tear down and
  // re-subscribe to Firestore every time.
  late final Stream<bool> _isAdminStream;
  late Stream<List<SessionQuizQuestion>> _questionsStream;
  bool _seeding = false;

  @override
  void initState() {
    super.initState();
    // Without editing, nobody is treated as admin here, so the page never
    // even looks up the user's admin flag.
    _isAdminStream =
        widget.allowEditing ? AuthService.watchIsAdmin() : Stream.value(false);
    _questionsStream = QuizService.watchQuestions(widget.quizId);
  }

  @override
  void didUpdateWidget(SessionQuizPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Switching Pre-Quiz <-> Post-Quiz reuses this same State, so the
    // stream has to follow the new quizId.
    if (oldWidget.quizId != widget.quizId) {
      _questionsStream = QuizService.watchQuestions(widget.quizId);
    }
  }

  /// Admin-only: writes the standard questions into this (empty) quiz.
  Future<void> _loadStandardQuestions() async {
    if (_seeding) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _seeding = true);
    try {
      await QuizService.seedStandardQuestions(widget.quizId);
    } on FirebaseException catch (e) {
      debugPrint('Loading standard questions failed: ${e.code} — $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.code == 'permission-denied'
                ? l10n.quizPermissionDeniedError
                : l10n.quizSaveFailed,
          ),
        ),
      );
    } catch (e) {
      debugPrint('Loading standard questions failed: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.quizSaveFailed)));
    } finally {
      if (mounted) setState(() => _seeding = false);
    }
  }

  /// Admin-only: asks for confirmation, then permanently deletes
  /// [question] from Firestore. The list updates by itself afterwards,
  /// since the page is listening to the database.
  Future<void> _confirmAndDelete(SessionQuizQuestion question) async {
    final id = question.id;
    if (id == null) return;
    final l10n = AppLocalizations.of(context);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteQuestionLabel),
        content: Text(l10n.deleteQuestionMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancelButton),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              l10n.deleteButton,
              style: TextStyle(
                color: AppColors.mythRed,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    try {
      await QuizService.deleteQuestion(widget.quizId, id);
    } on FirebaseException catch (e) {
      debugPrint('Deleting quiz question failed: ${e.code} — $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.code == 'permission-denied'
                ? l10n.quizPermissionDeniedError
                : l10n.quizDeleteFailed,
          ),
        ),
      );
    } catch (e) {
      debugPrint('Deleting quiz question failed: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.quizDeleteFailed)));
    }
  }

  void _openEditor([SessionQuizQuestion? question]) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SessionQuizQuestionEditorPage(
          quizId: widget.quizId,
          question: question,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    final languageCode = Localizations.localeOf(context).languageCode;

    return AppBackground(
      child: StreamBuilder<bool>(
        stream: _isAdminStream,
        initialData: false,
        builder: (context, adminSnapshot) {
          final isAdmin = adminSnapshot.data ?? false;

          return SingleChildScrollView(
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
                        widget.title,
                        style: TextStyle(
                          fontSize: r.font(22),
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                    ),
                    SizedBox(height: r.font(20)),
                    if (isAdmin) ...[
                      Center(
                        child: ElevatedButton.icon(
                          onPressed: () => _openEditor(),
                          icon: Icon(Icons.add, size: r.font(18)),
                          label: Text(
                            l10n.addQuestionLabel,
                            style: TextStyle(fontSize: r.font(14)),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.darkPink,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: r.font(16)),
                    ],
                    StreamBuilder<List<SessionQuizQuestion>>(
                      stream: _questionsStream,
                      builder: (context, snapshot) {
                        if (snapshot.hasError) {
                          debugPrint('Loading quiz failed: ${snapshot.error}');
                          return _CenteredMessage(text: l10n.quizLoadFailed);
                        }
                        if (!snapshot.hasData) {
                          return Padding(
                            padding: EdgeInsets.all(r.font(24)),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                        final questions = snapshot.data!;
                        if (questions.isEmpty) {
                          return Column(
                            children: [
                              _CenteredMessage(text: l10n.quizNoQuestionsYet),
                              if (isAdmin)
                                Center(
                                  child: OutlinedButton.icon(
                                    onPressed: _seeding ? null : _loadStandardQuestions,
                                    icon: _seeding
                                        ? SizedBox(
                                            width: r.font(16),
                                            height: r.font(16),
                                            child: const CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : Icon(Icons.download, size: r.font(18)),
                                    label: Text(
                                      l10n.loadStandardQuestionsButton,
                                      style: TextStyle(fontSize: r.font(14)),
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: AppColors.darkPink,
                                      side: const BorderSide(
                                        color: AppColors.darkPink,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        }
                        return Column(
                          children: [
                            for (int i = 0; i < questions.length; i++) ...[
                              PinkPathCard(
                                color: AppColors.lightPinkBg,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    if (isAdmin)
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              tooltip: l10n.editQuestionLabel,
                                              icon: Icon(
                                                Icons.edit,
                                                color: AppColors.darkPink,
                                                size: r.font(20),
                                              ),
                                              onPressed: () =>
                                                  _openEditor(questions[i]),
                                            ),
                                            IconButton(
                                              tooltip: l10n.deleteQuestionLabel,
                                              icon: Icon(
                                                Icons.delete_outline,
                                                color: AppColors.mythRed,
                                                size: r.font(20),
                                              ),
                                              onPressed: () =>
                                                  _confirmAndDelete(questions[i]),
                                            ),
                                          ],
                                        ),
                                      ),
                                    QuizQuestionTile(
                                      key: ValueKey(questions[i].id),
                                      number: i + 1,
                                      question: questions[i]
                                          .toCheckpointQuestion(languageCode),
                                      fontSize: r.font(14),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: r.font(16)),
                            ],
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CenteredMessage extends StatelessWidget {
  final String text;

  const _CenteredMessage({required this.text});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: r.font(24)),
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: r.font(14),
            fontStyle: FontStyle.italic,
            color: AppColors.hintGrey,
          ),
        ),
      ),
    );
  }
}
