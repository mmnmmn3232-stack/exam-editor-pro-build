// ignore_for_file: deprecated_member_use
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:professional_exam_editor/features/editor/widgets/question_content_view.dart';
import 'package:professional_exam_editor/models/exam_table_data.dart';
import 'package:professional_exam_editor/models/matching_question_data.dart';
import 'package:professional_exam_editor/models/question_payload.dart';

ExamTableData _sampleTable(String tag) => ExamTableData(
      columns: 2,
      rows: 2,
      hasHeaderRow: true,
      cells: [
        ['ع1-$tag', 'ع2-$tag'],
        ['ق1-$tag', 'ق2-$tag'],
      ],
    );

Widget _wrap(Widget child, {double width = 460}) {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: SizedBox(width: width, child: child),
      ),
    ),
  );
}

void main() {
  testWidgets('renders plain question text without wrapper', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const QuestionContentView(
          content: 'ما ناتج جمع 2 + 3؟',
          style: TextStyle(fontSize: 15, color: Colors.black),
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
        ),
      ),
    );

    expect(find.text('ما ناتج جمع 2 + 3؟'), findsOneWidget);
    expect(find.byKey(const ValueKey('opaque-question-badge')), findsNothing);
  });

  testWidgets('matching columns follow Arabic and English reading direction and keep unique attachment identity', (tester) async {
    Future<void> verifyDirection(TextDirection direction) async {
      final payload = QuestionPayload(text: 'Question', slots: {
        QuestionAttachmentSlot.top: [
          QuestionAttachment(
            id: 'match-one',
            kind: QuestionAttachmentKind.matching,
            matchingData: MatchingQuestionData(
              headerA: 'Header A', headerB: 'Header B',
              itemsA: const ['A item'], itemsB: const ['B item'],
            ),
          ),
          QuestionAttachment(
            id: 'match-two',
            kind: QuestionAttachmentKind.matching,
            matchingData: MatchingQuestionData(
              headerA: 'Second A', headerB: 'Second B',
              itemsA: const ['A2'], itemsB: const ['B2'],
            ),
          ),
        ],
      });
      await tester.pumpWidget(_wrap(
        QuestionContentView(
          content: payload.encode(),
          style: const TextStyle(fontSize: 13, color: Colors.black),
          textDirection: direction,
          textAlign: direction == TextDirection.rtl ? TextAlign.right : TextAlign.left,
        ),
        width: 440,
      ));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('question-matching-match-one')), findsOneWidget);
      expect(find.byKey(const ValueKey('question-matching-match-two')), findsOneWidget);
      final a = tester.getRect(find.text('Header A'));
      final b = tester.getRect(find.text('Header B'));
      if (direction == TextDirection.rtl) {
        expect(a.center.dx, greaterThan(b.center.dx));
      } else {
        expect(a.center.dx, lessThan(b.center.dx));
      }
    }

    await verifyDirection(TextDirection.rtl);
    await verifyDirection(TextDirection.ltr);
  });

  testWidgets('renders safe Arabic badge for opaque payload without raw JSON',
      (tester) async {
    const raw = '{"__noon_question_payload__":99,"secret":"do-not-show"}';
    await tester.pumpWidget(
      _wrap(
        const QuestionContentView(
          content: raw,
          style: TextStyle(fontSize: 15, color: Colors.black),
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
        ),
      ),
    );

    expect(find.byKey(const ValueKey('opaque-question-badge')), findsOneWidget);
    expect(find.text(QuestionContentView.opaqueNoticeText), findsOneWidget);
    expect(find.textContaining('do-not-show'), findsNothing);
    expect(find.textContaining('__noon_question_payload__'), findsNothing);
  });

  testWidgets(
      'renders tables and matching columns in all slots without overflow',
      (tester) async {
    final payload = QuestionPayload(
      text: 'السؤال الأساسي في المنتصف',
      slots: {
        QuestionAttachmentSlot.top: [
          QuestionAttachment(id: 'm-top', kind: QuestionAttachmentKind.matching,
            matchingData: MatchingQuestionData(headerA: 'أعلى أ', headerB: 'أعلى ب', itemsA: const ['س'], itemsB: const ['ص'])),
          QuestionAttachment(
            id: 't-top',
            kind: QuestionAttachmentKind.table,
            tableData: _sampleTable('أعلى'),
          ),
        ],
        QuestionAttachmentSlot.right: [
          QuestionAttachment(id: 'm-right', kind: QuestionAttachmentKind.matching,
            matchingData: MatchingQuestionData(headerA: 'يمين أ', headerB: 'يمين ب', itemsA: const ['س'], itemsB: const ['ص'])),
          QuestionAttachment(
            id: 't-r1',
            kind: QuestionAttachmentKind.table,
            tableData: _sampleTable('يمين1'),
          ),
          QuestionAttachment(
            id: 't-r2',
            kind: QuestionAttachmentKind.table,
            tableData: _sampleTable('يمين2'),
          ),
        ],
        QuestionAttachmentSlot.left: [
          QuestionAttachment(
            id: 'm-left',
            kind: QuestionAttachmentKind.matching,
            matchingData: MatchingQuestionData(
              headerA: 'العمود أ',
              headerB: 'العمود ب',
              itemsA: const ['أ'],
              itemsB: const ['ب'],
            ),
          ),
        ],
        QuestionAttachmentSlot.bottom: [
          QuestionAttachment(id: 'm-bottom', kind: QuestionAttachmentKind.matching,
            matchingData: MatchingQuestionData(headerA: 'أسفل أ', headerB: 'أسفل ب', itemsA: const ['س'], itemsB: const ['ص'])),
          QuestionAttachment(
            id: 't-bottom',
            kind: QuestionAttachmentKind.table,
            tableData: _sampleTable('أسفل'),
          ),
        ],
      },
    );

    await tester.pumpWidget(
      _wrap(
        QuestionContentView(
          content: payload.encode(),
          style: const TextStyle(fontSize: 13, color: Colors.black),
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
        ),
        width: 520,
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('السؤال الأساسي في المنتصف'), findsOneWidget);
    expect(find.byKey(const ValueKey('question-table-t-top')), findsOneWidget);
    expect(find.byKey(const ValueKey('question-table-t-r1')), findsOneWidget);
    expect(find.byKey(const ValueKey('question-table-t-r2')), findsOneWidget);
    expect(find.byKey(const ValueKey('question-matching-m-left')), findsOneWidget);
    expect(find.byKey(const ValueKey('question-matching-m-top')), findsOneWidget);
    expect(find.byKey(const ValueKey('question-matching-m-right')), findsOneWidget);
    expect(find.byKey(const ValueKey('question-matching-m-bottom')), findsOneWidget);
    // Numbers sit in their own cells, one first row per matching table.
    expect(find.text('1.'), findsNWidgets(4));
    expect(
      find.byKey(const ValueKey('question-table-t-bottom')),
      findsOneWidget,
    );

    // Side slot stacking: second right table must sit below the first.
    final r1Rect =
        tester.getRect(find.byKey(const ValueKey('question-table-t-r1')));
    final r2Rect =
        tester.getRect(find.byKey(const ValueKey('question-table-t-r2')));
    expect(r2Rect.top, greaterThan(r1Rect.bottom));
  });

  testWidgets('shows safe Arabic notice when side attachments exceed width',
      (tester) async {
    final wideTable = ExamTableData(
      columns: 5,
      rows: 2,
      hasHeaderRow: true,
      cells: const [
        ['1', '2', '3', '4', '5'],
        ['أ', 'ب', 'ج', 'د', 'هـ'],
      ],
    );
    final payload = QuestionPayload(
      text: 'سؤال',
      slots: {
        QuestionAttachmentSlot.right: [
          QuestionAttachment(
            id: 'r-wide',
            kind: QuestionAttachmentKind.table,
            tableData: wideTable,
          ),
        ],
        QuestionAttachmentSlot.left: [
          QuestionAttachment(
            id: 'l-wide',
            kind: QuestionAttachmentKind.table,
            tableData: wideTable,
          ),
        ],
      },
    );

    await tester.pumpWidget(
      _wrap(
        QuestionContentView(
          content: payload.encode(),
          style: const TextStyle(fontSize: 13, color: Colors.black),
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
        ),
        width: 240,
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      find.byKey(const ValueKey('question-layout-failure-notice')),
      findsOneWidget,
    );
  });

  testWidgets('renders per-cell table alignments with direction fallback', (
    tester,
  ) async {
    final table = ExamTableData(
      columns: 2,
      rows: 2,
      hasHeaderRow: false,
      textDirection: 'rtl',
      cells: const [
        ['يمين', 'وسط'],
        ['يسار', 'افتراضي'],
      ],
      cellAlignments: const [
        ['right', 'center'],
        ['left', null],
      ],
    );
    final payload = QuestionPayload(
      text: 'سؤال',
      slots: {
        QuestionAttachmentSlot.bottom: [
          QuestionAttachment(
            id: 't-align',
            kind: QuestionAttachmentKind.table,
            tableData: table,
          ),
        ],
      },
    );

    await tester.pumpWidget(
      _wrap(
        QuestionContentView(
          content: payload.encode(),
          style: const TextStyle(fontSize: 13, color: Colors.black),
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
        ),
        width: 400,
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.widget<Text>(find.text('يمين')).textAlign, TextAlign.right);
    expect(tester.widget<Text>(find.text('وسط')).textAlign, TextAlign.center);
    expect(tester.widget<Text>(find.text('يسار')).textAlign, TextAlign.left);
    expect(
      tester.widget<Text>(find.text('افتراضي')).textAlign,
      TextAlign.right,
    );
  });
}
