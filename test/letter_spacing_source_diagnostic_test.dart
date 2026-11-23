import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';

void main() {
  testWidgets(
    'captures inherited render style and the QuestionLayout TextPainter style mirror',
    (tester) async {
      const question =
          'Explain the difference between an element and a compound.';
      const fontSize = 15.0;

      TextStyle? capturedDefaultStyle;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en', 'US'),
          theme: ThemeData(fontFamily: 'Arial'),
          home: Scaffold(
            body: Builder(
              builder: (context) {
                capturedDefaultStyle = DefaultTextStyle.of(context).style;

                // Keep this TextStyle construction aligned with the question
                // branch in ExamEditorPage._elementContent (production source).
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );

      // Mount the production-equivalent Text under the same inherited context.
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en', 'US'),
          theme: ThemeData(fontFamily: 'Arial'),
          home: Scaffold(
            body: Builder(
              builder: (context) {
                capturedDefaultStyle = DefaultTextStyle.of(context).style;
                return Text(
                  question,
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: fontSize,
                    fontWeight: FontWeight.normal,
                    fontStyle: FontStyle.normal,
                    height: 1.45,
                  ),
                );
              },
            ),
          ),
        ),
      );

      final paragraph = tester.renderObject<RenderParagraph>(
        find.text(question),
      );
      final renderSpan = paragraph.text as TextSpan;
      final renderStyle = renderSpan.style!;
      final defaultStyle = capturedDefaultStyle!;

      // QuestionLayout.measureHeight creates this TextSpan/TextStyle locally.
      // This is an exact source-level mirror: the local object is not exposed
      // by QuestionLayout, so the test cannot inspect that private instance.
      final painter = TextPainter(
        text: TextSpan(
          text: question,
          style: const TextStyle(
            fontSize: fontSize,
            height: QuestionLayout.lineHeight,
            fontWeight: FontWeight.normal,
            fontStyle: FontStyle.normal,
          ),
        ),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.left,
      )..layout(maxWidth: 441);
      final painterSpan = painter.text as TextSpan;
      final painterStyle = painterSpan.style!;

      String describe(TextStyle style) =>
          'letterSpacing=${style.letterSpacing}, '
          'fontFamily=${style.fontFamily}, '
          'fontSize=${style.fontSize}, height=${style.height}';

      // These lines are the primary CI artifact for the diagnostic.
      // ignore: avoid_print
      print('[LETTER-SPACING-DIAGNOSTIC] question="$question"');
      // ignore: avoid_print
      print('[LETTER-SPACING-DIAGNOSTIC] DefaultTextStyle: ${describe(defaultStyle)}');
      // ignore: avoid_print
      print('[LETTER-SPACING-DIAGNOSTIC] RenderParagraph TextSpan: ${describe(renderStyle)}');
      // ignore: avoid_print
      print('[LETTER-SPACING-DIAGNOSTIC] QuestionLayout TextPainter source mirror: ${describe(painterStyle)}');

      // Exercise the actual production measurement path with the same string.
      final measuredHeight = QuestionLayout.measureHeight(
        question,
        fontSize,
        maxWidth: 441,
        isBold: false,
        isItalic: false,
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.left,
      );

      expect(measuredHeight, greaterThan(0));
      expect(renderStyle.fontSize, fontSize);
      expect(renderStyle.height, QuestionLayout.lineHeight);
      expect(painterStyle.fontSize, fontSize);
      expect(painterStyle.height, QuestionLayout.lineHeight);
    },
  );
}
