// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

const _arabicParagraph =
    'السؤال الأول: اشرح العلاقة بين الكتلة والطاقة E = mc²، ثم اذكر مثالًا. '
    'مع ملاحظة أن 12 × 3 = 36 وأن الرمز (A-B) يبقى واضحًا.';

const _mixedParagraph =
    'النص العربي يحتوي على Flutter وPDF والرابط https://example.com '
    'والقيمة (A-B) ثم يعود إلى العربية.';

const _manualTatweel = 'مـــدرسة الحذل';

TextPainter _layout(
  String text, {
  TextDirection direction = TextDirection.rtl,
  double maxWidth = 260,
  double fontSize = 16,
}) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: TextStyle(fontSize: fontSize, height: 1.4)),
    textDirection: direction,
    textAlign: direction == TextDirection.rtl ? TextAlign.right : TextAlign.left,
  )..layout(maxWidth: maxWidth);
  return painter;
}

ExamDocument _documentWithText(String text) => ExamDocument(
      id: 'text-corpus-v1',
      title: 'اختبار محرك النص',
      subject: 'اللغة العربية',
      createdAt: DateTime.utc(2026, 11, 20),
      schemaVersion: 1,
      examLanguage: 'ar',
      pages: [
        ExamPage(
          elements: [
            ExamElement(
              id: 'text-1',
              type: 'question',
              x: 40,
              y: 180,
              width: 500,
              height: 80,
              content: text,
              fontSize: 16,
              isBold: true,
              textAlignment: 'right',
            ),
          ],
        ),
      ],
    );

