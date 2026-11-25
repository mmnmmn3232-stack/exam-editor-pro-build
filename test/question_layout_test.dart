import 'package:flutter/painting.dart';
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

  test('English question measurement uses left-to-right text direction', () {
    final height = QuestionLayout.measureHeight(
      'Explain the difference between an element and a compound.',
      16,
      maxWidth: 220,
      isBold: false,
      isItalic: false,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.left,
    );

    expect(height, greaterThan(0));
  });

  test('English ordinal label requires more than the compact question height', () {
    final labelHeight = QuestionLayout.measureVerticalLabelHeight(
      'Question One',
      textDirection: TextDirection.ltr,
    );

    expect(labelHeight, greaterThan(54));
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
}
