// ignore_for_file: deprecated_member_use
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../../core/admission/document_core_admission.dart';
import '../../../core/admission/value_objects.dart';
import '../../../core/history/command_history.dart';
import '../../../models/exam_document.dart';
import '../../../models/exam_table_data.dart';
import '../../../models/question_layout_plan.dart';
import '../../../models/question_payload.dart';
import '../editor_bounds_policy.dart';
import '../element_move_command.dart';
import '../exam_management_pages.dart';
import 'matching_editor_dialog.dart';
import 'matching_editor_page.dart';
import 'question_content_view.dart';
import 'table_editor_dialog.dart';
import 'table_editor_page.dart';

/// Builds an immutable S2 command applying [nextContent] to the target question.
typedef QuestionAttachmentCommandBuilder =
    NoonDocumentCommand<List<ExamPage>> Function({
      required String nextContent,
      required String operationId,
      required Revision expectedBaseRevision,
    });

/// Determines what action the floating edit pencil triggers for a selected element.
enum ElementEditRoute { freeTransformHandles, questionAttachments, none }

/// Routes freely editable non-text objects to E1 handles, questions to the
/// lightweight attachments sheet, and blocks all other element types.
ElementEditRoute resolveElementEditRoute(String type) {
  if (isFreelyEditableElementType(type)) {
    return ElementEditRoute.freeTransformHandles;
  }
  if (type.trim().toLowerCase() == 'question') {
    return ElementEditRoute.questionAttachments;
  }
  return ElementEditRoute.none;
}

/// Replaces an existing attachment inside [payload] while keeping its ID,
/// slot, and order unchanged.
QuestionPayload replaceAttachmentInPayload(
  QuestionPayload payload,
  String attachmentId,
  QuestionAttachment replacement,
) {
  if (replacement.id != attachmentId) {
    throw ArgumentError('Replacement attachment must keep the same ID.');
  }
  var found = false;
  final nextSlots = <QuestionAttachmentSlot, List<QuestionAttachment>>{};
  for (final slot in QuestionAttachmentSlot.values) {
    nextSlots[slot] = [
      for (final item in payload.slots[slot]!)
        if (item.id == attachmentId)
          () {
            found = true;
            return replacement;
          }()
        else
          item,
    ];
  }
  if (!found) {
    throw ArgumentError('Attachment ID not found: $attachmentId');
  }
  return QuestionPayload(text: payload.text, slots: nextSlots);
}

/// Serializes [payload] back to raw plain text when no attachments remain,
/// avoiding unnecessary `__noon_question_payload__` wrappers.
String serializeQuestionAfterAttachmentChange(QuestionPayload payload) {
  final hasAnyAttachment = payload.slots.values.any(
    (items) => items.isNotEmpty,
  );
  if (!hasAnyAttachment) return payload.text;
  return payload.encode();
}

/// Human-readable Arabic label for each question attachment slot.
String questionSlotLabel(QuestionAttachmentSlot slot) => switch (slot) {
  QuestionAttachmentSlot.top => 'أعلى',
  QuestionAttachmentSlot.right => 'يمين',
  QuestionAttachmentSlot.left => 'يسار',
  QuestionAttachmentSlot.bottom => 'أسفل',
};

ExamElement? _findElementById(List<ExamPage> pages, String elementId) {
  for (final page in pages) {
    for (final element in page.elements) {
      if (element.id == elementId) return element;
    }
  }
  return null;
}

String _pagesDigestForAttachments(List<ExamPage> pages) {
  Object? canonicalize(Object? value) {
    if (value is double && !value.isFinite) {
      if (value.isNaN) return 'NaN';
      return value.isNegative ? '-Infinity' : 'Infinity';
    }
    if (value is Map) {
      return <String, Object?>{
        for (final entry in value.entries)
          entry.key.toString(): canonicalize(entry.value),
      };
    }
    if (value is Iterable) {
      return value.map(canonicalize).toList(growable: false);
    }
    return value;
  }

  return jsonEncode(
    pages.map((page) => canonicalize(page.toMap())).toList(growable: false),
  );
}