void main() {
  group('Native Flutter text layout — shared corpus starter', () {
    test('T01-01 Arabic paragraph wraps within the declared width', () {
      final painter = _layout(_arabicParagraph, maxWidth: 260);

      expect(painter.width, lessThanOrEqualTo(260));
      expect(painter.height, greaterThan(0));
      expect(painter.computeLineMetrics().length, greaterThan(1));
      expect(painter.didExceedMaxLines, isFalse);
    });

    test('T01-04 Arabic diacritics remain in the source text', () {
      const text = 'مُعَلِّمٌ يَقْرَأُ النَّصَّ';
      final painter = _layout(text);

      expect(painter.text!.toPlainText(), text);
      expect(text.runes, contains(0x064F)); // Damma
      expect(text.runes, contains(0x0651)); // Shadda
      expect(painter.height, greaterThan(0));
    });

    test('T01-09 long Arabic content produces measurable line metrics', () {
      final text = List.filled(12, _arabicParagraph).join(' ');
      final painter = _layout(text, maxWidth: 220);

      expect(painter.computeLineMetrics().length, greaterThan(5));
      expect(painter.height, greaterThan(0));
    });

    test('T02-01 mixed Arabic and Latin source order is not rewritten', () {
      final painter = _layout(_mixedParagraph, maxWidth: 300);

      expect(painter.text!.toPlainText(), _mixedParagraph);
      expect(painter.computeLineMetrics(), isNotEmpty);
    });

    test('T02-03 URL source remains exact inside an RTL paragraph', () {
      const text = 'افتح الرابط https://example.com/path?q=1 ثم تابع.';
      final painter = _layout(text);

      expect(painter.text!.toPlainText(), text);
      expect(text, contains('https://example.com/path?q=1'));
    });

    test('T03-01 Arabic-Indic and Latin digits are preserved exactly', () {
      const text = 'العدد ١٢٣ يساوي 123 في هذا المثال.';
      final painter = _layout(text);

      expect(painter.text!.toPlainText(), text);
      expect(text, contains('١٢٣'));
      expect(text, contains('123'));
    });

    test('T03-07 mathematical operators remain in the source sequence', () {
      const text = 'إذا كان E = mc² فإن 12 × 3 = 36.';
      final painter = _layout(text);

      expect(painter.text!.toPlainText(), text);
      expect(painter.height, greaterThan(0));
    });

    test('T05-03 narrow-column layout remains measurable', () {
      final painter = _layout(_arabicParagraph, maxWidth: 110);

      expect(painter.width, lessThanOrEqualTo(110));
      expect(painter.height, greaterThan(0));
      expect(painter.computeLineMetrics().length, greaterThan(2));
    });

    test('T05-05 explicit line breaks are retained', () {
      const text = 'السطر الأول\nالسطر الثاني';
      final painter = _layout(text, maxWidth: 300);

      expect(painter.text!.toPlainText(), text);
      expect(painter.computeLineMetrics().length, greaterThanOrEqualTo(2));
    });

    test('T05-08 fixed inputs produce repeatable layout metrics', () {
      final first = _layout(_arabicParagraph, maxWidth: 280);
      final second = _layout(_arabicParagraph, maxWidth: 280);

      expect(second.height, closeTo(first.height, 0.001));
      expect(
        second.computeLineMetrics().length,
        first.computeLineMetrics().length,
      );
    });

    test('T02-06 styled TextSpan runs retain their source text', () {
      const text = 'النص العربي English ثم العربية';
      final painter = TextPainter(
        text: const TextSpan(
          children: [
            TextSpan(text: 'النص العربي '),
            TextSpan(
              text: 'English',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: ' ثم العربية'),
          ],
        ),
        textDirection: TextDirection.rtl,
      )..layout(maxWidth: 280);

      expect(painter.text!.toPlainText(), text);
      expect(painter.computeLineMetrics(), isNotEmpty);
    });

    test('T06-07 source offsets use Dart UTF-16 code-unit length', () {
      const text = 'A😀ب';
      expect(text.length, 4);
      expect(text.runes.length, 3);
    });

    test('T08-01 legacy schema v1 document round-trips without schema expansion', () {
      final original = _documentWithText(_manualTatweel);
      final encoded = original.toMap();
      final restored = ExamDocument.fromMap(encoded);
      final restoredElement = restored.pages.single.elements.single;

      expect(restored.schemaVersion, 1);
      expect(restored.examLanguage, 'ar');
      expect(restoredElement.content, _manualTatweel);
      expect(restoredElement.fontSize, 16);
      expect(restoredElement.isBold, isTrue);
      expect(restoredElement.textAlignment, 'right');

      final documentJson = encoded['document_json']! as String;
      expect(documentJson, isNot(contains('paragraph_direction')));
      expect(documentJson, isNot(contains('runs')));
      expect(documentJson, isNot(contains('kashida_policy')));
    });

    test('T08-08 authored U+0640 survives document serialization exactly', () {
      final restored = ExamDocument.fromMap(_documentWithText(_manualTatweel).toMap());
      final value = restored.pages.single.elements.single.content;

      expect(value, _manualTatweel);
      expect(value.runes.where((rune) => rune == 0x0640).length, 3);
    });

    testWidgets('T07-01 RTL TextField accepts mixed Arabic and Latin text',
        (tester) async {
      final controller = TextEditingController();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Directionality(
              textDirection: TextDirection.rtl,
              child: TextField(
                controller: controller,
                textAlign: TextAlign.right,
              ),
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), _mixedParagraph);
      await tester.pump();

      expect(controller.text, _mixedParagraph);
      expect(controller.selection.baseOffset, _mixedParagraph.length);
      expect(controller.selection.extentOffset, _mixedParagraph.length);
      await tester.pumpWidget(const SizedBox());
      controller.dispose();
    });

    testWidgets('T04-01 manual Tatweel is preserved by the editable field',
        (tester) async {
      final controller = TextEditingController();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Directionality(
              textDirection: TextDirection.rtl,
              child: TextField(controller: controller),
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), _manualTatweel);
      await tester.pump();

      expect(controller.text, _manualTatweel);
      expect(controller.text.runes.where((rune) => rune == 0x0640).length, 3);
      await tester.pumpWidget(const SizedBox());
      controller.dispose();
    });

    testWidgets('NATIVE-EDIT-01 TextField accepts precomposed Arabic with tashkeel',
        (tester) async {
      final controller = TextEditingController();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Directionality(
              textDirection: TextDirection.rtl,
              child: TextField(controller: controller),
            ),
          ),
        ),
      );

      const committedText = 'السَّلَامُ عَلَيْكُمْ';
      await tester.enterText(find.byType(TextField), committedText);
      await tester.pump();

      expect(controller.text, committedText);
      expect(controller.value.composing.isCollapsed, isTrue);
      await tester.pumpWidget(const SizedBox());
      controller.dispose();
    });

    test('T01-02 right-joining Arabic letters remain measurable in context', () {
      const text = 'بابٌ نورٌ';
      final painter = _layout(text);

      expect(painter.text!.toPlainText(), text);
      expect(painter.computeLineMetrics(), isNotEmpty);
    });

    test('T01-03 non-joining Arabic letters preserve their authored sequence', () {
      const text = 'درس زار ورد';
      final painter = _layout(text);

      expect(painter.text!.toPlainText(), text);
      expect(painter.height, greaterThan(0));
    });

    test('T01-05 shadda and vowel marks remain in the shaped text source', () {
      const text = 'الشَّمْسُ مُشْرِقَةٌ';
      final painter = _layout(text);

      expect(painter.text!.toPlainText(), text);
      expect(text.runes, contains(0x0651));
      expect(text.runes, contains(0x064E));
      expect(painter.computeLineMetrics(), isNotEmpty);
    });

    test('T02-04 email address remains exact inside an RTL paragraph', () {
      const text = 'للتواصل exam.editor@example.com ثم تابع السؤال.';
      final painter = _layout(text);

      expect(painter.text!.toPlainText(), text);
      expect(text, contains('exam.editor@example.com'));
    });

    test('T02-09 mixed-script source survives schema v1 persistence', () {
      final source = 'السؤال عن Flutter وPDF ثم 123';
      final restored = ExamDocument.fromMap(_documentWithText(source).toMap());

      expect(restored.pages.single.elements.single.content, source);
      expect(restored.schemaVersion, 1);
    });

    test('T03-02 European digits remain unchanged in RTL source', () {
      const text = 'النتيجة 2026 والعدد 12345';
      final painter = _layout(text);

      expect(painter.text!.toPlainText(), text);
      expect(text, contains('2026'));
      expect(text, contains('12345'));
    });

    test('T03-03 mixed digit systems are not normalized', () {
      const text = '١٢٣ ثم 123 ثم ۱۲۳';
      final restored = ExamDocument.fromMap(_documentWithText(text).toMap());

      expect(restored.pages.single.elements.single.content, text);
      expect(text.runes.where((rune) => rune >= 0x0660 && rune <= 0x0669),
          hasLength(3));
      expect(text.runes.where((rune) => rune >= 0x06F0 && rune <= 0x06F9),
          hasLength(3));
    });

    test('T03-05 decimal values remain exact in mixed-direction text', () {
      const text = 'القيمة 12.75 ثم 0.5';
      final painter = _layout(text);

      expect(painter.text!.toPlainText(), text);
      expect(text, contains('12.75'));
      expect(text, contains('0.5'));
    });

    test('T03-06 negative numeric expressions retain the minus sign', () {
      const text = 'درجة الحرارة -5.5 والفرق -12';
      final painter = _layout(text);

      expect(painter.text!.toPlainText(), text);
      expect(text, contains('-5.5'));
      expect(text, contains('-12'));
    });

    test('T03-09 fractions and slash expressions remain source-exact', () {
      const text = 'النسبة 3/4 والقياس 1/2';
      final restored = ExamDocument.fromMap(_documentWithText(text).toMap());

      expect(restored.pages.single.elements.single.content, text);
    });

    test('T05-01 fixed-width measurement returns a bounded nonzero width', () {
      final painter = _layout(_arabicParagraph, maxWidth: 260);

      expect(painter.width, greaterThan(0));
      expect(painter.width, lessThanOrEqualTo(260));
      expect(painter.height, greaterThan(0));
    });

    test('T05-02 multi-line metrics agree with the rendered paragraph height', () {
      final painter = _layout(List.filled(5, _arabicParagraph).join(' '),
          maxWidth: 230);
      final metrics = painter.computeLineMetrics();

      expect(metrics.length, greaterThan(1));
      expect(metrics.every((line) => line.height > 0), isTrue);
      expect(painter.height, greaterThanOrEqualTo(metrics.first.height));
    });

    test('T05-04 wider columns do not create more wrapped lines', () {
      final narrow = _layout(_arabicParagraph, maxWidth: 150);
      final wide = _layout(_arabicParagraph, maxWidth: 420);

      expect(
        wide.computeLineMetrics().length,
        lessThanOrEqualTo(narrow.computeLineMetrics().length),
      );
    });

    test('T05-07 leading and trailing whitespace remain in source text', () {
      const text = '  نص عربي مع مسافات  ';
      final painter = _layout(text);

      expect(painter.text!.toPlainText(), text);
    });

    test('T05-09 larger font size increases line-box height', () {
      final small = _layout(_arabicParagraph, maxWidth: 280, fontSize: 14);
      final large = _layout(_arabicParagraph, maxWidth: 280, fontSize: 22);

      expect(large.height, greaterThan(small.height));
      expect(large.computeLineMetrics().first.height,
          greaterThan(small.computeLineMetrics().first.height));
    });

    test('T08-03 schema v1 save does not add proposed text-engine fields', () {
      final encoded = _documentWithText(_mixedParagraph).toMap();
      final json = encoded['document_json']! as String;

      expect(json, contains(_mixedParagraph));
      expect(json, isNot(contains('paragraph_direction')));
      expect(json, isNot(contains('inline_runs')));
      expect(json, isNot(contains('kashida_policy')));
    });

    test('T08-04 schema v1 close/reopen round-trip preserves mixed text', () {
      final original = _documentWithText(_mixedParagraph);
      final reopened = ExamDocument.fromMap(original.toMap());

      expect(reopened.schemaVersion, 1);
      expect(reopened.pages.single.elements.single.content, _mixedParagraph);
      expect(reopened.pages.single.elements.single.textAlignment, 'right');
    });
  });
}
