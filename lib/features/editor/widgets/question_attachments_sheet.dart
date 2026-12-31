// ignore_for_file: deprecated_member_use
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../../models/exam_table_data.dart';
import '../../../models/question_layout_plan.dart';
import '../../../models/question_payload.dart';
import '../editor_bounds_policy.dart';
import 'question_content_view.dart';
import 'matching_editor_dialog.dart';
import 'table_editor_dialog.dart';

/// Determines what action the floating edit pencil triggers for a selected element.
enum ElementEditRoute {
  freeTransformHandles,
  questionAttachments,
  none,
}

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
  final hasAnyAttachment =
      payload.slots.values.any((items) => items.isNotEmpty);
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

/// Opens the lightweight attachment manager sheet for a single question.
/// Returns the serialized updated question content, or `null` when canceled
/// or when the content is an [OpaqueQuestionPayload] (Preserve-Raw).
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
  String Function()? generateId,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => QuestionAttachmentsSheet(
      initialContent: initialContent,
      contentWidth: contentWidth,
      fullPageUsableHeight: fullPageUsableHeight,
      fontSize: fontSize,
      textDirection: textDirection,
      textAlign: textAlign,
      isEnglish: isEnglish,
      onEditBaseText: onEditBaseText,
      generateId: generateId,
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
    this.generateId,
  });

  final String initialContent;
  final double contentWidth;
  final double fullPageUsableHeight;
  final double fontSize;
  final TextDirection textDirection;
  final TextAlign textAlign;
  final bool isEnglish;
  final Future<String?> Function(String currentBaseText)? onEditBaseText;
  final String Function()? generateId;

  @override
  State<QuestionAttachmentsSheet> createState() =>
      _QuestionAttachmentsSheetState();
}

class _QuestionAttachmentsSheetState extends State<QuestionAttachmentsSheet> {
  static const Uuid _uuid = Uuid();

  late final bool _isOpaque;
  QuestionPayload? _payload;
  String? _layoutError;

  @override
  void initState() {
    super.initState();
    final parsed = parseQuestionContent(widget.initialContent);
    switch (parsed) {
      case OpaqueQuestionPayload():
        _isOpaque = true;
      case PlainQuestionText(:final text):
        _isOpaque = false;
        _payload = QuestionPayload(text: text);
      case StructuredQuestionPayload(:final payload):
        _isOpaque = false;
        _payload = payload;
    }
  }

  String _nextId() => widget.generateId?.call() ?? 'att-${_uuid.v4()}';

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

  void _applyCandidate(QuestionPayload candidate) {
    final error = _validateLayout(candidate);
    if (error != null) {
      setState(() => _layoutError = error);
      return;
    }
    setState(() {
      _payload = candidate;
      _layoutError = null;
    });
  }

  Future<void> _addTable(QuestionAttachmentSlot slot) async {
    final table = await showTableEditorDialog(
      context,
      defaultTextDirection: widget.isEnglish ? 'ltr' : 'rtl',
    );
    if (table == null || !mounted || _payload == null) return;
    final attachment = QuestionAttachment(
      id: _nextId(),
      kind: QuestionAttachmentKind.table,
      tableData: table,
    );
    _applyCandidate(_payload!.addAttachment(slot, attachment));
  }

  Future<void> _addMatching(QuestionAttachmentSlot slot) async {
    final matching = await showMatchingEditorDialog(context, isEnglish: widget.isEnglish);
    if (matching == null || !mounted || _payload == null) return;
    _applyCandidate(_payload!.addAttachment(slot, QuestionAttachment(
      id: _nextId(), kind: QuestionAttachmentKind.matching, matchingData: matching,
    )));
  }

  Future<void> _editMatching(QuestionAttachment attachment) async {
    final current = attachment.matchingData;
    if (current == null || _payload == null) return;
    final updated = await showMatchingEditorDialog(context, initial: current, isEnglish: widget.isEnglish);
    if (updated == null || !mounted || _payload == null) return;
    _applyCandidate(replaceAttachmentInPayload(_payload!, attachment.id, QuestionAttachment(
      id: attachment.id, kind: QuestionAttachmentKind.matching, matchingData: updated,
    )));
  }

  Future<void> _editTable(QuestionAttachment attachment) async {
    final current = attachment.tableData;
    if (current == null || _payload == null) return;
    final updated = await showTableEditorDialog(
      context,
      initial: current,
      defaultTextDirection: current.textDirection,
    );
    if (updated == null || !mounted || _payload == null) return;
    final replacement = QuestionAttachment(
      id: attachment.id,
      kind: QuestionAttachmentKind.table,
      tableData: updated,
    );
    _applyCandidate(
      replaceAttachmentInPayload(_payload!, attachment.id, replacement),
    );
  }

  void _removeAttachment(String id) {
    if (_payload == null) return;
    final next = _payload!.removeAttachment(id);
    setState(() {
      _payload = next;
      _layoutError = _validateLayout(next);
    });
  }

  void _moveAttachment(String id, QuestionAttachmentSlot target) {
    if (_payload == null) return;
    _applyCandidate(_payload!.moveAttachment(id, target));
  }