NoonDocumentCommand<List<ExamPage>> _buildDefaultContentCommand({
  required DocumentId documentId,
  required String elementId,
  required String previousContent,
  required String nextContent,
  required String operationId,
  required Revision expectedBaseRevision,
}) {
  List<ExamPage> replaceContent(List<ExamPage> current, String content) {
    if (!validateQuestionContentForAdmission(content)) {
      throw StateError('محتوى السؤال غير صالح للاعتماد.');
    }
    var found = false;
    final nextPages = [
      for (final page in current)
        ExamPage(
          id: page.id,
          width: page.width,
          height: page.height,
          isImportedPdf: page.isImportedPdf,
          elements: [
            for (final element in page.elements)
              if (element.id == elementId)
                () {
                  found = true;
                  return ExamElement(
                    id: element.id,
                    type: element.type,
                    x: element.x,
                    y: element.y,
                    width: element.width,
                    height: element.height,
                    content: content,
                    fontSize: element.fontSize,
                    isBold: element.isBold,
                    isItalic: element.isItalic,
                    textAlignment: element.textAlignment,
                    sideLabelRight: element.sideLabelRight,
                    sideLabelLeft: element.sideLabelLeft,
                    questionGroupId: element.questionGroupId,
                    segmentIndex: element.segmentIndex,
                    segmentCount: element.segmentCount,
                  );
                }()
              else
                element,
          ],
        ),
    ];
    if (!found) {
      throw StateError('لم يتم العثور على عنصر السؤال المطلوب: $elementId');
    }
    return List<ExamPage>.unmodifiable(nextPages);
  }

  return NoonDocumentCommand<List<ExamPage>>(
    operationId: OperationId(operationId),
    documentId: documentId,
    expectedBaseRevision: expectedBaseRevision,
    candidateDigest: (candidate) =>
        CandidateDigest(_pagesDigestForAttachments(candidate)),
    apply: (current) => replaceContent(current, nextContent),
    invert: (current) => replaceContent(current, previousContent),
  );
}

/// Opens the lightweight attachment manager sheet for a single question.
/// Returns the serialized updated question content after S2 commit succeeds,
/// or `null` when canceled, no changes were made, or the content is an
/// [OpaqueQuestionPayload] (Preserve-Raw).
Future<String?> showQuestionAttachmentsSheet(
  BuildContext context, {
  required String initialContent,
  required double contentWidth,
  required double fullPageUsableHeight,
  required double fontSize,
  required TextDirection textDirection,
  required TextAlign textAlign,
  bool isEnglish = false,
  Future<String?> Function(String currentBaseText)? onEditBaseText,
  void Function(bool accepted)? onBaseTextEditStaged,
  String Function()? generateId,
  CommandHistoryController<List<ExamPage>>? history,
  String? elementId,
  QuestionAttachmentCommandBuilder? commandBuilder,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: false,
    enableDrag: false,
    isDismissible: false,
    builder: (_) => QuestionAttachmentsSheet(
      initialContent: initialContent,
      contentWidth: contentWidth,
      fullPageUsableHeight: fullPageUsableHeight,
      fontSize: fontSize,
      textDirection: textDirection,
      textAlign: textAlign,
      isEnglish: isEnglish,
      onEditBaseText: onEditBaseText,
      onBaseTextEditStaged: onBaseTextEditStaged,
      generateId: generateId,
      history: history,
      elementId: elementId,
      commandBuilder: commandBuilder,
    ),
  );
}

class QuestionAttachmentsSheet extends StatefulWidget {
  const QuestionAttachmentsSheet({
    super.key,
    required this.initialContent,
    required this.contentWidth,
    required this.fullPageUsableHeight,
    required this.fontSize,
    required this.textDirection,
    required this.textAlign,
    this.isEnglish = false,
    this.onEditBaseText,
    this.onBaseTextEditStaged,
    this.generateId,
    this.history,
    this.elementId,
    this.commandBuilder,
  });

