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

TextPainter _productionMeasurementPainter(
  RenderParagraph render, {
  required String value,
  required double fontSize,
}) => TextPainter(
  text: TextSpan(
    text: value,
    style: TextStyle(
      fontSize: fontSize,
      height: QuestionLayout.lineHeight,
      fontWeight: FontWeight.normal,
      fontStyle: FontStyle.normal,
    ),
  ),
  textDirection: render.textDirection,
  textAlign: render.textAlign,
)..layout(maxWidth: _measurementWidth);

String _painterInputSnapshot(TextPainter painter, double layoutWidth) {
  final span = painter.text as TextSpan;
  return 'width=$layoutWidth textStyle=${span.style} '
      'textDirection=${painter.textDirection} '
      'textAlign=${painter.textAlign} '
      'textScaler=${painter.textScaler} '
      'maxLines=${painter.maxLines} '
      'ellipsis=${painter.ellipsis} '
      'locale=${painter.locale} '
      'strutStyle=${painter.strutStyle} '
      'textWidthBasis=${painter.textWidthBasis} '
      'textHeightBehavior=${painter.textHeightBehavior}';
}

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

/// Returns the RenderParagraph origin in the nearest repaint-boundary space.
/// RenderParagraph.paint forwards this paint offset unchanged to TextPainter.paint.
Offset _renderParagraphPaintOffset(RenderParagraph render) {
  RenderObject? ancestor = render.parent;
  while (ancestor != null && ancestor is! RenderRepaintBoundary) {
    ancestor = ancestor.parent;
  }
  if (ancestor == null) {
    throw StateError('RenderParagraph has no RenderRepaintBoundary ancestor');
  }
  return render.localToGlobal(Offset.zero, ancestor: ancestor);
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
  for (final match in RegExp(r'\S+').allMatches(value))
    (match.start, match.end),
];

int _lineIndexForBox(TextBox box, List<LineMetrics> lines) {
  final center = (box.top + box.bottom) / 2;
  var bestIndex = 0;
  var bestDistance = double.infinity;
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    final top = line.baseline - line.ascent;
    final bottom = line.baseline + line.descent;
    final distance = center < top ? top - center
        : center > bottom ? center - bottom : 0.0;
    if (distance < bestDistance) {
      bestDistance = distance;
      bestIndex = i;
    }
  }
  return bestIndex;
}

