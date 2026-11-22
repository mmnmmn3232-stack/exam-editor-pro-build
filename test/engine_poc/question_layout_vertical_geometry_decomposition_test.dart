// ignore_for_file: deprecated_member_use
// Vertical-geometry decomposition for the production-mirroring TextPainter path.
// This test does not mutate production code or repeat individual TextStyle isolation.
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
    for (final match in RegExp(r'\S+').allMatches(value))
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
  'height': line.height,
  'left': line.left,
  'width': line.width,
};

const _verticalMetricKeys = <String>['baseline', 'ascent', 'descent', 'height'];
const _horizontalMetricKeys = <String>['left', 'width'];

Map<String, double> _metricDeltas(
  LineMetrics candidate,
  LineMetrics exact,
  List<String> keys,
) {
  final a = _lineMetric(candidate);
  final b = _lineMetric(exact);
  return {for (final key in keys) key: (a[key]! - b[key]!).abs()};
}

List<(int, int)> _wordRanges(String value) => [
  for (final match in RegExp(r'\\S+').allMatches(value))
    (match.start, match.end),
];

({int boxes, int differingWords, String firstDifference, double maxDelta})
    _wordBoxComparison(
  TextPainter candidate,
  TextPainter exact,
  String value,
) {
  var boxes = 0;
  var differingWords = 0;
  var maxDelta = 0.0;
  var firstDifference = 'none';
  for (final range in _wordRanges(value)) {
    final selection = TextSelection(
      baseOffset: range.$1,
      extentOffset: range.$2,
    );
    final a = candidate.getBoxesForSelection(selection);
    final b = exact.getBoxesForSelection(selection);
    final word = value.substring(range.$1, range.$2);
    if (a.length != b.length) {
      differingWords++;
      if (firstDifference == 'none') {
        firstDifference = 'word="$word" range=${range.$1}:${range.$2} '
            'boxCount candidate=${a.length} exact=${b.length}';
      }
      continue;
    }
    var wordDiffers = false;
    for (var i = 0; i < a.length; i++) {
      boxes++;
      final deltas = <String, double>{
        'left': (a[i].left - b[i].left).abs(),
        'top': (a[i].top - b[i].top).abs(),
        'right': (a[i].right - b[i].right).abs(),
        'bottom': (a[i].bottom - b[i].bottom).abs(),
        'width': (a[i].width - b[i].width).abs(),
        'height': (a[i].height - b[i].height).abs(),
      };
      for (final delta in deltas.values) {
        if (delta > maxDelta) maxDelta = delta;
      }
      final changed = deltas.entries
          .where((entry) => entry.value > _tolerance)
          .toList();
      if (changed.isNotEmpty) {
        wordDiffers = true;
        if (firstDifference == 'none') {
          firstDifference = 'word="$word" range=${range.$1}:${range.$2} '
              'deltas=${{for (final entry in changed) entry.key: entry.value.toStringAsFixed(4)}}';
        }
      }
    }
    if (wordDiffers) differingWords++;
  }
  return (
    boxes: boxes,
    differingWords: differingWords,
    firstDifference: firstDifference,
    maxDelta: maxDelta,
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
          // RenderParagraph has no public line-metrics accessor. This exact
          // TextPainter mirror uses RenderParagraph's live text and layout
          // configuration, so it is the supported reference for its metrics.

          final baselineBoxes = _wordBoxComparison(baseline, exact, value);
          final letterSpacingBoxes = _wordBoxComparison(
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
            '[line-counts ${fixture.$1} font=$fontSize] '
            'baseline=${baselineLines.length} '
            'letterSpacing=${letterSpacingLines.length} '
            'exactRenderMirror=${exactLines.length}',
          );

          for (var i = 0; i < exactLines.length; i++) {
            final baselineVertical = _metricDeltas(
              baselineLines[i], exactLines[i], _verticalMetricKeys,
            );
            final baselineHorizontal = _metricDeltas(
              baselineLines[i], exactLines[i], _horizontalMetricKeys,
            );
            final letterVertical = _metricDeltas(
              letterSpacingLines[i], exactLines[i], _verticalMetricKeys,
            );
            final letterHorizontal = _metricDeltas(
              letterSpacingLines[i], exactLines[i], _horizontalMetricKeys,
            );
            debugPrint(
              '[line-delta ${fixture.$1} font=$fontSize index=$i] '
              'baseline.vertical=$baselineVertical '
              'baseline.horizontal=$baselineHorizontal '
              'letterSpacing.vertical=$letterVertical '
              'letterSpacing.horizontal=$letterHorizontal',
            );
          }

          debugPrint(
            '[word-box-delta ${fixture.$1} font=$fontSize] '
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