  final String initialContent;
  final double contentWidth;
  final double fullPageUsableHeight;
  final double fontSize;
  final TextDirection textDirection;
  final TextAlign textAlign;
  final bool isEnglish;
  final Future<String?> Function(String currentBaseText)? onEditBaseText;
  final void Function(bool accepted)? onBaseTextEditStaged;
  final String Function()? generateId;
  final CommandHistoryController<List<ExamPage>>? history;
  final String? elementId;
  final QuestionAttachmentCommandBuilder? commandBuilder;

  @override
  State<QuestionAttachmentsSheet> createState() =>
      _QuestionAttachmentsSheetState();
}

class _QuestionAttachmentsSheetState extends State<QuestionAttachmentsSheet> {
  static const Uuid _uuid = Uuid();
  static const String _defaultElementId = 'question-attachments-target';
  static const String _saveConfirmMessage =
      'هل تريد حفظ جميع التغييرات التي أجريتها على ملحقات السؤال؟';
  static const String _discardConfirmMessage =
      'لديك تغييرات غير محفوظة. هل تريد الخروج دون حفظ؟';

  static const List<QuestionAttachmentSlot> _slotSelectionOrder = [
    QuestionAttachmentSlot.top,
    QuestionAttachmentSlot.bottom,
    QuestionAttachmentSlot.right,
    QuestionAttachmentSlot.left,
  ];

  late final bool _isOpaque;
  late final String _targetElementId;
  late final CommandHistoryController<List<ExamPage>> _history;

  String? _layoutError;
  String? _commitError;
  bool _isDialogOpen = false;
  bool _isSaving = false;
  bool _allowPop = false;

  @override
  void initState() {
    super.initState();
    _targetElementId = widget.elementId ?? _defaultElementId;

    final externalHistory = widget.history;
    if (externalHistory != null) {
      if (widget.elementId == null) {
        throw ArgumentError(
          'elementId is required when passing an external history controller.',
        );
      }
      _history = externalHistory;
      final element = _findElementById(_history.stagedState, _targetElementId);
      final sourceContent = element?.content ?? widget.initialContent;
      _isOpaque = parseQuestionContent(sourceContent) is OpaqueQuestionPayload;
    } else {
      final parsed = parseQuestionContent(widget.initialContent);
      _isOpaque = parsed is OpaqueQuestionPayload;
      _history = CommandHistoryController<List<ExamPage>>(
        initialState: List<ExamPage>.unmodifiable([
          ExamPage(
            id: 'attachments-sheet-page',
            elements: [
              ExamElement(
                id: _targetElementId,
                type: 'question',
                x: 0,
                y: 0,
                width: widget.contentWidth > 0 ? widget.contentWidth : 400,
                height: widget.fullPageUsableHeight > 0
                    ? widget.fullPageUsableHeight
                    : 500,
                content: widget.initialContent,
                fontSize: widget.fontSize,
              ),
            ],
          ),
        ]),
        documentId: DocumentId('attachments-sheet-doc'),
        initialRevision: Revision(0),
        admission: DocumentCoreAdmission(),
        engineValidationsFor: (pages) => [validatePagesForAdmission(pages)],
        requiredEngineIdsFor: (_) => const ['E1'],
      );
    }
  }

  String _nextId() => widget.generateId?.call() ?? 'att-${_uuid.v4()}';

  String _currentContent() {
    final element = _findElementById(_history.stagedState, _targetElementId);
    return element?.content ?? widget.initialContent;
  }

  QuestionPayload? _currentPayload() {
    if (_isOpaque) return null;
    final parsed = parseQuestionContent(_currentContent());
    return switch (parsed) {
      PlainQuestionText(:final text) => QuestionPayload(text: text),
      StructuredQuestionPayload(:final payload) => payload,
      OpaqueQuestionPayload() => null,
    };
  }

