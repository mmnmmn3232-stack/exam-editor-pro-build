import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const arabicParagraph =
      'السؤال الأول: اشرح العلاقة بين الكتلة والطاقة E = mc²، ثم اذكر مثالًا. '
      'مع ملاحظة أن 12 × 3 = 36 وأن الرمز (A-B) يبقى واضحًا.';

  test('PoC: Arabic RTL paragraph wraps and measures within the A4 content width', () {
    final painter = TextPainter(
      text: const TextSpan(
        text: arabicParagraph,
        style: TextStyle(fontSize: 16, height: 1.45),
      ),
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
    )..layout(maxWidth: 260);

    expect(painter.width, lessThanOrEqualTo(260));
    expect(painter.height, greaterThan(0));
    expect(painter.computeLineMetrics().length, greaterThan(1));
    expect(painter.didExceedMaxLines, isFalse);
  });

  test('PoC: styled runs retain a single measurable RTL paragraph', () {
    final painter = TextPainter(
      text: const TextSpan(
        children: [
          TextSpan(text: 'النص العربي '),
          TextSpan(
            text: 'English 123',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          TextSpan(text: ' ثم العربية مع التشكيل: مُعَلِّم.'),
        ],
      ),
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
    )..layout(maxWidth: 320);

    expect(painter.width, lessThanOrEqualTo(320));
    expect(painter.height, greaterThan(0));
    expect(painter.computeLineMetrics(), isNotEmpty);
  });

  testWidgets('PoC: RTL editable field accepts Arabic and mixed Latin text',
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
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
          ),
        ),
      ),
    );

    const value = 'سؤال ١ — Flutter / PDF';
    await tester.enterText(find.byType(TextField), value);
    await tester.pump();

    expect(controller.text, value);
    expect(controller.selection.baseOffset, value.length);
    expect(controller.selection.extentOffset, value.length);
  });
}
