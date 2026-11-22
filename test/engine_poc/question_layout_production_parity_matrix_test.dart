// ignore_for_file: deprecated_member_use
// Diagnostic-only: compare the existing QuestionLayout measurement path
// with the actual Text/RenderParagraph path. No production code is changed.
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';

const _fixtureT0502 =
    'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, '
    'then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.';
const _fixtureT0503 =
    'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها '
    'تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.';

const _questionKey = Key('question-layout-parity-text');

Widget _renderQuestion({
  required String value,
  required double fontSize,
  required double innerWidth,
}) {
  return MaterialApp(
    theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
    home: Scaffold(
      body: Center(
        // Match the production horizontal padding: 14 logical pixels each side.
        child: SizedBox(
          width: innerWidth + 28,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: SizedBox(
              width: double.infinity,
              child: Text(
                value,
                key: _questionKey,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: fontSize,
                  fontWeight: FontWeight.normal,
                  fontStyle: FontStyle.normal,
                  height: QuestionLayout.lineHeight,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

int _selectionLineCount(List<TextBox> boxes) {
  final tops = <double>[];
  for (final box in boxes) {
    if (!tops.any((top) => (top - box.top).abs() < 0.5)) {
      tops.add(box.top);
    }
  }
  return tops.length;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final fixture in <(String, String)>[
    ('T05-02', _fixtureT0502),
    ('T05-03', _fixtureT0503),
  ]) {
    for (final fontSize in <double>[15, 18]) {
      for (final width in <double>[441, 437]) {
        testWidgets(
          'diagnostic parity ${fixture.$1}, fontSize=$fontSize, width=$width',
          (tester) async {
            await tester.pumpWidget(_renderQuestion(
              value: fixture.$2,
              fontSize: fontSize,
              innerWidth: width,
            ));

            final paragraph = tester.renderObject<RenderParagraph>(
              find.byKey(_questionKey),
            );
            final renderBoxes = paragraph.getBoxesForSelection(
              TextSelection(baseOffset: 0, extentOffset: fixture.$2.length),
            );
            final renderLineCount = _selectionLineCount(renderBoxes);

            // Rebuild TextPainter from the exact span and configuration used
            // by the live RenderParagraph. This is the engine-parity control.
            final matchedPainter = TextPainter(
              text: paragraph.text,
              textDirection: paragraph.textDirection,
              textAlign: paragraph.textAlign,
              textScaler: paragraph.textScaler,
              maxLines: paragraph.maxLines,
              locale: paragraph.locale,
              strutStyle: paragraph.strutStyle,
              textWidthBasis: paragraph.textWidthBasis,
              textHeightBehavior: paragraph.textHeightBehavior,
            )..layout(maxWidth: paragraph.constraints.maxWidth);

            final matchedLines = matchedPainter.computeLineMetrics();
            final matchedBoxes = matchedPainter.getBoxesForSelection(
              TextSelection(baseOffset: 0, extentOffset: fixture.$2.length),
            );

            // Existing production measurement implementation, unchanged.
            final currentMeasuredHeight = QuestionLayout.measureHeight(
              fixture.$2,
              fontSize,
              maxWidth: width,
              isBold: false,
              isItalic: false,
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.right,
            );

            final renderExpectedHeight =
                paragraph.size.height + QuestionLayout.verticalPadding;

            debugPrint(
              '[${fixture.$1} size=$fontSize width=$width] '
              'renderWidth=${paragraph.constraints.maxWidth} '
              'renderLines=$renderLineCount '
              'matchedPainterLines=${matchedLines.length} '
              'renderTextStyle=${paragraph.text.style} '
              'currentMeasure=$currentMeasuredHeight '
              'renderPlusPadding=$renderExpectedHeight '
              'currentDelta=${(currentMeasuredHeight - renderExpectedHeight).toStringAsFixed(3)}',
            );

            // Exact configuration parity must reproduce the live paragraph.
            expect(matchedLines.length, renderLineCount);
            expect(matchedPainter.height, closeTo(paragraph.size.height, 0.02));
            expect(matchedBoxes.length, renderBoxes.length);
            for (var i = 0; i < renderBoxes.length; i++) {
              expect(matchedBoxes[i].top, closeTo(renderBoxes[i].top, 0.02));
              expect(matchedBoxes[i].bottom, closeTo(renderBoxes[i].bottom, 0.02));
              expect(matchedBoxes[i].left, closeTo(renderBoxes[i].left, 0.02));
              expect(matchedBoxes[i].right, closeTo(renderBoxes[i].right, 0.02));
            }

            // Keep the current measurement observable without presupposing
            // that it must fail: the log records whether the paths diverge.
            expect(currentMeasuredHeight, greaterThan(0));
            expect(renderExpectedHeight, greaterThan(0));

            matchedPainter.dispose();
          },
        );
      }
    }
  }
}
