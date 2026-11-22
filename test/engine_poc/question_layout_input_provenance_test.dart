// ignore_for_file: prefer_interpolation_to_compose_strings
// Diagnostic-only input-provenance test.
// Compares the exact TextPainter inputs created by QuestionLayout with the
// effective inputs exposed by the live production-like RenderParagraph.
// No candidate style mutation (including letterSpacing) is performed.
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';

const fixtures = <(String, String)>[
  ('T05-02', 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.'),
  ('T05-03', 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.'),
];
const paragraphKey = Key('input-provenance-paragraph');
const elementWidth = 475.0;
const outerHorizontalPadding = 10.0;
const questionHorizontalPadding = 28.0;
const measurementHorizontalInset = 34.0;
const measurementWidth = elementWidth - measurementHorizontalInset;
const renderWidth = elementWidth - outerHorizontalPadding -
    questionHorizontalPadding;
const lineHeight = QuestionLayout.lineHeight;

Widget productionTree(String value, double fontSize) => MaterialApp(
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: Scaffold(
    body: Center(
      child: SizedBox(
        width: elementWidth,
        child: Container(
          padding: const EdgeInsets.all(5),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: SizedBox(
              width: double.infinity,
              child: Text(
                value,
                key: paragraphKey,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: fontSize,
                  fontWeight: FontWeight.normal,
                  fontStyle: FontStyle.normal,
                  height: lineHeight,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  ),
);

TextStyle measurementStyle(double fontSize) => TextStyle(
  fontSize: fontSize,
  height: lineHeight,
  fontWeight: FontWeight.normal,
  fontStyle: FontStyle.normal,
);

TextPainter measurementPainter(String value, double fontSize) => TextPainter(
  text: TextSpan(text: value, style: measurementStyle(fontSize)),
  textDirection: TextDirection.rtl,
  textAlign: TextAlign.right,
)..layout(maxWidth: measurementWidth);

TextPainter renderInputPainter(RenderParagraph render) => TextPainter(
  text: render.text,
  textDirection: render.textDirection,
  textAlign: render.textAlign,
  textScaler: render.textScaler,
  maxLines: render.maxLines,
  locale: render.locale,
  strutStyle: render.strutStyle,
  textWidthBasis: render.textWidthBasis,
  textHeightBehavior: render.textHeightBehavior,
)..layout(maxWidth: render.constraints.maxWidth);

List<(String, int, int)> makeProbes(String value) {
  final result = <(String, int, int)>[];
  for (final match in RegExp(r'\S+').allMatches(value)) {
    result.add(('word:' + match.group(0)!, match.start, match.end));
  }
  for (final mark in <String>[
    '.', ',', ':', ';', '!', '?', '،', '؛', '؟',
    '(', ')', '[', ']', '{', '}', '"', '%',
  ]) {
    var from = 0;
    while (true) {
      final index = value.indexOf(mark, from);
      if (index < 0) break;
      result.add(('punct:' + mark, index, index + mark.length));
      from = index + mark.length;
    }
  }
  return result;
}

List<TextBox> painterBoxes(TextPainter painter, int start, int end) =>
    painter.getBoxesForSelection(
      TextSelection(baseOffset: start, extentOffset: end),
    );

List<TextBox> renderBoxes(RenderParagraph render, int start, int end) =>
    render.getBoxesForSelection(
      TextSelection(baseOffset: start, extentOffset: end),
    );

void expectGeometryMatches(
  TextPainter painter,
  RenderParagraph render,
  List<(String, int, int)> probes,
  String label,
) {
  for (final probe in probes) {
    final expected = renderBoxes(render, probe.$2, probe.$3);
    final actual = painterBoxes(painter, probe.$2, probe.$3);
    expect(actual.length, expected.length, reason: '$label ${probe.$1}');
    for (var i = 0; i < actual.length; i++) {
      expect(actual[i].left, closeTo(expected[i].left, 0.02),
          reason: '$label ${probe.$1} left');
      expect(actual[i].right, closeTo(expected[i].right, 0.02),
          reason: '$label ${probe.$1} right');
      expect(actual[i].top, closeTo(expected[i].top, 0.02),
          reason: '$label ${probe.$1} top');
      expect(actual[i].bottom, closeTo(expected[i].bottom, 0.02),
          reason: '$label ${probe.$1} bottom');
    }
  }
}

class GeometryMetrics {
  const GeometryMetrics(this.probes, this.horizontal, this.vertical,
      this.shape, this.maxDx, this.maxDy);
  final int probes, horizontal, vertical, shape;
  final double maxDx, maxDy;
}

GeometryMetrics compareMeasurement(
  TextPainter painter,
  RenderParagraph render,
  List<(String, int, int)> probes,
) {
  var probeDiffs = 0;
  var horizontal = 0;
  var vertical = 0;
  var shape = 0;
  var maxDx = 0.0;
  var maxDy = 0.0;
  for (final probe in probes) {
    final a = painterBoxes(painter, probe.$2, probe.$3);
    final b = renderBoxes(render, probe.$2, probe.$3);
    if (a.length != b.length) {
      shape++;
      probeDiffs++;
      continue;
    }
    var changed = false;
    for (var i = 0; i < a.length; i++) {
      final dx = [
        (a[i].left - b[i].left).abs(),
        (a[i].right - b[i].right).abs(),
      ].reduce((x, y) => x > y ? x : y);
      final dy = [
        (a[i].top - b[i].top).abs(),
        (a[i].bottom - b[i].bottom).abs(),
      ].reduce((x, y) => x > y ? x : y);
      if (dx > 0.02) { horizontal++; changed = true; }
      if (dy > 0.02) { vertical++; changed = true; }
      if (dx > maxDx) maxDx = dx;
      if (dy > maxDy) maxDy = dy;
    }
    if (changed) probeDiffs++;
  }
  return GeometryMetrics(
    probeDiffs, horizontal, vertical, shape, maxDx, maxDy,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final fixture in fixtures) {
    for (final fontSize in <double>[15, 18]) {
      testWidgets(
        'input provenance ${fixture.$1} font=$fontSize measure=441 render=437',
        (tester) async {
          final value = fixture.$2;
          await tester.pumpWidget(productionTree(value, fontSize));
          final render = tester.renderObject<RenderParagraph>(
            find.byKey(paragraphKey),
          );

          final renderText = render.text.toPlainText();
          final sourceTextMatches = renderText == value;
          final renderStyle = render.text.style;
          final productionStyle = measurementStyle(fontSize);
          final styleMatches = renderStyle == productionStyle;
          final widthMatches = render.constraints.maxWidth == renderWidth;
          final measurementWidthMatches = measurementWidth == 441.0;

          final probes = makeProbes(value);
          final productionPainter = measurementPainter(value, fontSize);
          final actualInputPainter = renderInputPainter(render);

          final measurementMetrics = compareMeasurement(
            productionPainter, render, probes,
          );

          final productionHeight = QuestionLayout.measureHeight(
            value,
            fontSize,
            maxWidth: measurementWidth,
            isBold: false,
            isItalic: false,
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
          );

          debugPrint(
            '[input-provenance ${fixture.$1} font=$fontSize] '
            'sourceLength=${value.length} renderLength=${renderText.length} '
            'sourceTextMatches=$sourceTextMatches '
            'sourceCodePoints=${value.runes.join(",")} '
            'renderCodePoints=${renderText.runes.join(",")}',
          );
          debugPrint(
            '[input-provenance-style ${fixture.$1} font=$fontSize] '
            'styleMatches=$styleMatches '
            'productionStyle=$productionStyle '
            'renderEffectiveStyle=$renderStyle',
          );
          debugPrint(
            '[input-provenance-config ${fixture.$1} font=$fontSize] '
            'widthMatches=$widthMatches '
            'renderConstraints=${render.constraints} '
            'renderWidth=${render.constraints.maxWidth} '
            'measurementInset=$measurementHorizontalInset '
            'measurementWidth=$measurementWidth '
            'direction=${render.textDirection}/TextDirection.rtl '
            'alignment=${render.textAlign}/TextAlign.right '
            'textScaler=${render.textScaler} '
            'maxLines=${render.maxLines} locale=${render.locale} '
            'strutStyle=${render.strutStyle} '
            'textWidthBasis=${render.textWidthBasis} '
            'textHeightBehavior=${render.textHeightBehavior}',
          );
          debugPrint(
            '[input-provenance-height ${fixture.$1} font=$fontSize] '
            'productionHelper=${productionHeight.toStringAsFixed(3)} '
            'productionPainter=${productionPainter.height.toStringAsFixed(3)} '
            'renderHeight=${render.size.height.toStringAsFixed(3)} '
            'helperMinusPainter='
            '${(productionHeight - productionPainter.height).toStringAsFixed(3)} '
            'renderInputPainterHeight='
            '${actualInputPainter.height.toStringAsFixed(3)} '
            'measurementLines=${productionPainter.computeLineMetrics().length} '
            'renderInputLines=${actualInputPainter.computeLineMetrics().length} '
            'probeDiffs=${measurementMetrics.probes}/${probes.length} '
            'horizontalDiffs=${measurementMetrics.horizontal} '
            'verticalDiffs=${measurementMetrics.vertical} '
            'shapeDiffs=${measurementMetrics.shape} '
            'maxDx=${measurementMetrics.maxDx.toStringAsFixed(3)} '
            'maxDy=${measurementMetrics.maxDy.toStringAsFixed(3)}',
          );

          // The exact RenderParagraph input reconstruction is the positive
          // control. If this fails, the measurement/render comparison is not
          // interpretable and the test must fail rather than infer a cause.
          expect(sourceTextMatches, isTrue);
          expect(widthMatches, isTrue);
          expect(measurementWidthMatches, isTrue);
          expect(render.textDirection, TextDirection.rtl);
          expect(render.textAlign, TextAlign.right);
          expect(actualInputPainter.height, closeTo(render.size.height, 0.02));
          expectGeometryMatches(
            actualInputPainter, render, probes, 'RenderParagraph positive control',
          );

          // Record, but do not force, text-style parity. A mismatch here is
          // evidence of different inputs, not yet proof of causality.
          final productionDiffs = <String>[];
          if (!styleMatches) productionDiffs.add('TextStyle');
          if (render.textScaler != TextScaler.noScaling) {
            productionDiffs.add('textScaler');
          }
          if (render.maxLines != null) productionDiffs.add('maxLines');
          if (render.locale != null) productionDiffs.add('locale');
          if (render.strutStyle != null) productionDiffs.add('strutStyle');
          if (render.textHeightBehavior != null) {
            productionDiffs.add('textHeightBehavior');
          }
          if (render.textWidthBasis != TextWidthBasis.parent) {
            productionDiffs.add('textWidthBasis');
          }
          debugPrint(
            '[input-provenance-summary ${fixture.$1} font=$fontSize] '
            'differentInputFields=${productionDiffs.isEmpty ? "none-detected" : productionDiffs.join(",")} '
            'productionProbeCount=${probes.length}',
          );

          productionPainter.dispose();
          actualInputPainter.dispose();
        },
      );
    }
  }
}