  void _reorderAttachment(
    QuestionAttachmentSlot slot,
    int oldIndex,
    int newIndex,
  ) {
    if (_payload == null) return;
    final next = _payload!.reorderAttachment(slot, oldIndex, newIndex);
    setState(() {
      _payload = next;
      _layoutError = _validateLayout(next);
    });
  }

  Future<void> _editBaseText() async {
    final callback = widget.onEditBaseText;
    final payload = _payload;
    if (callback == null || payload == null) return;
    final updatedText = await callback(payload.text);
    if (updatedText == null || !mounted) return;
    final next = QuestionPayload(text: updatedText, slots: payload.slots);
    setState(() {
      _payload = next;
      _layoutError = _validateLayout(next);
    });
  }

  void _save() {
    final payload = _payload;
    if (_isOpaque || payload == null) {
      Navigator.of(context).pop();
      return;
    }
    final error = _validateLayout(payload);
    if (error != null) {
      setState(() => _layoutError = error);
      return;
    }
    Navigator.of(context).pop(serializeQuestionAfterAttachmentChange(payload));
  }

  @override
  Widget build(BuildContext context) {
    if (_isOpaque) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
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
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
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
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('رجوع'),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final payload = _payload!;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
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
              _buildSlotCard(QuestionAttachmentSlot.top, payload),
              const SizedBox(height: 8),
              _buildBaseTextCard(payload),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildSlotCard(QuestionAttachmentSlot.right, payload),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildSlotCard(QuestionAttachmentSlot.left, payload),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _buildSlotCard(QuestionAttachmentSlot.bottom, payload),
              const SizedBox(height: 16),
              Row(
                children: [
                  TextButton(
                    key: const ValueKey('attachments-back-button'),
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('رجوع'),
                  ),
                  const Spacer(),
                  FilledButton(
                    key: const ValueKey('attachments-save-button'),
                    onPressed: _layoutError == null ? _save : null,
                    child: const Text('حفظ التغييرات'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBaseTextCard(QuestionPayload payload) {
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
                onPressed: widget.onEditBaseText != null ? _editBaseText : null,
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

  Widget _buildSlotCard(QuestionAttachmentSlot slot, QuestionPayload payload) {
    final items = payload.slots[slot]!;
    return Container(
      key: ValueKey('attachments-slot-${slot.name}'),
      padding: const EdgeInsets.all(10),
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
              Expanded(
                child: Text(
                  questionSlotLabel(slot),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              IconButton(
                key: ValueKey('add-matching-${slot.name}'),
                tooltip: 'إضافة سؤال صل (${questionSlotLabel(slot)})',
                onPressed: () => _addMatching(slot),
                icon: const Icon(Icons.compare_arrows, size: 20),
                constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
              ),
              IconButton(
                key: ValueKey('add-table-${slot.name}'),
                tooltip: 'إضافة جدول (${questionSlotLabel(slot)})',
                onPressed: () => _addTable(slot),
                icon: const Icon(Icons.table_chart_outlined, size: 20),
                constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
              ),
            ],
          ),
          if (items.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 4),
              child: Text(
                'لا توجد ملحقات',
                style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
            ),
          for (var i = 0; i < items.length; i++)
            _buildAttachmentTile(slot, items, i),
        ],
      ),
    );
  }

  Widget _buildAttachmentTile(
    QuestionAttachmentSlot slot,
    List<QuestionAttachment> items,
    int index,
  ) {
    final attachment = items[index];
    final isTable = attachment.kind == QuestionAttachmentKind.table;
    final isMatching = attachment.kind == QuestionAttachmentKind.matching;
    final ExamTableData? table = attachment.tableData;
    final label = isTable && table != null
        ? 'جدول ${table.rows}×${table.columns}'
        : 'سؤال صل';

    return Container(
      key: ValueKey('attachment-item-${attachment.id}'),
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
          Wrap(
            spacing: 2,
            runSpacing: 2,
            children: [
              if (isTable || isMatching)
                IconButton(
                  key: ValueKey('edit-attachment-${attachment.id}'),
                  tooltip: isTable ? 'تحرير الجدول' : 'تحرير سؤال صل',
                  onPressed: () => isTable ? _editTable(attachment) : _editMatching(attachment),
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
                ),
              IconButton(
                key: ValueKey('move-up-${attachment.id}'),
                tooltip: 'للأعلى',
                onPressed: index > 0
                    ? () => _reorderAttachment(slot, index, index - 1)
                    : null,
                icon: const Icon(Icons.arrow_upward, size: 18),
                constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
              ),
              IconButton(
                key: ValueKey('move-down-${attachment.id}'),
                tooltip: 'للأسفل',
                onPressed: index < items.length - 1
                    ? () => _reorderAttachment(slot, index, index + 1)
                    : null,
                icon: const Icon(Icons.arrow_downward, size: 18),
                constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
              ),
              PopupMenuButton<QuestionAttachmentSlot>(
                key: ValueKey('move-slot-${attachment.id}'),
                tooltip: 'نقل إلى منطقة أخرى',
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
                onPressed: () => _removeAttachment(attachment.id),
                icon: const Icon(Icons.delete_outline,
                    size: 18, color: Color(0xFFDC2626)),
                constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
