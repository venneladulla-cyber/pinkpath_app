import 'package:firebase_core/firebase_core.dart' show FirebaseException;
import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/responsive.dart';
import '../../widgets/app_background.dart';
import '../../widgets/pinkpath_card.dart';
import '../models/session_quiz_question.dart';
import '../services/quiz_service.dart';

/// Admin-only form for adding a new quiz question, or editing an
/// existing one ([question] non-null). Each piece of text has an
/// English and a Telugu field — only one of the two has to be filled
/// in; the quiz falls back to whichever exists. Saving writes straight
/// to Firestore.
///
/// This page doesn't check for admin itself — it's only reachable from
/// buttons that are shown to admins, and Firestore rules reject writes
/// from anyone else.
class SessionQuizQuestionEditorPage extends StatefulWidget {
  final String quizId;
  final SessionQuizQuestion? question;

  const SessionQuizQuestionEditorPage({
    super.key,
    required this.quizId,
    this.question,
  });

  @override
  State<SessionQuizQuestionEditorPage> createState() =>
      _SessionQuizQuestionEditorPageState();
}

/// The two text controllers (English + Telugu) behind one answer option.
class _OptionFields {
  final TextEditingController en;
  final TextEditingController te;

  _OptionFields({String en = '', String te = ''})
      : en = TextEditingController(text: en),
        te = TextEditingController(text: te);

  void dispose() {
    en.dispose();
    te.dispose();
  }
}

