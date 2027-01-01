// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:professional_exam_editor/core/admission/document_core_admission.dart';
import 'package:professional_exam_editor/core/admission/engine_validation.dart';
import 'package:professional_exam_editor/core/admission/value_objects.dart';
import 'package:professional_exam_editor/core/history/command_history.dart';
import 'package:professional_exam_editor/features/editor/element_move_command.dart';
import 'package:professional_exam_editor/features/editor/widgets/matching_editor_page.dart';
import 'package:professional_exam_editor/features/editor/widgets/question_attachments_sheet.dart';
import 'package:professional_exam_editor/features/editor/widgets/table_editor_page.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/models/exam_table_data.dart';
import 'package:professional_exam_editor/models/matching_question_data.dart';
import 'package:professional_exam_editor/models/question_payload.dart';

ExamTableData _table(String label) => ExamTableData(
  columns: 2,
  rows: 2,
  hasHeaderRow: true,
  cells: [
    ['عنوان 1', 'عنوان 2'],
    [label, 'قيمة'],
  ],
);

MatchingQuestionData _matching(String itemA, String itemB) =>
    MatchingQuestionData(
      headerA: 'العمود أ',
      headerB: 'العمود ب',
      itemsA: [itemA],
      itemsB: [itemB],
    );

CommandHistoryController<List<ExamPage>> _createHistory({
  required String initialContent,
  String elementId = 'q-1',
  List<ExamElement> extraElements = const [],
  Future<void> Function(List<ExamPage> state, Revision revision)? persistState,
  List<EngineValidationResult> Function(List<ExamPage> candidate)?
  engineValidationsFor,
}) {
  return CommandHistoryController<List<ExamPage>>(
    initialState: [
      ExamPage(
        id: 'page-1',
        elements: [
          ...extraElements,
          ExamElement(
            id: elementId,
            type: 'question',
            x: 20,
            y: 40,
            width: 440,
            height: 120,
            content: initialContent,
            fontSize: 14,
          ),
        ],
      ),
    ],
    documentId: DocumentId('doc-1'),
    initialRevision: Revision(0),
    admission: DocumentCoreAdmission(),
    engineValidationsFor:
        engineValidationsFor ?? (pages) => [validatePagesForAdmission(pages)],
    requiredEngineIdsFor: (_) => const ['E1'],
    persistState: persistState,
  );
}

Future<void> _openSheet(
  WidgetTester tester, {
  required String initialContent,
  required ValueSetter<String?> onResult,
  bool isEnglish = false,
  Future<String?> Function(String currentBaseText)? onEditBaseText,
  void Function(bool accepted)? onBaseTextEditStaged,
  String Function()? generateId,
  CommandHistoryController<List<ExamPage>>? history,
  String? elementId,
  QuestionAttachmentCommandBuilder? commandBuilder,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () async {
              final value = await showQuestionAttachmentsSheet(
                context,
                initialContent: initialContent,
                contentWidth: 440,
                fullPageUsableHeight: 490,
                fontSize: 14,
                textDirection: isEnglish
                    ? TextDirection.ltr
                    : TextDirection.rtl,
                textAlign: isEnglish ? TextAlign.left : TextAlign.right,
                isEnglish: isEnglish,
                onEditBaseText: onEditBaseText,
                onBaseTextEditStaged: onBaseTextEditStaged,
                generateId: generateId,
                history: history,
                elementId: elementId,
                commandBuilder: commandBuilder,
              );
              onResult(value);
            },
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

Future<void> _confirmSave(WidgetTester tester) async {
  final saveBtn = find.byKey(const ValueKey('attachments-save-button'));
  await tester.ensureVisible(saveBtn);
  await tester.tap(saveBtn);
  await tester.pumpAndSettle();
  expect(
    find.text('هل تريد حفظ جميع التغييرات التي أجريتها على ملحقات السؤال؟'),
    findsOneWidget,
  );
  await tester.tap(find.byKey(const ValueKey('attachments-save-confirm-ok')));
  await tester.pumpAndSettle();
}

Future<void> _saveCurrentEditorPage(WidgetTester tester) async {
  await tester.tap(find.byTooltip('حفظ'));
  await tester.pumpAndSettle();
  final confirm = find.widgetWithText(FilledButton, 'حفظ');
  if (confirm.evaluate().isNotEmpty) {
    await tester.tap(confirm);
    await tester.pumpAndSettle();
  }
}

Future<void> _chooseAddTypeAndSlot(
  WidgetTester tester, {
  required String typeKey,
  required String slotKey,
}) async {
  await tester.tap(find.byKey(const ValueKey('add-attachment-button')));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(ValueKey(typeKey)));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(ValueKey(slotKey)));
  await tester.pumpAndSettle();

  // Both tables and matching open their dedicated visual editors directly.
  if (typeKey == 'attachment-type-table') {
    expect(find.byKey(const ValueKey('table-save-button')), findsNothing);
    expect(find.byType(TableEditorPage), findsOneWidget);
  }
}

