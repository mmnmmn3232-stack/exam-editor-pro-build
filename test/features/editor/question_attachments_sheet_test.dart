// ignore_for_file: deprecated_member_use
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:professional_exam_editor/features/editor/widgets/question_attachments_sheet.dart';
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
        expect(resolveElementEditRoute(type), ElementEditRoute.none,
            reason: type);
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
    // Original payload remains untouched.
    expect(
      payload.slots[QuestionAttachmentSlot.top]!.first.tableData!.cells[1][0],
      'قديم',
    );
  });

  testWidgets('blocks editing opaque payload and preserves raw content',
      (tester) async {
    const raw = '{"__noon_question_payload__":7,"raw":"preserve-me"}';
    var saved = 'sentinel';

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                saved = await showQuestionAttachmentsSheet(
                      context,
                      initialContent: raw,
                      contentWidth: 440,
                      fullPageUsableHeight: 490,
                      fontSize: 14,
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.right,
                    ) ??
                    'canceled';
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('opaque-sheet-warning')), findsOneWidget);
    expect(find.byKey(const ValueKey('attachments-save-button')), findsNothing);
    expect(find.byKey(const ValueKey('add-table-top')), findsNothing);
    expect(find.textContaining('preserve-me'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('attachments-back-button')));
    await tester.pumpAndSettle();
    expect(saved, 'canceled');
  });

  testWidgets('editing base text preserves existing table attachment',
      (tester) async {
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

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                result = await showQuestionAttachmentsSheet(
                  context,
                  initialContent: initialPayload.encode(),
                  contentWidth: 440,
                  fullPageUsableHeight: 490,
                  fontSize: 14,
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.right,
                  onEditBaseText: (_) async => 'النص المعدّل',
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('edit-base-text-button')));
    await tester.pumpAndSettle();
    expect(find.text('النص المعدّل'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('attachments-save-button')));
    await tester.pumpAndSettle();

    expect(result, isNotNull);
    final parsed = parseQuestionContent(result!);
    expect(parsed, isA<StructuredQuestionPayload>());
    final updated = (parsed as StructuredQuestionPayload).payload;
    expect(updated.text, 'النص المعدّل');
    expect(updated.slots[QuestionAttachmentSlot.bottom], hasLength(1));
    expect(
      updated.slots[QuestionAttachmentSlot.bottom]!.single.tableData!.cells[1]
          [0],
      'باقي',
    );
  });

  testWidgets('removing last attachment returns raw plain text without wrapper',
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

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                result = await showQuestionAttachmentsSheet(
                  context,
                  initialContent: initialPayload.encode(),
                  contentWidth: 440,
                  fullPageUsableHeight: 490,
                  fontSize: 14,
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.right,
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('delete-attachment-only-table')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('attachments-save-button')));
    await tester.pumpAndSettle();

    expect(result, 'سؤال بسيط');
    expect(result, isNot(contains(QuestionPayload.marker)));
  });

  testWidgets('adds a new table attachment via dialog and saves payload',
      (tester) async {
    String? result;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                result = await showQuestionAttachmentsSheet(
                  context,
                  initialContent: 'سؤال مع جدول جديد',
                  contentWidth: 440,
                  fullPageUsableHeight: 490,
                  fontSize: 14,
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.right,
                  generateId: () => 'new-t1',
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('add-table-top')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('table-cell-0-0')), 'اسم');
    await tester.tap(find.byKey(const ValueKey('table-save-button')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('attachment-item-new-t1')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('attachments-save-button')));
    await tester.pumpAndSettle();

    final parsed = parseQuestionContent(result!);
    expect(parsed, isA<StructuredQuestionPayload>());
    final payload = (parsed as StructuredQuestionPayload).payload;
    expect(payload.text, 'سؤال مع جدول جديد');
    expect(payload.slots[QuestionAttachmentSlot.top]!.single.id, 'new-t1');
    expect(
      payload.slots[QuestionAttachmentSlot.top]!.single.tableData!.cells[0][0],
      'اسم',
    );
  });
  testWidgets('adds and edits matching attachment while preserving ID and order', (tester) async {
    final initial = QuestionPayload(text: 'سؤال', slots: {
      QuestionAttachmentSlot.top: [
        QuestionAttachment(id: 'before', kind: QuestionAttachmentKind.table, tableData: _table('ثابت')),
        QuestionAttachment(id: 'match-1', kind: QuestionAttachmentKind.matching,
          matchingData: MatchingQuestionData(headerA: 'أ', headerB: 'ب', itemsA: const ['قديم'], itemsB: const ['قديم ب'])),
      ],
    });
    String? result;
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: Builder(builder: (context) => ElevatedButton(
      onPressed: () async { result = await showQuestionAttachmentsSheet(context, initialContent: initial.encode(),
        contentWidth: 440, fullPageUsableHeight: 490, fontSize: 14, textDirection: TextDirection.rtl, textAlign: TextAlign.right,
        generateId: () => 'match-new'); },
      child: const Text('open'),
    )))));
    await tester.tap(find.text('open')); await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('edit-attachment-match-1'))); await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('matching-item-a-0')), 'محدّث');
    await tester.tap(find.byKey(const ValueKey('matching-save-button'))); await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('add-matching-top'))); await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('matching-item-a-0')), 'جديد أ');
    await tester.enterText(find.byKey(const ValueKey('matching-item-b-0')), 'جديد ب');
    await tester.tap(find.byKey(const ValueKey('matching-save-button'))); await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('attachments-save-button')));
    await tester.tap(find.byKey(const ValueKey('attachments-save-button'))); await tester.pumpAndSettle();
    final parsed = parseQuestionContent(result!);
    expect(parsed, isA<StructuredQuestionPayload>());
    final payload = (parsed as StructuredQuestionPayload).payload;
    final ids = payload.slots[QuestionAttachmentSlot.top]!.map((x) => x.id).toList();
    expect(ids, ['before', 'match-1', 'match-new']);
    expect(payload.slots[QuestionAttachmentSlot.top]![1].matchingData!.itemsA, ['محدّث']);
  });

}
