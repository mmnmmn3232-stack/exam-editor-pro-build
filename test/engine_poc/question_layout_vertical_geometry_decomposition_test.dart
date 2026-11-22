// ignore_for_file: deprecated_member_use
// Vertical-geometry decomposition for the production-mirroring TextPainter path.
// This test does not mutate production code or repeat individual TextStyle isolation.
import 'dart:ui' show LineMetrics;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

const _fixtures = <(String, String)>[
  ('T05-02', 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.'),
  ('T05-03', 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.'),
];
const _paragraphWidth = 475.0;
const _measurementWidth = 441.0;
const _renderWidth = 437.0;
const _tolerance = 0.02;

ExamDocument _document(String value, double fontSize) => ExamDocument(
  id: 'production-mirror-vertical-geometry',
  title: 'Diagnostic',
  subject: '',
  createdAt: DateTime(2026),
  examLanguage: 'ar',
  pages: [
    ExamPage(elements: [
      ExamElement(
        id: 'question-1',
        type: 'question',
        x: 58,
        y: 265.5,
        width: _paragraphWidth,
        height: QuestionLayout.measureHeight(
          value,
          fontSize,
          maxWidth: _measurementWidth,
          isBold: false,
          isItalic: false,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
        ),
        content: value,
        fontSize: fontSize,
      ),
    ]),
  ],
);

Widget _productionPage(String value, double fontSize) => MaterialApp(
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: ExamEditorPage(document: _document(value, fontSize)),
);

TextStyle _measurementStyle(double fontSize) => TextStyle(
  fontSize: fontSize,
  height: QuestionLayout.lineHeight,
  fontWeight: FontWeight.normal,
  fontStyle: FontStyle.normal,
);

TextPainter _painter(
  RenderParagraph render, {
  required String value,
  required TextStyle style,
  required Locale? locale,
}) => TextPainter(
  text: TextSpan(text: value, style: style),
  textDirection: render.textDirection,
  textAlign: render.textAlign,
  textScaler: render.textScaler,
  maxLines: render.maxLines,
  locale: locale,
  strutStyle: render.strutStyle,
  textWidthBasis: render.textWidthBasis,
  textHeightBehavior: render.textHeightBehavior,
)..layout(maxWidth: _renderWidth);

TextPainter _exactMirror(RenderParagraph render) => TextPainter(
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

List<(int, int)> _ranges(String value) {
  final result = <(int, int)>[
    for (final match in RegExp(r'\\S+').allMatches(value))
      (match.start, match.end),
  ];
  for (final mark in <String>[
    '.', ',', ':', ';', '!', '?', '،', '؛', '؟', '(', ')', '[', ']', '"', '%',
  ]) {
    var from = 0;
    while (true) {
      final index = value.indexOf(mark, from);
      if (index < 0) break;
      result.add((index, index + mark.length));
      from = index + mark.length;
    }
  }
  return result;
}

Map<String, double> _lineMetric(LineMetrics line) => {
  'baseline': line.baseline,
  'ascent': line.ascent,
  'descent': line.descent,
  'unscaledAscent': line.unscaledAscent,
  'height': line.height,
  'leading': line.leading,
  'width': line.width,
  'left': line.left,
};

double _maxMetricDelta(List<LineMetrics> a, List<LineMetrics> b) {
  if (a.length != b.length) return double.infinity;
  var maxDelta = 0.0;
  for (var i = 0; i < a.length; i++) {
    final left = _lineMetric(a[i]);
    final right = _lineMetric(b[i]);
    for (final key in left.keys) {
      final delta = (left[key]! - right[key]!).abs();
      if (delta > maxDelta) maxDelta = delta;
    }
  }
  return maxDelta;
}

void _assertRenderMetricPositiveControl(
  List<LineMetrics> exact,
  List<LineMetrics> render,
) {
  expect(exact.length, render.length, reason: 'exact/render line count');
  expect(
    _maxMetricDelta(exact, render),
    lessThanOrEqualTo(_tolerance),
    reason: 'exact TextPainter line metrics must match RenderParagraph',
  );
}

({int probes, int boxes, int verticalBoxes, double maxDy}) _verticalBoxDelta(
  TextPainter candidate,
  TextPainter exact,
  String value,
) {
  var probes = 0;
  var boxes = 0;
  var verticalBoxes = 0;
  var maxDy = 0.0;
  for (final range in _ranges(value)) {
    if (range.$1 == range.$2) continue;
    final selection = TextSelection(
      baseOffset: range.$1,
      extentOffset: range.$2,
    );
    final a = candidate.getBoxesForSelection(selection);
    final b = exact.getBoxesForSelection(selection);
    if (a.length != b.length) {
      probes++;
      continue;
    }
    var changed = false;
    for (var i = 0; i < a.length; i++) {
      boxes++;
      final dy = [
        (a[i].top - b[i].top).abs(),
        (a[i].bottom - b[i].bottom).abs(),
      ].reduce((x, y) => x > y ? x : y);
      if (dy > maxDy) maxDy = dy;
      if (dy > _tolerance) {
        verticalBoxes++;
        changed = true;
      }
    }
    if (changed) probes++;
  }
  return (
    probes: probes,
    boxes: boxes,
    verticalBoxes: verticalBoxes,
    maxDy: maxDy,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final fixture in _fixtures) {
    for (final fontSize in <double>[15, 18]) {
      testWidgets(
        'Production Mirror vertical geometry decomposition ${fixture.$1} font=$fontSize',
        (tester) async {
          tester.view.physicalSize = const Size(900, 1200);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          final value = fixture.$2;
          await tester.pumpWidget(_productionPage(value, fontSize));
          final render = tester.renderObject<RenderParagraph>(find.text(value));
          expect(render.constraints.maxWidth, closeTo(_renderWidth, 0.02));

          final actualStyle = render.text.style!;
          final locale = render.locale;
          expect(locale, isNotNull);

          final baseline = _painter(
            render,
            value: value,
            style: _measurementStyle(fontSize),
            locale: locale,
          );
          final letterSpacingCandidate = _painter(
            render,
            value: value,
            style: _measurementStyle(fontSize).copyWith(
              letterSpacing: actualStyle.letterSpacing,
            ),
            locale: locale,
          );
          final exact = _exactMirror(render);

          final baselineLines = baseline.computeLineMetrics();
          final letterSpacingLines = letterSpacingCandidate.computeLineMetrics();
          final exactLines = exact.computeLineMetrics();
          final renderLines = render.computeLineMetrics();

          _assertRenderMetricPositiveControl(exactLines, renderLines);

          final baselineBoxes = _verticalBoxDelta(baseline, exact, value);
          final letterSpacingBoxes = _verticalBoxDelta(
            letterSpacingCandidate,
            exact,
            value,
          );

          debugPrint(
            '[vertical-geometry ${fixture.$1} font=$fontSize] '
            'width=${render.constraints.maxWidth} locale=$locale '
            'style=$actualStyle',
          );
          debugPrint(
            '[vertical-line-metrics ${fixture.$1} font=$fontSize] '
            'lineCounts baseline=${baselineLines.length} '
            'letterSpacing=${letterSpacingLines.length} '
            'exact=${exactLines.length} render=${renderLines.length} '
            'maxDelta baselineToExact=${_maxMetricDelta(baselineLines, exactLines).toStringAsFixed(4)} '
            'letterSpacingToExact=${_maxMetricDelta(letterSpacingLines, exactLines).toStringAsFixed(4)} '
            'exactToRender=${_maxMetricDelta(exactLines, renderLines).toStringAsFixed(4)}',
          );
          for (var i = 0; i < exactLines.length; i++) {
            debugPrint(
              '[vertical-line ${fixture.$1} font=$fontSize index=$i] '
              'baseline=${_lineMetric(baselineLines[i])} '
              'letterSpacing=${_lineMetric(letterSpacingLines[i])} '
              'exact=${_lineMetric(exactLines[i])}',
            );
          }
          debugPrint(
            '[vertical-selection-boxes ${fixture.$1} font=$fontSize] '
            'baselineToExact=$baselineBoxes '
            'letterSpacingToExact=$letterSpacingBoxes',
          );

          baseline.dispose();
          letterSpacingCandidate.dispose();
          exact.dispose();
        },
      );
    }
  }
}