Future<void> _enterCell(WidgetTester tester, String id, String text) async {
  final field = find.byKey(ValueKey('matching-page-$id'));
  if (field.evaluate().isEmpty) {
    final cell = find.byKey(ValueKey('matching-page-cell-$id'));
    await tester.ensureVisible(cell);
    await tester.pumpAndSettle();
    await tester.tap(cell);
    await tester.pumpAndSettle();
  }
  await tester.enterText(field, text);
  await tester.pumpAndSettle();
}

void main() {
  group('edit pencil route resolver', () {
    test('routes freely editable objects to E1 handles', () {
      for (final type in ['image', 'matrix', 'geometry', 'math', 'chemistry']) {
        expect(
          resolveElementEditRoute(type),
          ElementEditRoute.freeTransformHandles,
          reason: type,
        );
      }
    });

    test('routes question elements to attachments sheet', () {
      expect(
        resolveElementEditRoute('question'),
        ElementEditRoute.questionAttachments,
      );
    });

    test('blocks table, header, text, pdf_background, and unknown types', () {
      for (final type in [
        'table',
        'header',
        'text',
        'pdf_background',
        'unknown',
      ]) {
        expect(
          resolveElementEditRoute(type),
          ElementEditRoute.none,
          reason: type,
        );
      }
    });
  });

  test('replaceAttachmentInPayload keeps ID, slot, and order immutably', () {
    final payload = QuestionPayload(
      text: 'سؤال',
      slots: {
        QuestionAttachmentSlot.top: [
          QuestionAttachment(
            id: 'a1',
            kind: QuestionAttachmentKind.table,
            tableData: _table('قديم'),
          ),
          QuestionAttachment(
            id: 'a2',
            kind: QuestionAttachmentKind.table,
            tableData: _table('ثابت'),
          ),
        ],
      },
    );

    final updated = replaceAttachmentInPayload(
      payload,
      'a1',
      QuestionAttachment(
        id: 'a1',
        kind: QuestionAttachmentKind.table,
        tableData: _table('جديد'),
      ),
    );

    expect(
      updated.slots[QuestionAttachmentSlot.top]!.map((e) => e.id).toList(),
      ['a1', 'a2'],
    );
    expect(
      updated.slots[QuestionAttachmentSlot.top]!.first.tableData!.cells[1][0],
      'جديد',
    );
    expect(
      payload.slots[QuestionAttachmentSlot.top]!.first.tableData!.cells[1][0],
      'قديم',
    );
  });

  testWidgets('blocks editing opaque payload and preserves raw content', (
    tester,
  ) async {
    const raw = '{"__noon_question_payload__":7,"raw":"preserve-me"}';
    var saved = 'sentinel';

    await _openSheet(
      tester,
      initialContent: raw,
      onResult: (value) => saved = value ?? 'canceled',
    );

    expect(find.byKey(const ValueKey('opaque-sheet-warning')), findsOneWidget);
    expect(find.byKey(const ValueKey('attachments-save-button')), findsNothing);
    expect(find.byKey(const ValueKey('add-attachment-button')), findsNothing);
    expect(find.byIcon(Icons.close), findsNothing);
    expect(find.textContaining('preserve-me'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('attachments-back-button')));
    await tester.pumpAndSettle();
    expect(saved, 'canceled');
  });

  testWidgets(
    'unified card stays visible when empty and replaces separate slot cards',
    (tester) async {
      await _openSheet(
        tester,
        initialContent: 'سؤال بدون ملحقات',
        onResult: (_) {},
      );

      expect(
        find.byKey(const ValueKey('unified-attachments-card')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('attachments-empty-state')),
        findsOneWidget,
      );
      for (final slot in QuestionAttachmentSlot.values) {
        expect(
          find.byKey(ValueKey('attachments-slot-${slot.name}')),
          findsNothing,
        );
      }
      expect(find.byIcon(Icons.close), findsNothing);
    },
  );

  testWidgets('unified card shows all attachments with names and slot badges', (
    tester,
  ) async {
    final initial = QuestionPayload(
      text: 'سؤال متعدد الملحقات',
      slots: {
        QuestionAttachmentSlot.top: [
          QuestionAttachment(
            id: 't-top',
            kind: QuestionAttachmentKind.table,
            tableData: _table('أعلى'),
          ),
        ],
        QuestionAttachmentSlot.bottom: [
          QuestionAttachment(
            id: 'm-bottom',
            kind: QuestionAttachmentKind.matching,
            matchingData: _matching('س', 'ج'),
          ),
        ],
      },
    );

    await _openSheet(
      tester,
      initialContent: initial.encode(),
      onResult: (_) {},
    );

    expect(
      find.byKey(const ValueKey('unified-attachments-card')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('attachments-empty-state')), findsNothing);
    expect(find.byKey(const ValueKey('attachment-item-t-top')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('attachment-item-m-bottom')),
      findsOneWidget,
    );
    expect(
      tester
          .widget<Text>(
            find.descendant(
              of: find.byKey(const ValueKey('attachment-slot-label-t-top')),
              matching: find.byType(Text),
            ),
          )
          .data,
      'أعلى',
    );
    expect(
      tester
          .widget<Text>(
            find.descendant(
              of: find.byKey(const ValueKey('attachment-slot-label-m-bottom')),
              matching: find.byType(Text),
            ),
          )
          .data,
      'أسفل',
    );
    expect(find.text('جدول 2×2'), findsOneWidget);
    expect(find.text('صِل'), findsOneWidget);
  });

  testWidgets('type picker exposes only table and matching options', (
    tester,
  ) async {
    await _openSheet(tester, initialContent: 'سؤال', onResult: (_) {});

    await tester.tap(find.byKey(const ValueKey('add-attachment-button')));
    await tester.pumpAndSettle();

    final dialog = find.byKey(const ValueKey('attachment-type-dialog'));
    expect(dialog, findsOneWidget);
    expect(
      find.descendant(of: dialog, matching: find.byType(ListTile)),
      findsNWidgets(2),
    );
    expect(
      find.descendant(of: dialog, matching: find.text('جدول')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: dialog, matching: find.text('صِل')),
      findsOneWidget,
    );

    for (final forbidden in [
      'نص',
      'صورة',
      'مصفوفة',
      'هندسة',
      'كيمياء',
      'معادلات',
      'فقرات',
      'قوالب',
    ]) {
      expect(
        find.descendant(of: dialog, matching: find.textContaining(forbidden)),
        findsNothing,
        reason: 'Forbidden option found: $forbidden',
      );
    }
  });

  testWidgets(
    'adds table via TableEditorPage and matching via MatchingEditorPage after slot selection',
    (tester) async {
      var seq = 0;
      String? result;
      final history = _createHistory(initialContent: 'سؤال مع محررات متخصصة');

      await _openSheet(
        tester,
        initialContent: 'سؤال مع محررات متخصصة',
        history: history,
        elementId: 'q-1',
        generateId: () => 'att-${++seq}',
        onResult: (value) => result = value,
      );

      // Table flow: type -> slot -> TableEditorPage.
      await _chooseAddTypeAndSlot(
        tester,
        typeKey: 'attachment-type-table',
        slotKey: 'attachment-slot-option-top',
      );
      expect(find.byType(TableEditorPage), findsOneWidget);
      expect(find.byKey(const ValueKey('edit-base-text-button')), findsNothing);
      await tester.enterText(
        find.byKey(const ValueKey('table-page-cell-0-0')),
        'الاسم',
      );
      await _saveCurrentEditorPage(tester);
      expect(
        find.byKey(const ValueKey('attachment-item-att-1')),
        findsOneWidget,
      );

      // Matching flow: type -> slot -> MatchingEditorPage.
      await _chooseAddTypeAndSlot(
        tester,
        typeKey: 'attachment-type-matching',
        slotKey: 'attachment-slot-option-bottom',
      );
      expect(find.byType(MatchingEditorPage), findsOneWidget);
      expect(find.byKey(const ValueKey('edit-base-text-button')), findsNothing);
      await _enterCell(tester, 'item-a-0', 'عنصر أ');
      await _enterCell(tester, 'item-b-0', 'عنصر ب');
      await _saveCurrentEditorPage(tester);
      expect(
        find.byKey(const ValueKey('attachment-item-att-2')),
        findsOneWidget,
      );

      await _confirmSave(tester);

      expect(result, isNotNull);
      final payload =
          (parseQuestionContent(result!) as StructuredQuestionPayload).payload;
      expect(payload.slots[QuestionAttachmentSlot.top]!.single.id, 'att-1');
      expect(
        payload
            .slots[QuestionAttachmentSlot.top]!
            .single
            .tableData!
            .cells[0][0],
        'الاسم',
      );
      expect(payload.slots[QuestionAttachmentSlot.bottom]!.single.id, 'att-2');
      expect(
        payload
            .slots[QuestionAttachmentSlot.bottom]!
            .single
            .matchingData!
            .itemsA,
        ['عنصر أ'],
      );
    },
  );

  testWidgets('moves attachment between slots without changing ID or data', (
    tester,
  ) async {
    final initial = QuestionPayload(
      text: 'سؤال',
      slots: {
        QuestionAttachmentSlot.top: [
          QuestionAttachment(
            id: 'keep-id',
            kind: QuestionAttachmentKind.table,
            tableData: _table('ثابت'),
          ),
        ],
      },
    );
    String? result;

    await _openSheet(
      tester,
      initialContent: initial.encode(),
      onResult: (value) => result = value,
    );

    await tester.tap(find.byKey(const ValueKey('move-slot-keep-id')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('نقل إلى: أسفل'));
    await tester.pumpAndSettle();

    expect(
      tester
          .widget<Text>(
            find.descendant(
              of: find.byKey(const ValueKey('attachment-slot-label-keep-id')),
              matching: find.byType(Text),
            ),
          )
          .data,
      'أسفل',
    );

    await _confirmSave(tester);
    final payload =
        (parseQuestionContent(result!) as StructuredQuestionPayload).payload;
    expect(payload.slots[QuestionAttachmentSlot.top], isEmpty);
    final moved = payload.slots[QuestionAttachmentSlot.bottom]!.single;
    expect(moved.id, 'keep-id');
    expect(moved.tableData!.cells[1][0], 'ثابت');
  });

  testWidgets(
    'supports independent edit, delete, and up/down reorder arrows per attachment',
    (tester) async {
      final initial = QuestionPayload(
        text: 'سؤال',
        slots: {
          QuestionAttachmentSlot.top: [
            QuestionAttachment(
              id: 't-1',
              kind: QuestionAttachmentKind.table,
              tableData: _table('أول'),
            ),
            QuestionAttachment(
              id: 'm-1',
              kind: QuestionAttachmentKind.matching,
              matchingData: _matching('قديم أ', 'قديم ب'),
            ),
            QuestionAttachment(
              id: 't-2',
              kind: QuestionAttachmentKind.table,
              tableData: _table('حذف'),
            ),
          ],
        },
      );
      String? result;

      await _openSheet(
        tester,
        initialContent: initial.encode(),
        onResult: (value) => result = value,
      );

      // Edit matching only.
      await tester.tap(find.byKey(const ValueKey('edit-attachment-m-1')));
      await tester.pumpAndSettle();
      expect(find.byType(MatchingEditorPage), findsOneWidget);
      await _enterCell(tester, 'item-a-0', 'محدّث أ');
      await _saveCurrentEditorPage(tester);

      // Move m-1 up above t-1 using existing arrow button.
      await tester.tap(find.byKey(const ValueKey('move-up-m-1')));
      await tester.pumpAndSettle();

      // Delete t-2 independently.
      await tester.tap(find.byKey(const ValueKey('delete-attachment-t-2')));
      await tester.pumpAndSettle();

      await _confirmSave(tester);
      final payload =
          (parseQuestionContent(result!) as StructuredQuestionPayload).payload;
      final top = payload.slots[QuestionAttachmentSlot.top]!;
      expect(top.map((e) => e.id).toList(), ['m-1', 't-1']);
      expect(top[0].matchingData!.itemsA, ['محدّث أ']);
      expect(top[1].tableData!.cells[1][0], 'أول');
    },
  );

  testWidgets('editing base text preserves existing table attachment', (
    tester,
  ) async {
    final initialPayload = QuestionPayload(
      text: 'النص القديم',
      slots: {
        QuestionAttachmentSlot.bottom: [
          QuestionAttachment(
            id: 't1',
            kind: QuestionAttachmentKind.table,
            tableData: _table('باقي'),
          ),
        ],
      },
    );
    String? result;

    await _openSheet(
      tester,
      initialContent: initialPayload.encode(),
      onEditBaseText: (_) async => 'النص المعدّل',
      onResult: (value) => result = value,
    );

    await tester.tap(find.byKey(const ValueKey('edit-base-text-button')));
    await tester.pumpAndSettle();
    expect(find.text('النص المعدّل'), findsOneWidget);

    await _confirmSave(tester);

    expect(result, isNotNull);
    final updated =
        (parseQuestionContent(result!) as StructuredQuestionPayload).payload;
    expect(updated.text, 'النص المعدّل');
    expect(updated.slots[QuestionAttachmentSlot.bottom], hasLength(1));
    expect(
      updated
          .slots[QuestionAttachmentSlot.bottom]!
          .single
          .tableData!
          .cells[1][0],
      'باقي',
    );
  });

  testWidgets(
    'rolls back pending base formatting when S2 rejects the base-text stage',
    (tester) async {
      var pendingBaseFormatting = 'previous-format';
      var stageAccepted = true;
      final history = _createHistory(
        initialContent: 'سؤال',
        extraElements: const [
          ExamElement(
            id: 'shape-1',
            type: 'matrix',
            x: 10,
            y: 10,
            width: 80,
            height: 40,
            content: 'M',
          ),
        ],
      );

      await _openSheet(
        tester,
        initialContent: 'سؤال',
        history: history,
        elementId: 'q-1',
        onResult: (_) {},
        onEditBaseText: (_) async {
          pendingBaseFormatting = 'rejected-format';
          return 'نص جديد';
        },
        onBaseTextEditStaged: (accepted) {
          stageAccepted = accepted;
          if (!accepted) pendingBaseFormatting = 'previous-format';
        },
        commandBuilder: ({
          required nextContent,
          required operationId,
          required expectedBaseRevision,
        }) {
          expect(nextContent, 'نص جديد');
          return buildElementMoveCommand(
            pageId: 'page-1',
          elementId: 'shape-1',
          deltaX: 1,
          deltaY: 0,
          operationId: operationId,
          documentId: 'wrong-document',
            expectedBaseRevision: expectedBaseRevision,
          );
        },
      );

      await tester.tap(find.byKey(const ValueKey('edit-base-text-button')));
      await tester.pumpAndSettle();

      expect(stageAccepted, isFalse);
      expect(pendingBaseFormatting, 'previous-format');
      expect(history.hasStagedChanges, isFalse);
      expect(
        find.textContaining('Command documentId does not match'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'removing last attachment returns raw plain text without wrapper',
    (tester) async {
      final initialPayload = QuestionPayload(
        text: 'سؤال بسيط',
        slots: {
          QuestionAttachmentSlot.top: [
            QuestionAttachment(
              id: 'only-table',
              kind: QuestionAttachmentKind.table,
              tableData: _table('حذف'),
            ),
          ],
        },
      );
      String? result;

      await _openSheet(
        tester,
        initialContent: initialPayload.encode(),
        onResult: (value) => result = value,
      );

      await tester.tap(
        find.byKey(const ValueKey('delete-attachment-only-table')),
      );
      await tester.pumpAndSettle();
      await _confirmSave(tester);

      expect(result, 'سؤال بسيط');
      expect(result, isNot(contains(QuestionPayload.marker)));
    },
  );

  testWidgets(
    'commits multiple edits in a single S2 batch and keeps sheet open until commit completes',
    (tester) async {
      final persistCompleter = Completer<void>();
      var saveCalls = 0;
      final initial = QuestionPayload(
        text: 'سؤال',
        slots: {
          QuestionAttachmentSlot.top: [
            QuestionAttachment(
              id: 't-1',
              kind: QuestionAttachmentKind.table,
              tableData: _table('أول'),
            ),
          ],
        },
      );
      final history = _createHistory(
        initialContent: initial.encode(),
        persistState: (_, __) async {
          saveCalls++;
          await persistCompleter.future;
        },
      );
      String? result = 'pending';

      await _openSheet(
        tester,
        initialContent: initial.encode(),
        history: history,
        elementId: 'q-1',
        onResult: (value) => result = value,
      );

      // Stage 1: move slot.
      await tester.tap(find.byKey(const ValueKey('move-slot-t-1')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('نقل إلى: يسار'));
      await tester.pumpAndSettle();

      // Stage 2: edit base text via callback.
      await tester.tap(find.byKey(const ValueKey('move-slot-t-1')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('نقل إلى: أسفل'));
      await tester.pumpAndSettle();

      expect(history.stagedCommands, hasLength(2));
      expect(history.revision, Revision(0));
      expect(saveCalls, 0);

      // Trigger save and confirm.
      await tester.ensureVisible(
        find.byKey(const ValueKey('attachments-save-button')),
      );
      await tester.tap(find.byKey(const ValueKey('attachments-save-button')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey('attachments-save-confirm-ok')),
      );
      await tester.pump();

      // Sheet remains open while S2 commit is in flight.
      expect(saveCalls, 1);
      expect(history.isCommitting, isTrue);
      expect(
        find.byKey(const ValueKey('unified-attachments-card')),
        findsOneWidget,
      );
      expect(result, 'pending');

      // Complete commit -> sheet closes with committed state.
      persistCompleter.complete();
      await tester.pumpAndSettle();

      expect(history.isCommitting, isFalse);
      expect(history.hasStagedChanges, isFalse);
      expect(history.revision, Revision(2));
      expect(history.undoStack, hasLength(2));
      expect(saveCalls, 1);
      expect(
        find.byKey(const ValueKey('unified-attachments-card')),
        findsNothing,
      );
      expect(result, isNotNull);
      final committed =
          (parseQuestionContent(result!) as StructuredQuestionPayload).payload;
      expect(committed.slots[QuestionAttachmentSlot.bottom]!.single.id, 't-1');
    },
  );

  testWidgets(
    'canceling save confirmation keeps sheet open and changes staged',
    (tester) async {
      var saveCalls = 0;
      final initial = QuestionPayload(
        text: 'سؤال',
        slots: {
          QuestionAttachmentSlot.top: [
            QuestionAttachment(
              id: 't-1',
              kind: QuestionAttachmentKind.table,
              tableData: _table('قيمة'),
            ),
          ],
        },
      );
      final history = _createHistory(
        initialContent: initial.encode(),
        persistState: (_, __) async => saveCalls++,
      );

      await _openSheet(
        tester,
        initialContent: initial.encode(),
        history: history,
        elementId: 'q-1',
        onResult: (_) {},
      );

      await tester.tap(find.byKey(const ValueKey('move-slot-t-1')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('نقل إلى: يمين'));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('attachments-save-button')));
      await tester.pumpAndSettle();
      expect(
        find.text('هل تريد حفظ جميع التغييرات التي أجريتها على ملحقات السؤال؟'),
        findsOneWidget,
      );
      await tester.tap(
        find.byKey(const ValueKey('attachments-save-confirm-cancel')),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('unified-attachments-card')),
        findsOneWidget,
      );
      expect(history.hasStagedChanges, isTrue);
      expect(history.revision, Revision(0));
      expect(saveCalls, 0);
    },
  );

  testWidgets(
    'failed save preserves staged changes, shows error, and succeeds on retry',
    (tester) async {
      var attempt = 0;
      final initial = QuestionPayload(
        text: 'سؤال',
        slots: {
          QuestionAttachmentSlot.top: [
            QuestionAttachment(
              id: 't-1',
              kind: QuestionAttachmentKind.table,
              tableData: _table('ثابت'),
            ),
          ],
        },
      );
      final history = _createHistory(
        initialContent: initial.encode(),
        persistState: (_, __) async {
          attempt++;
          if (attempt == 1) throw StateError('disk full');
        },
      );
      String? result;

      await _openSheet(
        tester,
        initialContent: initial.encode(),
        history: history,
        elementId: 'q-1',
        onResult: (value) => result = value,
      );

      await tester.tap(find.byKey(const ValueKey('move-slot-t-1')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('نقل إلى: أسفل'));
      await tester.pumpAndSettle();

      // First save fails.
      await _confirmSave(tester);
      expect(attempt, 1);
      expect(
        find.byKey(const ValueKey('attachments-commit-error')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('unified-attachments-card')),
        findsOneWidget,
      );
      expect(history.hasStagedChanges, isTrue);
      expect(history.revision, Revision(0));
      expect(result, isNull);

      // Retry succeeds and closes sheet.
      await _confirmSave(tester);
      expect(attempt, 2);
      expect(history.hasStagedChanges, isFalse);
      expect(history.revision, Revision(1));
      expect(
        find.byKey(const ValueKey('unified-attachments-card')),
        findsNothing,
      );
      final committed =
          (parseQuestionContent(result!) as StructuredQuestionPayload).payload;
      expect(committed.slots[QuestionAttachmentSlot.bottom]!.single.id, 't-1');
    },
  );

  testWidgets('rejected commit preserves staged changes and keeps sheet open', (
    tester,
  ) async {
    var allowPass = false;
    final initial = QuestionPayload(
      text: 'سؤال',
      slots: {
        QuestionAttachmentSlot.top: [
          QuestionAttachment(
            id: 't-1',
            kind: QuestionAttachmentKind.table,
            tableData: _table('ثابت'),
          ),
        ],
      },
    );
    final history = _createHistory(
      initialContent: initial.encode(),
      engineValidationsFor: (pages) => [
        EngineValidationResult(
          engineId: 'E1',
          passed:
              pages.single.elements.single.content == initial.encode() ||
              allowPass,
          reason: allowPass ? null : 'blocked-by-policy',
        ),
      ],
    );

    await _openSheet(
      tester,
      initialContent: initial.encode(),
      history: history,
      elementId: 'q-1',
      onResult: (_) {},
    );

    // Temporarily allow staging, then block before commit.
    allowPass = true;
    await tester.tap(find.byKey(const ValueKey('move-slot-t-1')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('نقل إلى: أسفل'));
    await tester.pumpAndSettle();
    expect(history.hasStagedChanges, isTrue);

    allowPass = false;
    await _confirmSave(tester);

    expect(
      find.byKey(const ValueKey('attachments-commit-error')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('unified-attachments-card')),
      findsOneWidget,
    );
    expect(history.hasStagedChanges, isTrue);
    expect(history.revision, Revision(0));
  });

  testWidgets(
    'exiting with unsaved changes prompts confirmation, cancel keeps editing, confirm discards without affecting document history',
    (tester) async {
      final initial = QuestionPayload(
        text: 'سؤال',
        slots: {
          QuestionAttachmentSlot.top: [
            QuestionAttachment(
              id: 't-1',
              kind: QuestionAttachmentKind.table,
              tableData: _table('أصلي'),
            ),
          ],
        },
      );
      final history = _createHistory(
        initialContent: initial.encode(),
        extraElements: const [
          ExamElement(
            id: 'shape-1',
            type: 'matrix',
            x: 10,
            y: 10,
            width: 80,
            height: 40,
            content: 'M',
          ),
        ],
      );

      // Execute an unrelated document command BEFORE opening the sheet.
      final priorMove = buildElementMoveCommand(
        pageId: 'page-1',
        elementId: 'shape-1',
        deltaX: 15,
        deltaY: 5,
        operationId: 'prior-move-1',
        documentId: 'doc-1',
        expectedBaseRevision: history.revision,
      );
      expect(history.execute(priorMove).isAccepted, isTrue);
      final priorState = history.state;
      final priorRevision = history.revision;
      final priorUndoLength = history.undoStack.length;

      String? result = 'sentinel';
      await _openSheet(
        tester,
        initialContent: initial.encode(),
        history: history,
        elementId: 'q-1',
        onResult: (value) => result = value,
      );

      await tester.tap(find.byKey(const ValueKey('move-slot-t-1')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('نقل إلى: يسار'));
      await tester.pumpAndSettle();
      expect(history.hasStagedChanges, isTrue);

      // Back -> cancel discard -> sheet remains open with staged changes.
      await tester.tap(find.byKey(const ValueKey('attachments-back-button')));
      await tester.pumpAndSettle();
      expect(
        find.text('لديك تغييرات غير محفوظة. هل تريد الخروج دون حفظ؟'),
        findsOneWidget,
      );
      await tester.tap(
        find.byKey(const ValueKey('attachments-discard-confirm-cancel')),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('unified-attachments-card')),
        findsOneWidget,
      );
      expect(history.hasStagedChanges, isTrue);

      // Back -> confirm discard -> discards staged only, outside history intact.
      await tester.tap(find.byKey(const ValueKey('attachments-back-button')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey('attachments-discard-confirm-ok')),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('unified-attachments-card')),
        findsNothing,
      );
      expect(result, isNull);
      expect(history.hasStagedChanges, isFalse);
      expect(history.state, same(priorState));
      expect(history.revision, priorRevision);
      expect(history.undoStack, hasLength(priorUndoLength));
      expect(history.undoStack.single.operationId.value, 'prior-move-1');
      expect(history.state.single.elements.first.x, 25);
    },
  );

  testWidgets('opaque attachments branch is protected by top and bottom SafeArea', (
    tester,
  ) async {
    const raw = '{"__noon_question_payload__":7,"raw":"preserve-me"}';
    await _openSheet(
      tester,
      initialContent: raw,
      onResult: (_) {},
    );

    final warning = find.byKey(const ValueKey('opaque-sheet-warning'));
    expect(warning, findsOneWidget);
    expect(
      find.ancestor(of: warning, matching: find.byType(SafeArea)),
      findsWidgets,
    );
  });

  testWidgets('editable attachments branch is protected by top and bottom SafeArea', (
    tester,
  ) async {
    await _openSheet(
      tester,
      initialContent: 'سؤال',
      onResult: (_) {},
    );

    final title = find.text('إدارة ملحقات السؤال');
    expect(title, findsOneWidget);
    expect(
      find.ancestor(of: title, matching: find.byType(SafeArea)),
      findsWidgets,
    );
  });

  testWidgets('dragging downward does not dismiss the attachments sheet', (
    tester,
  ) async {
    await _openSheet(
      tester,
      initialContent: 'سؤال محمي من السحب',
      onResult: (_) {},
    );

    final sheetFinder = find.byKey(const ValueKey('unified-attachments-card'));
    expect(sheetFinder, findsOneWidget);

    await tester.drag(sheetFinder, const Offset(0, 500));
    await tester.pumpAndSettle();

    expect(sheetFinder, findsOneWidget);
  });

  testWidgets('adding a table opens TableEditorPage directly and canceling adds nothing', (
    tester,
  ) async {
    String? result;
    final history = _createHistory(initialContent: 'سؤال جدول');
    await _openSheet(
      tester,
      initialContent: 'سؤال جدول',
      history: history,
      elementId: 'q-1',
      onResult: (value) => result = value,
    );

    await _chooseAddTypeAndSlot(
      tester,
      typeKey: 'attachment-type-table',
      slotKey: 'attachment-slot-option-top',
    );
    expect(find.byKey(const ValueKey('table-save-button')), findsNothing);
    expect(find.byType(TableEditorPage), findsOneWidget);
    expect(find.byKey(const ValueKey('table-page-cell-0-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('table-page-cell-1-1')), findsOneWidget);
    expect(find.byKey(const ValueKey('table-page-cell-0-2')), findsNothing);
    expect(find.byKey(const ValueKey('table-page-cell-2-0')), findsNothing);
    expect(
      tester
          .widget<Switch>(
            find.byKey(const ValueKey('table-page-header-row-switch')),
          )
          .value,
      isTrue,
    );

    // Cancel without saving adds no attachment.
    await tester.tap(find.byTooltip('إلغاء'));
    await tester.pumpAndSettle();
    expect(find.byType(TableEditorPage), findsNothing);
    expect(find.byKey(const ValueKey('attachments-empty-state')), findsOneWidget);
    expect(history.hasStagedChanges, isFalse);
    expect(result, isNull);
  });

  testWidgets('adding a table in an English question uses LTR direction', (
    tester,
  ) async {
    String? result;
    final history = _createHistory(initialContent: 'English question');
    await _openSheet(
      tester,
      initialContent: 'English question',
      isEnglish: true,
      history: history,
      elementId: 'q-1',
      generateId: () => 'en-table-1',
      onResult: (value) => result = value,
    );

    await _chooseAddTypeAndSlot(
      tester,
      typeKey: 'attachment-type-table',
      slotKey: 'attachment-slot-option-bottom',
    );
    final cell = find.byKey(const ValueKey('table-page-cell-0-0'));
    expect(tester.widget<TextField>(cell).textDirection, TextDirection.ltr);
    await tester.enterText(cell, 'Header');
    await _saveCurrentEditorPage(tester);
    await _confirmSave(tester);

    expect(result, isNotNull);
    final payload =
        (parseQuestionContent(result!) as StructuredQuestionPayload).payload;
    expect(
      payload.slots[QuestionAttachmentSlot.bottom]!.single.tableData!.textDirection,
      'ltr',
    );
  });
}
