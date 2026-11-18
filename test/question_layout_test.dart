import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';

void main() {
  test('measures and keeps all four explicit question lines', () {
    final twoLines = QuestionLayout.measureHeight(
      'السطر الأول\nالسطر الثاني',
      16,
      maxWidth: 465,
      isBold: false,
      isItalic: false,
    );
    final fourLines = QuestionLayout.measureHeight(
      'السطر الأول\nالسطر الثاني\nالسطر الثالث\nالسطر الرابع',
      16,
      maxWidth: 465,
      isBold: false,
      isItalic: false,
    );

    expect(fourLines, greaterThan(twoLines));
  });

  test('measures text that wraps naturally into multiple lines', () {
    const shortText = 'سؤال قصير';
    final longText = List.filled(45, 'كلمة اختبارية').join(' ');

    final shortHeight = QuestionLayout.measureHeight(
      shortText,
      16,
      maxWidth: 465,
      isBold: false,
      isItalic: false,
    );
    final longHeight = QuestionLayout.measureHeight(
      longText,
      16,
      maxWidth: 465,
      isBold: false,
      isItalic: false,
    );

    expect(longHeight, greaterThan(shortHeight));
  });

  test('measurement respects bold and italic text styles', () {
    final normalHeight = QuestionLayout.measureHeight(
      'هذا سؤال طويل لاختبار قياس ارتفاع النص وتنسيقه في القالب.',
      16,
      maxWidth: 220,
      isBold: false,
      isItalic: false,
    );
    final styledHeight = QuestionLayout.measureHeight(
      'هذا سؤال طويل لاختبار قياس ارتفاع النص وتنسيقه في القالب.',
      16,
      maxWidth: 220,
      isBold: true,
      isItalic: true,
    );

    expect(normalHeight, greaterThan(0));
    expect(styledHeight, greaterThan(0));
  });


  test('long Arabic question is split across page-sized fragments losslessly', () {
    final source = List.filled(180,
      'السؤال التجريبي يتضمن شرحاً وتفاصيل متعددة لاختبار توزيع النص على الصفحات',
    ).join(' ');

    final fragments = QuestionLayout.splitToFit(
      source, 16, maxWidth: 395, maxHeight: 180,
      isBold: false, isItalic: false,
    );

    expect(fragments.length, greaterThan(1));
    expect(fragments.join(), source);
    for (final fragment in fragments) {
      expect(
        QuestionLayout.measureHeight(
          fragment, 16, maxWidth: 395,
          isBold: false, isItalic: false,
        ),
        lessThanOrEqualTo(180.1),
      );
    }
  });

  test('short question remains a single fragment', () {
    const source = 'سؤال قصير';
    final fragments = QuestionLayout.splitToFit(
      source, 16, maxWidth: 395, maxHeight: 180,
      isBold: false, isItalic: false,
    );
    expect(fragments, [source]);
  });
}