  String? _validateLayout(QuestionPayload candidate) {
    final constraints = questionContentConstraintsForWidth(
      contentWidth: widget.contentWidth,
      fullPageUsableHeight: widget.fullPageUsableHeight,
    );
    final result = QuestionLayoutPlan.calculate(
      payload: candidate,
      constraints: constraints,
      remainingHeight: widget.fullPageUsableHeight,
      fontSize: widget.fontSize,
      measureText: buildQuestionTextMeasureCallback(
        textDirection: widget.textDirection,
        textAlign: widget.textAlign,
      ),
    );
    return switch (result) {
      QuestionLayoutFailure(:final status) => layoutFailureMessage(status),
      QuestionLayoutSuccess(:final status)
          when status == LayoutFitStatus.exceedsFullPage =>
        layoutFailureMessage(status),
      QuestionLayoutSuccess() => null,
    };
  }

  bool _stageCandidate(QuestionPayload candidate, {bool enforceLayout = true}) {
    final layoutError = _validateLayout(candidate);
    if (enforceLayout && layoutError != null) {
      setState(() {
        _layoutError = layoutError;
      });
      return false;
    }

    final previousContent = _currentContent();
    final nextContent = serializeQuestionAfterAttachmentChange(candidate);
    final operationId = 'question-attachments-${_uuid.v4()}';
    final expectedBaseRevision = _history.stagedRevision;

    final command =
        widget.commandBuilder?.call(
          nextContent: nextContent,
          operationId: operationId,
          expectedBaseRevision: expectedBaseRevision,
        ) ??
        _buildDefaultContentCommand(
          documentId: _history.documentId,
          elementId: _targetElementId,
          previousContent: previousContent,
          nextContent: nextContent,
          operationId: operationId,
          expectedBaseRevision: expectedBaseRevision,
        );

    final result = _history.stage(command);
    if (!result.isAccepted) {
      setState(() {
        _layoutError = result.reason ?? 'تعذر تجهيز التغيير.';
      });
      return false;
    }

    setState(() {
      _layoutError = layoutError;
      _commitError = null;
    });
    return true;
  }

