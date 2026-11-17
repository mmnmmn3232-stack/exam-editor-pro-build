import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';

void main() {
  test('accepts a question that fits within two lines', () {
    final height = QuestionLayout.measureHeight(
      'السؤال الأول؟\nأكمل الإجابة.',
      16,
      maxWidth: 465,
      isBold: false,
      isItalic: false,
    );

    expect(height, greaterThan(0));
  });

  test('rejects a question with more than two explicit lines', () {
    expect(
      () => QuestionLayout.measureHeight(
        'السطر الأول\nالسطر الثاني\nالسطر الثالث',
        16,
        maxWidth: 465,
        isBold: false,
        isItalic: false,
      ),
      throwsA(isA<StateError>()),
    );
  });

  test('rejects a question that wraps beyond two lines', () {
    final longText = List.filled(80, 'كلمة طويلة للاختبار').join(' ');
    expect(
      () => QuestionLayout.measureHeight(
        longText,
        16,
        maxWidth: 465,
        isBold: false,
        isItalic: false,
      ),
      throwsA(isA<StateError>()),
    );
  });
}
