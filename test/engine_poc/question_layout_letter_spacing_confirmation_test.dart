// ignore_for_file: prefer_interpolation_to_compose_strings
// Diagnostic-only confirmation of inherited letterSpacing in the production-like path.
// Width is fixed at 437. Horizontal and vertical residuals are reported separately.
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';

const fixtures = <(String, String)>[
  ('T05-02', 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.'),
  ('T05-03', 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.'),
];
const paragraphKey = Key('letter-spacing-confirmation');
const renderWidth = 437.0;
const effectiveLetterSpacing = 0.25;
const lineHeight = 1.45;
const verticalPadding = 12.0;

Widget productionTree(String value, double fontSize) => MaterialApp(
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: Scaffold(
    body: Center(
      child: SizedBox(
        width: 475,
        child: Container(
          padding: const EdgeInsets.all(5),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: SizedBox(
              width: double.infinity,
              child: Text(
                value, key: paragraphKey,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.black, fontSize: fontSize,
                  fontWeight: FontWeight.normal,
                  fontStyle: FontStyle.normal, height: lineHeight,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  ),
);

TextPainter questionPainter(String value, double fontSize,
    {double? letterSpacing}) => TextPainter(
  text: TextSpan(
    text: value,
    style: TextStyle(
      fontSize: fontSize, height: lineHeight,
      fontWeight: FontWeight.normal, fontStyle: FontStyle.normal,
      letterSpacing: letterSpacing,
    ),
  ),
  textDirection: TextDirection.rtl,
  textAlign: TextAlign.right,
)..layout(maxWidth: renderWidth);

TextPainter exactPainter(RenderParagraph paragraph) => TextPainter(
  text: paragraph.text, textDirection: paragraph.textDirection,
  textAlign: paragraph.textAlign, textScaler: paragraph.textScaler,
  maxLines: paragraph.maxLines, locale: paragraph.locale,
  strutStyle: paragraph.strutStyle, textWidthBasis: paragraph.textWidthBasis,
  textHeightBehavior: paragraph.textHeightBehavior,
)..layout(maxWidth: paragraph.constraints.maxWidth);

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

List<TextBox> boxes(TextPainter painter, int start, int end) =>
    painter.getBoxesForSelection(
      TextSelection(baseOffset: start, extentOffset: end),
    );
List<TextBox> renderBoxes(RenderParagraph render, int start, int end) =>
    render.getBoxesForSelection(
      TextSelection(baseOffset: start, extentOffset: end),
    );

class Metrics {
  const Metrics(this.probes, this.horizontal, this.vertical, this.shape,
      this.maxDx, this.maxDy);
  final int probes, horizontal, vertical, shape;
  final double maxDx, maxDy;
}

Metrics compare(TextPainter painter, RenderParagraph render,
    List<(String, int, int)> probes) {
  var probeDiffs = 0, horizontal = 0, vertical = 0, shape = 0;
  var maxDx = 0.0, maxDy = 0.0;
  for (final probe in probes) {
    final a = boxes(painter, probe.$2, probe.$3);
    final b = renderBoxes(render, probe.$2, probe.$3);
    if (a.length != b.length) { shape++; probeDiffs++; continue; }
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
  return Metrics(probeDiffs, horizontal, vertical, shape, maxDx, maxDy);
}

void expectRepeatable(TextPainter a, TextPainter b,
    List<(String, int, int)> probes) {
  for (final probe in probes) {
    final x = boxes(a, probe.$2, probe.$3);
    final y = boxes(b, probe.$2, probe.$3);
    expect(x.length, y.length, reason: probe.$1);
    for (var i = 0; i < x.length; i++) {
      expect(x[i].left, closeTo(y[i].left, 0.001));
      expect(x[i].right, closeTo(y[i].right, 0.001));
      expect(x[i].top, closeTo(y[i].top, 0.001));
      expect(x[i].bottom, closeTo(y[i].bottom, 0.001));
    }
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final fixture in fixtures) {
    for (final fontSize in <double>[15, 18]) {
      testWidgets('letterSpacing confirmation ' + fixture.$1 +
          ' font=' + fontSize.toString() + ' width=437', (tester) async {
        final value = fixture.$2;
        await tester.pumpWidget(productionTree(value, fontSize));
        final render = tester.renderObject<RenderParagraph>(
          find.byKey(paragraphKey),
        );
        expect(render.constraints.maxWidth, renderWidth);
        final effective = render.text.style!;
        expect(effective.letterSpacing, effectiveLetterSpacing);

        final probes = makeProbes(value);
        final exact = exactPainter(render);
        for (final probe in probes) {
          expect(boxes(exact, probe.$2, probe.$3),
              renderBoxes(render, probe.$2, probe.$3),
              reason: 'positive control ' + probe.$1);
        }

        final baseline = questionPainter(value, fontSize);
        final baseline2 = questionPainter(value, fontSize);
        final candidate = questionPainter(value, fontSize,
            letterSpacing: effectiveLetterSpacing);
        final candidate2 = questionPainter(value, fontSize,
            letterSpacing: effectiveLetterSpacing);
        expectRepeatable(baseline, baseline2, probes);
        expectRepeatable(candidate, candidate2, probes);

        final productionHeight = QuestionLayout.measureHeight(
          value, fontSize, maxWidth: renderWidth, isBold: false,
          isItalic: false, textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
        );
        expect(productionHeight,
            closeTo(baseline.height + verticalPadding, 0.001));

        final base = compare(baseline, render, probes);
        final spaced = compare(candidate, render, probes);
        debugPrint('[letter-spacing-confirm ' + fixture.$1 +
          ' font=' + fontSize.toString() + '] width=' +
          render.constraints.maxWidth.toString() + ' effective=' +
          effectiveLetterSpacing.toString() + ' productionHeight=' +
          productionHeight.toStringAsFixed(3) + ' renderHeight=' +
          render.size.height.toStringAsFixed(3));
        debugPrint('[letter-spacing-baseline ' + fixture.$1 +
          ' font=' + fontSize.toString() + '] lines=' +
          baseline.computeLineMetrics().length.toString() + ' probeDiffs=' +
          base.probes.toString() + '/' + probes.length.toString() +
          ' horizontal=' + base.horizontal.toString() +
          ' vertical=' + base.vertical.toString() + ' shape=' +
          base.shape.toString() + ' maxDx=' + base.maxDx.toStringAsFixed(3) +
          ' maxDy=' + base.maxDy.toStringAsFixed(3));
        debugPrint('[letter-spacing-candidate ' + fixture.$1 +
          ' font=' + fontSize.toString() + '] lines=' +
          candidate.computeLineMetrics().length.toString() + ' probeDiffs=' +
          spaced.probes.toString() + '/' + probes.length.toString() +
          ' horizontal=' + spaced.horizontal.toString() +
          ' vertical=' + spaced.vertical.toString() + ' shape=' +
          spaced.shape.toString() + ' maxDx=' + spaced.maxDx.toStringAsFixed(3) +
          ' maxDy=' + spaced.maxDy.toStringAsFixed(3) + ' heightDelta=' +
          (candidate.height - baseline.height).toStringAsFixed(3));

        baseline.dispose(); baseline2.dispose();
        candidate.dispose(); candidate2.dispose(); exact.dispose();
      });
    }
  }
}