class _SessionQuizQuestionEditorPageState
    extends State<SessionQuizQuestionEditorPage> {
  static const int _minOptions = 2;
  static const int _maxOptions = 6;

  late final TextEditingController _promptEn;
  late final TextEditingController _promptTe;
  late final TextEditingController _nameController;
  final List<_OptionFields> _options = [];
  int _correctIndex = 0;
  bool _saving = false;

  bool get _isEditing => widget.question != null;

  @override
  void initState() {
    super.initState();
    final q = widget.question;
    _promptEn = TextEditingController(text: q?.prompt.en ?? '');
    _promptTe = TextEditingController(text: q?.prompt.te ?? '');
    // When editing, this shows the existing ID (read-only).
    _nameController = TextEditingController(text: q?.id ?? '');
    if (q != null && q.options.isNotEmpty) {
      for (final option in q.options) {
        _options.add(_OptionFields(en: option.en, te: option.te));
      }
      _correctIndex = q.correctIndex.clamp(0, q.options.length - 1).toInt();
    } else {
      for (int i = 0; i < _minOptions; i++) {
        _options.add(_OptionFields());
      }
    }
  }

  @override
  void dispose() {
    _promptEn.dispose();
    _promptTe.dispose();
    _nameController.dispose();
    for (final option in _options) {
      option.dispose();
    }
    super.dispose();
  }

  void _addOption() {
    if (_options.length >= _maxOptions) return;
    setState(() => _options.add(_OptionFields()));
  }

  void _removeOption(int index) {
    if (_options.length <= _minOptions) return;
    late final _OptionFields removed;
    setState(() {
      removed = _options.removeAt(index);
      if (index < _correctIndex) {
        _correctIndex -= 1;
      } else if (index == _correctIndex) {
        _correctIndex = 0;
      }
    });
    // Disposed after the frame so the removed row's TextFields have
    // finished detaching from these controllers first.
    WidgetsBinding.instance.addPostFrameCallback((_) => removed.dispose());
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  /// Returns an error message, or null if the form is fine to save.
  String? _validate(AppLocalizations l10n) {
    // A name is optional, but if one was typed it has to leave
    // something usable once cleaned up into an ID.
    if (!_isEditing &&
        _nameController.text.trim().isNotEmpty &&
        QuizService.nameToId(_nameController.text).isEmpty) {
      return l10n.quizNameInvalid;
    }
    final prompt = LocalizedText(en: _promptEn.text, te: _promptTe.text);
    if (prompt.isEmpty) return l10n.quizValidationPrompt;
    final options = _options
        .map((o) => LocalizedText(en: o.en.text, te: o.te.text))
        .toList();
    if (options.length < _minOptions || options.any((o) => o.isEmpty)) {
      return l10n.quizValidationOptions;
    }
    return null;
  }

  Future<void> _save() async {
    if (_saving) return;
    final l10n = AppLocalizations.of(context);

    final error = _validate(l10n);
    if (error != null) {
      _snack(error);
      return;
    }

    final question = SessionQuizQuestion(
      id: widget.question?.id,
      prompt: LocalizedText(en: _promptEn.text, te: _promptTe.text),
      options: _options
          .map((o) => LocalizedText(en: o.en.text, te: o.te.text))
          .toList(),
      correctIndex: _correctIndex,
      order: widget.question?.order ?? 0,
    );

    setState(() => _saving = true);
    try {
      if (question.id == null) {
        await QuizService.addQuestion(
          widget.quizId,
          question,
          name: _nameController.text,
        );
      } else {
        await QuizService.updateQuestion(widget.quizId, question);
      }
      if (!mounted) return;
      Navigator.of(context).pop();
    } on QuestionNameTakenException {
      if (!mounted) return;
      _snack(l10n.quizNameTaken);
      setState(() => _saving = false);
    } on FirebaseException catch (e) {
      debugPrint('Saving quiz question failed: ${e.code} — $e');
      if (!mounted) return;
      _snack(
        e.code == 'permission-denied'
            ? l10n.quizPermissionDeniedError
            : l10n.quizSaveFailed,
      );
      setState(() => _saving = false);
    } catch (e) {
      debugPrint('Saving quiz question failed: $e');
      if (!mounted) return;
      _snack(l10n.quizSaveFailed);
      setState(() => _saving = false);
    }
  }

  InputDecoration _decoration(String label) {
    return InputDecoration(
      isDense: true,
      labelText: label,
      filled: true,
      fillColor: AppColors.cardWhite,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? l10n.editQuestionLabel : l10n.addQuestionLabel),
        backgroundColor: AppColors.primaryDark,
        foregroundColor: Colors.white,
      ),
      body: AppBackground(
        child: SafeArea(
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
                    TextField(
                      controller: _nameController,
                      enabled: !_saving && !_isEditing,
                      decoration: _decoration(l10n.questionNameLabel),
                    ),
                    SizedBox(height: r.font(4)),
                    Text(
                      l10n.questionNameHint,
                      style: TextStyle(
                        fontSize: r.font(12),
                        fontStyle: FontStyle.italic,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: r.font(16)),
                    TextField(
                      controller: _promptEn,
                      enabled: !_saving,
                      minLines: 2,
                      maxLines: 4,
                      decoration: _decoration(l10n.questionEnglishLabel),
                    ),
                    SizedBox(height: r.font(12)),
                    TextField(
                      controller: _promptTe,
                      enabled: !_saving,
                      minLines: 2,
                      maxLines: 4,
                      decoration: _decoration(l10n.questionTeluguLabel),
                    ),
                    SizedBox(height: r.font(16)),
                    Text(
                      l10n.correctAnswerHint,
                      style: TextStyle(
                        fontSize: r.font(12),
                        fontStyle: FontStyle.italic,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: r.font(8)),
                    for (int i = 0; i < _options.length; i++) ...[
                      KeyedSubtree(
                        key: ObjectKey(_options[i]),
                        child: PinkPathCard(
                          color: AppColors.lightPinkBg,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  InkWell(
                                    onTap: _saving
                                        ? null
                                        : () => setState(() => _correctIndex = i),
                                    child: Icon(
                                      _correctIndex == i
                                          ? Icons.radio_button_checked
                                          : Icons.radio_button_off,
                                      color: AppColors.darkPink,
                                      size: r.font(22),
                                    ),
                                  ),
                                  SizedBox(width: r.font(8)),
                                  Expanded(
                                    child: Text(
                                      l10n.optionNumberLabel(i + 1),
                                      style: TextStyle(
                                        fontSize: r.font(14),
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.textDark,
                                      ),
                                    ),
                                  ),
                                  if (_options.length > _minOptions)
                                    IconButton(
                                      tooltip: l10n.removeOptionTooltip,
                                      icon: Icon(
                                        Icons.close,
                                        color: AppColors.mythRed,
                                        size: r.font(20),
                                      ),
                                      onPressed:
                                          _saving ? null : () => _removeOption(i),
                                    ),
                                ],
                              ),
                              SizedBox(height: r.font(8)),
                              TextField(
                                controller: _options[i].en,
                                enabled: !_saving,
                                decoration: _decoration(l10n.optionEnglishLabel),
                              ),
                              SizedBox(height: r.font(8)),
                              TextField(
                                controller: _options[i].te,
                                enabled: !_saving,
                                decoration: _decoration(l10n.optionTeluguLabel),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: r.font(12)),
                    ],
                    if (_options.length < _maxOptions)
                      Center(
                        child: TextButton.icon(
                          onPressed: _saving ? null : _addOption,
                          icon: const Icon(Icons.add),
                          label: Text(l10n.addOptionButton),
                        ),
                      ),
                    SizedBox(height: r.font(16)),
                    SizedBox(
                      height: r.font(48),
                      child: ElevatedButton(
                        onPressed: _saving ? null : _save,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryPink,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: _saving
                            ? SizedBox(
                                width: r.font(20),
                                height: r.font(20),
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                l10n.saveButton,
                                style: TextStyle(fontSize: r.font(16)),
                              ),
                      ),
                    ),
                    SizedBox(height: r.font(24)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