  Future<bool?> _showConfirmationDialog({
    required String title,
    required String message,
    required String cancelLabel,
    required String confirmLabel,
    required Key cancelKey,
    required Key confirmKey,
    bool isDestructive = false,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => buildExamConfirmationDialog(
        context: dialogContext,
        title: title,
        message: message,
        actions: [
          Row(
            mainAxisSize: MainAxisSize.max,
            textDirection: TextDirection.rtl,
            children: [
              TextButton(
                key: cancelKey,
                onPressed: () => Navigator.pop(dialogContext, false),
                child: Text(cancelLabel),
              ),
              const Spacer(),
              FilledButton(
                key: confirmKey,
                style: isDestructive
                    ? FilledButton.styleFrom(backgroundColor: Colors.red)
                    : null,
                onPressed: () => Navigator.pop(dialogContext, true),
                child: Text(confirmLabel),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<QuestionAttachmentKind?> _pickAttachmentKind() {
    return showDialog<QuestionAttachmentKind>(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          key: const ValueKey('attachment-type-dialog'),
          title: const Text(
            'اختيار نوع الملحق',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ListTile(
                key: const ValueKey('attachment-type-table'),
                leading: const Icon(Icons.table_chart_outlined),
                title: const Text('جدول'),
                onTap: () =>
                    Navigator.pop(dialogContext, QuestionAttachmentKind.table),
              ),
              ListTile(
                key: const ValueKey('attachment-type-matching'),
                leading: const Icon(Icons.compare_arrows),
                title: const Text('صِل'),
                onTap: () => Navigator.pop(
                  dialogContext,
                  QuestionAttachmentKind.matching,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('رجوع'),
            ),
          ],
        ),
      ),
    );
  }

  Future<QuestionAttachmentSlot?> _pickAttachmentSlot() {
    return showDialog<QuestionAttachmentSlot>(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          key: const ValueKey('attachment-slot-dialog'),
          title: const Text(
            'اختيار موضع الملحق',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final slot in _slotSelectionOrder)
                ListTile(
                  key: ValueKey('attachment-slot-option-${slot.name}'),
                  title: Text(questionSlotLabel(slot)),
                  onTap: () => Navigator.pop(dialogContext, slot),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('رجوع'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addAttachmentFlow() async {
    if (_isDialogOpen || _isSaving || _history.isCommitting) return;
    _isDialogOpen = true;
    final QuestionAttachmentKind? kind;
    final QuestionAttachmentSlot? slot;
    try {
      kind = await _pickAttachmentKind();
      if (kind == null || !mounted) return;
      slot = await _pickAttachmentSlot();
      if (slot == null || !mounted) return;
    } finally {
      _isDialogOpen = false;
    }

    if (kind == QuestionAttachmentKind.table) {
      // Restore the compact creation dialog as the first step. The dedicated
      // full editor opens immediately afterward with the created structure.
      final initialTable = await showTableEditorDialog(
        context,
        defaultTextDirection: widget.isEnglish ? 'ltr' : 'rtl',
      );
      if (initialTable == null || !mounted) return;
      final table = await openTableEditorPage(
        context,
        initial: initialTable,
        defaultTextDirection: initialTable.textDirection,
      );
      final payload = _currentPayload();
      if (table == null || !mounted || payload == null) return;
      final attachment = QuestionAttachment(
        id: _nextId(),
        kind: QuestionAttachmentKind.table,
        tableData: table,
      );
      _stageCandidate(payload.addAttachment(slot, attachment));
    } else {
      // Matching follows the same compact-create -> full-edit transition.
      final initialMatching = await showMatchingEditorDialog(
        context,
        isEnglish: widget.isEnglish,
      );
      if (initialMatching == null || !mounted) return;
      final matching = await openMatchingEditorPage(
        context,
        initial: initialMatching,
        isEnglish: widget.isEnglish,
      );
      final payload = _currentPayload();
      if (matching == null || !mounted || payload == null) return;
      final attachment = QuestionAttachment(
        id: _nextId(),
        kind: QuestionAttachmentKind.matching,
        matchingData: matching,
      );
      _stageCandidate(payload.addAttachment(slot, attachment));
    }
  }

  Future<void> _editTable(QuestionAttachment attachment) async {
    final current = attachment.tableData;
    if (current == null ||
        _isDialogOpen ||
        _isSaving ||
        _history.isCommitting) {
      return;
    }
    final updated = await openTableEditorPage(
      context,
      initial: current,
      defaultTextDirection: current.textDirection,
    );
    final payload = _currentPayload();
    if (updated == null || !mounted || payload == null) return;
    final replacement = QuestionAttachment(
      id: attachment.id,
      kind: QuestionAttachmentKind.table,
      tableData: updated,
    );
    _stageCandidate(
      replaceAttachmentInPayload(payload, attachment.id, replacement),
    );
  }

  Future<void> _editMatching(QuestionAttachment attachment) async {
    final current = attachment.matchingData;
    if (current == null ||
        _isDialogOpen ||
        _isSaving ||
        _history.isCommitting) {
      return;
    }
    final updated = await openMatchingEditorPage(
      context,
      initial: current,
      isEnglish: widget.isEnglish,
    );
    final payload = _currentPayload();
    if (updated == null || !mounted || payload == null) return;
    final replacement = QuestionAttachment(
      id: attachment.id,
      kind: QuestionAttachmentKind.matching,
      matchingData: updated,
    );
    _stageCandidate(
      replaceAttachmentInPayload(payload, attachment.id, replacement),
    );
  }

  void _removeAttachment(String id) {
    final payload = _currentPayload();
    if (payload == null || _isSaving || _history.isCommitting) return;
    _stageCandidate(payload.removeAttachment(id), enforceLayout: false);
  }

  void _moveAttachment(String id, QuestionAttachmentSlot target) {
    final payload = _currentPayload();
    if (payload == null || _isSaving || _history.isCommitting) return;
    _stageCandidate(payload.moveAttachment(id, target));
  }

  void _reorderAttachment(
    QuestionAttachmentSlot slot,
    int oldIndex,
    int newIndex,
  ) {
    final payload = _currentPayload();
    if (payload == null || _isSaving || _history.isCommitting) return;
    _stageCandidate(
      payload.reorderAttachment(slot, oldIndex, newIndex),
      enforceLayout: false,
    );
  }

  Future<void> _editBaseText() async {
    final callback = widget.onEditBaseText;
    final payload = _currentPayload();
    if (callback == null ||
        payload == null ||
        _isDialogOpen ||
        _isSaving ||
        _history.isCommitting) {
      return;
    }
    final updatedText = await callback(payload.text);
    final latestPayload = _currentPayload();
    if (updatedText == null || !mounted || latestPayload == null) return;
    final next = QuestionPayload(text: updatedText, slots: latestPayload.slots);
    final accepted = _stageCandidate(next, enforceLayout: false);
    widget.onBaseTextEditStaged?.call(accepted);
  }

  void _popSheet([String? result]) {
    if (!mounted) return;
    setState(() => _allowPop = true);
    Navigator.of(context).pop(result);
  }

  Future<void> _handleBack() async {
    if (_isDialogOpen || _isSaving || _history.isCommitting) return;
    if (_isOpaque || !_history.hasStagedChanges) {
      _popSheet();
      return;
    }

    _isDialogOpen = true;
    final bool? confirmed;
    try {
      confirmed = await _showConfirmationDialog(
        title: 'تغييرات غير محفوظة',
        message: _discardConfirmMessage,
        cancelLabel: 'متابعة التحرير',
        confirmLabel: 'خروج دون حفظ',
        cancelKey: const ValueKey('attachments-discard-confirm-cancel'),
        confirmKey: const ValueKey('attachments-discard-confirm-ok'),
        isDestructive: true,
      );
    } finally {
      _isDialogOpen = false;
    }

    if (confirmed == true && mounted) {
      _history.discardStaged();
      _popSheet();
    }
  }

  Future<void> _handleSave() async {
    if (_isOpaque || _isDialogOpen || _isSaving || _history.isCommitting) {
      return;
    }
    final payload = _currentPayload();
    if (payload == null) return;

    final layoutError = _validateLayout(payload);
    if (layoutError != null) {
      setState(() => _layoutError = layoutError);
      return;
    }

    _isDialogOpen = true;
    final bool? confirmed;
    try {
      confirmed = await _showConfirmationDialog(
        title: 'تأكيد الحفظ',
        message: _saveConfirmMessage,
        cancelLabel: 'متابعة التحرير',
        confirmLabel: 'تأكيد الحفظ',
        cancelKey: const ValueKey('attachments-save-confirm-cancel'),
        confirmKey: const ValueKey('attachments-save-confirm-ok'),
      );
    } finally {
      _isDialogOpen = false;
    }

    if (confirmed != true || !mounted) return;

    setState(() {
      _isSaving = true;
      _commitError = null;
    });

    final StagedCommitResult<List<ExamPage>> result;
    try {
      result = await _history.commitStaged();
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _commitError =
            'تعذر إتمام الحفظ: $error. لا تزال التغييرات محفوظة مؤقتاً، يمكنك المتابعة أو إعادة المحاولة.';
      });
      return;
    }

    if (!mounted) return;
    switch (result.status) {
      case StagedCommitStatus.committed:
        final committedElement = _findElementById(
          result.state ?? _history.state,
          _targetElementId,
        );
        final committedContent =
            committedElement?.content ??
            serializeQuestionAfterAttachmentChange(payload);
        setState(() => _isSaving = false);
        _popSheet(committedContent);
      case StagedCommitStatus.noChanges:
        setState(() => _isSaving = false);
        _popSheet();
      case StagedCommitStatus.rejected:
        setState(() {
          _isSaving = false;
          _commitError = result.reason == null
              ? 'رُفض حفظ التغييرات. لا تزال التغييرات متاحة للمراجعة والمتابعة.'
              : 'رُفض حفظ التغييرات: ${result.reason}';
        });
      case StagedCommitStatus.failed:
        setState(() {
          _isSaving = false;
          _commitError = result.reason == null
              ? 'فشل حفظ التغييرات. لم تُفقد التغييرات، يمكنك إعادة المحاولة.'
              : 'فشل حفظ التغييرات: ${result.reason}';
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final busy = _isSaving || _history.isCommitting;

    if (_isOpaque) {
      return PopScope(
        canPop: true,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: SafeArea(
            top: true,
            bottom: true,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
              mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.lock_outline, color: Color(0xFFD97706)),
                        SizedBox(width: 8),
                        Text(
                          'محتوى محفوظ بصيغته الخام',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      key: const ValueKey('opaque-sheet-warning'),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF7ED),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFD97706)),
                      ),
                      child: const Text(
                        'هذا السؤال محفوظ بصيغة خام غير معروفة أو غير مكتملة. '
                        'للحفاظ على البيانات دون تلف، لا يمكن تعديله أو حذفه أو إعادة ترتيبه.',
                        style: TextStyle(color: Color(0xFF92400E)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: FilledButton(
                        key: const ValueKey('attachments-back-button'),
                        onPressed: _handleBack,
                        child: const Text('رجوع'),
                      ),
                    ),
                  ],
              ),
            ),
          ),
        ),
      );
    }

    final payload = _currentPayload()!;
    return PopScope(
      canPop: _allowPop || (!busy && !_history.hasStagedChanges),
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _handleBack();
      },
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: AnimatedPadding(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: SafeArea(
            top: true,
            bottom: true,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
              child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'إدارة ملحقات السؤال',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                if (_layoutError != null) ...[
                  Container(
                    key: const ValueKey('attachments-layout-error'),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFDC2626)),
                    ),
                    child: Text(
                      _layoutError!,
                      style: const TextStyle(
                        color: Color(0xFF991B1B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                if (_commitError != null) ...[
                  Container(
                    key: const ValueKey('attachments-commit-error'),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFDC2626)),
                    ),
                    child: Text(
                      _commitError!,
                      style: const TextStyle(
                        color: Color(0xFF991B1B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                _buildBaseTextCard(payload, busy: busy),
                const SizedBox(height: 10),
                _buildUnifiedAttachmentsCard(payload, busy: busy),
                const SizedBox(height: 16),
                Row(
                  children: [
                    TextButton(
                      key: const ValueKey('attachments-back-button'),
                      onPressed: busy ? null : _handleBack,
                      child: const Text('رجوع'),
                    ),
                    const Spacer(),
                    FilledButton(
                      key: const ValueKey('attachments-save-button'),
                      onPressed: busy ? null : _handleSave,
                      child: busy
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text('حفظ التغييرات'),
                    ),
                  ],
                ),
              ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBaseTextCard(QuestionPayload payload, {required bool busy}) {
    return Container(
      key: const ValueKey('attachments-base-text-card'),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F9FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF7DD3FC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.notes, size: 18, color: Color(0xFF0369A1)),
              const SizedBox(width: 6),
              const Expanded(
                child: Text(
                  'النص الأساسي للسؤال',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              TextButton.icon(
                key: const ValueKey('edit-base-text-button'),
                onPressed: widget.onEditBaseText != null && !busy
                    ? _editBaseText
                    : null,
                icon: const Icon(Icons.edit_outlined, size: 18),
                label: const Text('تحرير النص'),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            payload.text.trim().isEmpty ? '(بدون نص أساسي)' : payload.text,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            textDirection: widget.textDirection,
            style: const TextStyle(color: Color(0xFF0F172A)),
          ),
        ],
      ),
    );
  }

  Widget _buildUnifiedAttachmentsCard(
    QuestionPayload payload, {
    required bool busy,
  }) {
    final entries = [
      for (final slot in QuestionAttachmentSlot.values)
        for (var i = 0; i < payload.slots[slot]!.length; i++)
          (slot: slot, items: payload.slots[slot]!, index: i),
    ];

    return Container(
      key: const ValueKey('unified-attachments-card'),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.attach_file, size: 18, color: Color(0xFF334155)),
              const SizedBox(width: 6),
              const Expanded(
                child: Text(
                  'ملحقات السؤال',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                ),
              ),
              FilledButton.tonalIcon(
                key: const ValueKey('add-attachment-button'),
                onPressed: busy ? null : _addAttachmentFlow,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('إضافة ملحق'),
              ),
            ],
          ),
          if (entries.isEmpty)
            const Padding(
              key: ValueKey('attachments-empty-state'),
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text(
                'لا توجد ملحقات حالياً',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
              ),
            )
          else
            for (final entry in entries)
              _buildAttachmentTile(
                entry.slot,
                entry.items,
                entry.index,
                busy: busy,
              ),
        ],
      ),
    );
  }

  Widget _buildAttachmentTile(
    QuestionAttachmentSlot slot,
    List<QuestionAttachment> items,
    int index, {
    required bool busy,
  }) {
    final attachment = items[index];
    final isTable = attachment.kind == QuestionAttachmentKind.table;
    final isMatching = attachment.kind == QuestionAttachmentKind.matching;
    final ExamTableData? table = attachment.tableData;
    final label = isTable && table != null
        ? 'جدول ${table.rows}×${table.columns}'
        : 'صِل';

    return Container(
      key: ValueKey('attachment-item-${attachment.id}'),
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                isTable ? Icons.table_chart_outlined : Icons.compare_arrows,
                size: 18,
                color: const Color(0xFF334155),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
              Container(
                key: ValueKey('attachment-slot-label-${attachment.id}'),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  questionSlotLabel(slot),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF334155),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 2,
            runSpacing: 2,
            children: [
              if (isTable || isMatching)
                IconButton(
                  key: ValueKey('edit-attachment-${attachment.id}'),
                  tooltip: isTable ? 'تحرير الجدول' : 'تحرير صِل',
                  onPressed: busy
                      ? null
                      : () => isTable
                            ? _editTable(attachment)
                            : _editMatching(attachment),
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  constraints: const BoxConstraints(
                    minWidth: 34,
                    minHeight: 34,
                  ),
                ),
              IconButton(
                key: ValueKey('move-up-${attachment.id}'),
                tooltip: 'للأعلى',
                onPressed: !busy && index > 0
                    ? () => _reorderAttachment(slot, index, index - 1)
                    : null,
                icon: const Icon(Icons.arrow_upward, size: 18),
                constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
              ),
              IconButton(
                key: ValueKey('move-down-${attachment.id}'),
                tooltip: 'للأسفل',
                onPressed: !busy && index < items.length - 1
                    ? () => _reorderAttachment(slot, index, index + 1)
                    : null,
                icon: const Icon(Icons.arrow_downward, size: 18),
                constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
              ),
              PopupMenuButton<QuestionAttachmentSlot>(
                key: ValueKey('move-slot-${attachment.id}'),
                enabled: !busy,
                tooltip: 'نقل إلى جهة أخرى',
                icon: const Icon(Icons.drive_file_move_outlined, size: 18),
                onSelected: (target) => _moveAttachment(attachment.id, target),
                itemBuilder: (_) => [
                  for (final candidate in QuestionAttachmentSlot.values)
                    if (candidate != slot)
                      PopupMenuItem(
                        value: candidate,
                        child: Text('نقل إلى: ${questionSlotLabel(candidate)}'),
                      ),
                ],
              ),
              IconButton(
                key: ValueKey('delete-attachment-${attachment.id}'),
                tooltip: 'حذف الملحق',
                onPressed: busy ? null : () => _removeAttachment(attachment.id),
                icon: const Icon(
                  Icons.delete_outline,
                  size: 18,
                  color: Color(0xFFDC2626),
                ),
                constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