({
  int boxes,
  int differingWords,
  int verticalTranslationOnly,
  int horizontalTranslationOnly,
  int sizeOrShapeChange,
  int crossLineWords,
  String firstDifference,
  double maxDelta,
}) _wordBoxComparison(
  TextPainter candidate,
  TextPainter exact,
  String value,
) {
  final candidateLines = candidate.computeLineMetrics();
  final exactLines = exact.computeLineMetrics();
  var boxes = 0;
  var differingWords = 0;
  var verticalTranslationOnly = 0;
  var horizontalTranslationOnly = 0;
  var sizeOrShapeChange = 0;
  var crossLineWords = 0;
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
      crossLineWords++;
      if (firstDifference == 'none') {
        firstDifference = 'word="$word" range=${range.$1}:${range.$2} '
            'boxCount candidate=${a.length} exact=${b.length}';
      }
      continue;
    }

    var wordDiffers = false;
    var wordVerticalOnly = false;
    var wordHorizontalOnly = false;
    var wordShapeChange = false;
    var wordCrossLine = false;
    for (var i = 0; i < a.length; i++) {
      boxes++;
      final ar = a[i].toRect();
      final br = b[i].toRect();
      final dxLeft = (ar.left - br.left).abs();
      final dxRight = (ar.right - br.right).abs();
      final dyTop = (ar.top - br.top).abs();
      final dyBottom = (ar.bottom - br.bottom).abs();
      final dWidth = (ar.width - br.width).abs();
      final dHeight = (ar.height - br.height).abs();
      final deltas = [dxLeft, dxRight, dyTop, dyBottom, dWidth, dHeight];
      for (final delta in deltas) {
        if (delta > maxDelta) maxDelta = delta;
      }
      final verticalChanged = dyTop > _tolerance || dyBottom > _tolerance;
      final horizontalChanged = dxLeft > _tolerance || dxRight > _tolerance;
      final shapeChanged = dWidth > _tolerance || dHeight > _tolerance;
      final lineChanged = _lineIndexForBox(a[i], candidateLines) !=
          _lineIndexForBox(b[i], exactLines);
      wordVerticalOnly |= verticalChanged && !horizontalChanged && !shapeChanged;
      wordHorizontalOnly |= horizontalChanged && !verticalChanged && !shapeChanged;
      wordShapeChange |= shapeChanged;
      wordCrossLine |= lineChanged;
      if (verticalChanged || horizontalChanged || shapeChanged || lineChanged) {
        wordDiffers = true;
        if (firstDifference == 'none') {
          firstDifference = 'word="$word" range=${range.$1}:${range.$2} '
              'dx=(${dxLeft.toStringAsFixed(4)},${dxRight.toStringAsFixed(4)}) '
              'dy=(${dyTop.toStringAsFixed(4)},${dyBottom.toStringAsFixed(4)}) '
              'dSize=(${dWidth.toStringAsFixed(4)},${dHeight.toStringAsFixed(4)}) '
              'lineChanged=$lineChanged';
        }
      }
    }
    if (wordDiffers) differingWords++;
    if (wordVerticalOnly) verticalTranslationOnly++;
    if (wordHorizontalOnly) horizontalTranslationOnly++;
    if (wordShapeChange) sizeOrShapeChange++;
    if (wordCrossLine) crossLineWords++;
  }
  return (
    boxes: boxes,
    differingWords: differingWords,
    verticalTranslationOnly: verticalTranslationOnly,
    horizontalTranslationOnly: horizontalTranslationOnly,
    sizeOrShapeChange: sizeOrShapeChange,
    crossLineWords: crossLineWords,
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
          final leadingEvenCandidate = _painter(
            render,
            value: value,
            style: _measurementStyle(fontSize).copyWith(
              letterSpacing: actualStyle.letterSpacing,
              leadingDistribution: TextLeadingDistribution.even,
            ),
            locale: locale,
          );
          final exact = _exactMirror(render);
          final productionMeasurement = _productionMeasurementPainter(
            render,
            value: value,
            fontSize: fontSize,
          );

          debugPrint(
            '[textpainter-inputs ${fixture.$1} font=$fontSize] '
            'productionMeasurement={${_painterInputSnapshot(productionMeasurement, _measurementWidth)}} '
            'letterSpacingCandidate={${_painterInputSnapshot(letterSpacingCandidate, _renderWidth)}} '
            'exactRenderMirror={${_painterInputSnapshot(exact, render.constraints.maxWidth)}}',
          );
          debugPrint(
            '[textpainter-measurement-metrics ${fixture.$1} font=$fontSize] '
            'productionPreferredLineHeight=${productionMeasurement.preferredLineHeight.toStringAsFixed(4)} '
            'candidatePreferredLineHeight=${letterSpacingCandidate.preferredLineHeight.toStringAsFixed(4)} '
            'exactPreferredLineHeight=${exact.preferredLineHeight.toStringAsFixed(4)} '
            'productionHeight=${productionMeasurement.height.toStringAsFixed(4)} '
            'candidateHeight=${letterSpacingCandidate.height.toStringAsFixed(4)} '
            'exactHeight=${exact.height.toStringAsFixed(4)}',
          );

          final baselineLines = baseline.computeLineMetrics();
          final letterSpacingLines = letterSpacingCandidate.computeLineMetrics();
          final leadingEvenLines = leadingEvenCandidate.computeLineMetrics();
          final exactLines = exact.computeLineMetrics();

          expect(exactLines, isNotEmpty);
          expect(leadingEvenLines, hasLength(exactLines.length));
          final renderPaintOffset = _renderParagraphPaintOffset(render);
          // RenderParagraph exposes no idle-phase baseline/line-metrics
          // accessor. Its exact live-configuration TextPainter mirror supplies
          // the local baseline before the paint offset is applied.
          final exactBaselineBeforePaint = exactLines.first.baseline;
          final candidateBaselineBeforePaint = letterSpacingLines.first.baseline;
          final exactBaselineAfterPaint =
              exactBaselineBeforePaint + renderPaintOffset.dy;
          final candidateBaselineAfterPaint =
              candidateBaselineBeforePaint + renderPaintOffset.dy;
          debugPrint(
            '[paint-dy ${fixture.$1} font=$fontSize] '
            'renderParagraphLocalOrigin=$renderPaintOffset '
            'TextPainter.paint.dy=${renderPaintOffset.dy.toStringAsFixed(4)} '
            'exactBaseline.before=${exactBaselineBeforePaint.toStringAsFixed(4)} '
            'candidateBaseline.before=${candidateBaselineBeforePaint.toStringAsFixed(4)} '
            'exactBaseline.after=${exactBaselineAfterPaint.toStringAsFixed(4)} '
            'candidateBaseline.after=${candidateBaselineAfterPaint.toStringAsFixed(4)} '
            'candidateExactDelta.before='
            '${(candidateBaselineBeforePaint - exactBaselineBeforePaint).toStringAsFixed(4)} '
            'candidateExactDelta.after='
            '${(candidateBaselineAfterPaint - exactBaselineAfterPaint).toStringAsFixed(4)}',
          );
          // RenderParagraph has no public line-metrics accessor. This exact
          // TextPainter mirror uses RenderParagraph's live text and layout
          // configuration, so it is the supported reference for its metrics.

          final leadingEvenBaselineDelta =
              leadingEvenLines.first.baseline - exactLines.first.baseline;
          debugPrint(
            '[leading-even-baseline ${fixture.$1} font=$fontSize] '
            'before=${(letterSpacingLines.first.baseline - exactLines.first.baseline).toStringAsFixed(4)} '
            'after=${leadingEvenBaselineDelta.toStringAsFixed(4)} '
            'target=${fontSize == 15 ? "1.6875" : "2.0250"}',
          );
          for (var i = 0; i < exactLines.length; i++) {
            final evenVertical = _metricDeltas(
              leadingEvenLines[i], exactLines[i], _verticalMetricKeys,
            );
            final evenHorizontal = _metricDeltas(
              leadingEvenLines[i], exactLines[i], _horizontalMetricKeys,
            );
            debugPrint(
              '[leading-even-line-delta ${fixture.$1} font=$fontSize index=$i] '
              'vertical=$evenVertical horizontal=$evenHorizontal',
            );
          }

          final baselineBoxes = _wordBoxComparison(baseline, exact, value);
          final letterSpacingBoxes = _wordBoxComparison(
            letterSpacingCandidate,
            exact,
            value,
          );
          final leadingEvenBoxes = _wordBoxComparison(
            leadingEvenCandidate,
            exact,
            value,
          );

          expect(
            leadingEvenBaselineDelta.abs(),
            lessThanOrEqualTo(_tolerance),
            reason: 'leadingDistribution.even must remove the baseline delta',
          );
          for (var i = 0; i < exactLines.length; i++) {
            final deltas = _metricDeltas(
              leadingEvenLines[i], exactLines[i], _verticalMetricKeys,
            );
            for (final entry in deltas.entries) {
              expect(
                entry.value,
                lessThanOrEqualTo(_tolerance),
                reason: 'leadingDistribution.even line $i ${entry.key} '
                    'must match Exact RenderParagraph',
              );
            }
          }
          expect(leadingEvenBoxes.differingWords, 0);
          expect(leadingEvenBoxes.crossLineWords, 0);
          expect(leadingEvenBoxes.sizeOrShapeChange, 0);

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
            'letterSpacingToExact=$letterSpacingBoxes '
            'leadingEvenToExact=$leadingEvenBoxes',
          );

          baseline.dispose();
          letterSpacingCandidate.dispose();
          leadingEvenCandidate.dispose();
          exact.dispose();
          productionMeasurement.dispose();
        },
      );
    }
  }
}
