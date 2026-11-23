// ignore_for_file: deprecated_member_use
// Production-input confirmation of letterSpacing and leadingDistribution.
// Diagnostic only: do not modify QuestionLayout production code.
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
const _renderWidth = 437.0;
const _productionHeight = 1.45;
const _productionLocale = Locale('en', 'US');
const _tolerance = 0.02;

ExamDocument _document(String value, double fontSize) => ExamDocument(
  id: 'production-pair-confirmation',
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
          maxWidth: _renderWidth,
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
  locale: _productionLocale,
  supportedLocales: const [_productionLocale],
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: ExamEditorPage(document: _document(value, fontSize)),
);

TextPainter _renderConfigMirror(RenderParagraph render, double width) => TextPainter(
  text: render.text,
  textDirection: render.textDirection,
  textAlign: render.textAlign,
  textScaler: render.textScaler,
  maxLines: render.maxLines,
  ellipsis: render.overflow == TextOverflow.ellipsis ? '\u2026' : null,
  locale: render.locale,
  strutStyle: render.strutStyle,
  textWidthBasis: render.textWidthBasis,
  textHeightBehavior: render.textHeightBehavior,
)..layout(maxWidth: width);

TextPainter _candidatePainter(
  RenderParagraph render,
  String value,
  double width,
  TextStyle style,
) => TextPainter(
  text: TextSpan(text: value, style: style),
  textDirection: render.textDirection,
  textAlign: render.textAlign,
  textScaler: render.textScaler,
  maxLines: render.maxLines,
  locale: render.locale,
  strutStyle: render.strutStyle,
  textWidthBasis: render.textWidthBasis,
  textHeightBehavior: render.textHeightBehavior,
)..layout(maxWidth: width);


List<(int, int)> _probes(String value) {
  final ranges = <(int, int)>[
    for (final match in RegExp(r'\S+').allMatches(value))
      (match.start, match.end),
  ];
  for (final mark in <String>[
    '.', ',', ':', ';', '!', '?', '،', '؛', '؟',
    '(', ')', '[', ']', '"', '%',
  ]) {
    var from = 0;
    while (true) {
      final index = value.indexOf(mark, from);
      if (index < 0) break;
      ranges.add((index, index + mark.length));
      from = index + mark.length;
    }
  }
  return ranges;
}

Map<String, double> _line(LineMetrics metric) => {
  'baseline': metric.baseline,
  'ascent': metric.ascent,
  'descent': metric.descent,
  'height': metric.height,
  'left': metric.left,
  'width': metric.width,
};

String _lineDeltas(TextPainter candidate, TextPainter reference) {
  final a = candidate.computeLineMetrics();
  final b = reference.computeLineMetrics();
  if (a.length != b.length) {
    return 'lineCount candidate=${a.length} reference=${b.length}';
  }
  var maxBaseline = 0.0;
  var maxAscent = 0.0;
  var maxDescent = 0.0;
  var maxHeight = 0.0;
  var maxLeft = 0.0;
  var maxWidth = 0.0;
  for (var i = 0; i < a.length; i++) {
    final x = _line(a[i]);
    final y = _line(b[i]);
    maxBaseline = maxBaseline > (x['baseline']! - y['baseline']!).abs()
        ? maxBaseline : (x['baseline']! - y['baseline']!).abs();
    maxAscent = maxAscent > (x['ascent']! - y['ascent']!).abs()
        ? maxAscent : (x['ascent']! - y['ascent']!).abs();
    maxDescent = maxDescent > (x['descent']! - y['descent']!).abs()
        ? maxDescent : (x['descent']! - y['descent']!).abs();
    maxHeight = maxHeight > (x['height']! - y['height']!).abs()
        ? maxHeight : (x['height']! - y['height']!).abs();
    maxLeft = maxLeft > (x['left']! - y['left']!).abs()
        ? maxLeft : (x['left']! - y['left']!).abs();
    maxWidth = maxWidth > (x['width']! - y['width']!).abs()
        ? maxWidth : (x['width']! - y['width']!).abs();
  }
  return 'lines=${a.length}/${b.length} '
      'maxBaseline=${maxBaseline.toStringAsFixed(4)} '
      'maxAscent=${maxAscent.toStringAsFixed(4)} '
      'maxDescent=${maxDescent.toStringAsFixed(4)} '
      'maxHeight=${maxHeight.toStringAsFixed(4)} '
      'maxLeft=${maxLeft.toStringAsFixed(4)} '
      'maxLineWidth=${maxWidth.toStringAsFixed(4)}';
}

String _boxDeltas(TextPainter candidate, TextPainter reference, String value) {
  var probeDiffs = 0;
  var horizontalDiffs = 0;
  var verticalDiffs = 0;
  var shapeDiffs = 0;
  var boxCountDiffs = 0;
  var maxDx = 0.0;
  var maxDy = 0.0;
  for (final range in _probes(value)) {
    final selection = TextSelection(
      baseOffset: range.$1,
      extentOffset: range.$2,
    );
    final a = candidate.getBoxesForSelection(selection);
    final b = reference.getBoxesForSelection(selection);
    if (a.length != b.length) {
      probeDiffs++;
      boxCountDiffs++;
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
      final dw = (a[i].toRect().width - b[i].toRect().width).abs();
      final dh = (a[i].toRect().height - b[i].toRect().height).abs();
      if (dx > maxDx) maxDx = dx;
      if (dy > maxDy) maxDy = dy;
      if (dx > _tolerance) { horizontalDiffs++; changed = true; }
      if (dy > _tolerance) { verticalDiffs++; changed = true; }
      if (dw > _tolerance || dh > _tolerance) {
        shapeDiffs++;
        changed = true;
      }
    }
    if (changed) probeDiffs++;
  }
  return 'probeDiffs=$probeDiffs horizontalDiffs=$horizontalDiffs '
      'verticalDiffs=$verticalDiffs shapeDiffs=$shapeDiffs '
      'boxCountDiffs=$boxCountDiffs maxDx=${maxDx.toStringAsFixed(4)} '
      'maxDy=${maxDy.toStringAsFixed(4)}';
}

void _assertLivePositiveControl(
  TextPainter mirror,
  RenderParagraph render,
  String value,
) {
  for (final range in _probes(value)) {
    final selection = TextSelection(
      baseOffset: range.$1,
      extentOffset: range.$2,
    );
    final a = mirror.getBoxesForSelection(selection);
    final b = render.getBoxesForSelection(selection);
    expect(a.length, b.length, reason: 'Exact RenderParagraph box count');
    for (var i = 0; i < a.length; i++) {
      expect(a[i].left, closeTo(b[i].left, _tolerance));
      expect(a[i].right, closeTo(b[i].right, _tolerance));
      expect(a[i].top, closeTo(b[i].top, _tolerance));
      expect(a[i].bottom, closeTo(b[i].bottom, _tolerance));
    }
  }
}


void _expectLineMetricsParity(TextPainter candidate, TextPainter reference) {
  final actual = candidate.computeLineMetrics();
  final expected = reference.computeLineMetrics();
  expect(actual.length, expected.length, reason: 'line count');
  for (var i = 0; i < actual.length; i++) {
    expect(actual[i].baseline, closeTo(expected[i].baseline, _tolerance),
        reason: 'line $i baseline');
    expect(actual[i].ascent, closeTo(expected[i].ascent, _tolerance),
        reason: 'line $i ascent');
    expect(actual[i].descent, closeTo(expected[i].descent, _tolerance),
        reason: 'line $i descent');
    expect(actual[i].height, closeTo(expected[i].height, _tolerance),
        reason: 'line $i height');
    expect(actual[i].left, closeTo(expected[i].left, _tolerance),
        reason: 'line $i left');
    expect(actual[i].width, closeTo(expected[i].width, _tolerance),
        reason: 'line $i width');
  }
}

void _expectWordAndPunctuationBoxesParity(
  TextPainter candidate,
  TextPainter reference,
  String value,
) {
  for (final range in _probes(value)) {
    final selection = TextSelection(
      baseOffset: range.$1,
      extentOffset: range.$2,
    );
    final actual = candidate.getBoxesForSelection(selection);
    final expected = reference.getBoxesForSelection(selection);
    expect(actual.length, expected.length,
        reason: 'selection $range box count');
    for (var i = 0; i < actual.length; i++) {
      expect(actual[i].left, closeTo(expected[i].left, _tolerance),
          reason: 'selection $range box $i left');
      expect(actual[i].right, closeTo(expected[i].right, _tolerance),
          reason: 'selection $range box $i right');
      expect(actual[i].top, closeTo(expected[i].top, _tolerance),
          reason: 'selection $range box $i top');
      expect(actual[i].bottom, closeTo(expected[i].bottom, _tolerance),
          reason: 'selection $range box $i bottom');
    }
  }
}

bool _hasAnyMeasurementDifference(
  TextPainter candidate,
  TextPainter reference,
  String value,
) {
  final actualLines = candidate.computeLineMetrics();
  final expectedLines = reference.computeLineMetrics();
  if (actualLines.length != expectedLines.length) return true;
  for (var i = 0; i < actualLines.length; i++) {
    final a = _line(actualLines[i]);
    final b = _line(expectedLines[i]);
    for (final key in a.keys) {
      if ((a[key]! - b[key]!).abs() > _tolerance) return true;
    }
  }
  for (final range in _probes(value)) {
    final selection = TextSelection(
      baseOffset: range.$1,
      extentOffset: range.$2,
    );
    final a = candidate.getBoxesForSelection(selection);
    final b = reference.getBoxesForSelection(selection);
    if (a.length != b.length) return true;
    for (var i = 0; i < a.length; i++) {
      if ((a[i].left - b[i].left).abs() > _tolerance ||
          (a[i].right - b[i].right).abs() > _tolerance ||
          (a[i].top - b[i].top).abs() > _tolerance ||
          (a[i].bottom - b[i].bottom).abs() > _tolerance) {
        return true;
      }
    }
  }
  return false;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final fixture in _fixtures) {
    for (final fontSize in <double>[15, 18]) {
      testWidgets(
        'Production-input pair confirmation ${fixture.$1} font=$fontSize',
        (tester) async {
          tester.view.physicalSize = const Size(900, 1200);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          final value = fixture.$2;
          await tester.pumpWidget(_productionPage(value, fontSize));
          final render = tester.renderObject<RenderParagraph>(find.text(value));
          expect(render.constraints.maxWidth, closeTo(_renderWidth, _tolerance));
          final renderStyle = render.text.style!;
          expect(render.locale, _productionLocale);
          expect(QuestionLayout.lineHeight, _productionHeight);
          expect(render.constraints.maxWidth, closeTo(_renderWidth, _tolerance));

          // Hold every production input constant: Arial inherited from the
          // live RenderParagraph, font size, height=1.45, locale=en_US,
          // RTL direction/alignment, scaler, strut, width basis and 437px.
          // Only letterSpacing and leadingDistribution vary below.
          final baseStyle = TextStyle(
            fontFamily: renderStyle.fontFamily,
            fontSize: fontSize,
            height: _productionHeight,
            fontWeight: FontWeight.normal,
            fontStyle: FontStyle.normal,
          );
          expect(renderStyle.letterSpacing, closeTo(0.25, _tolerance),
              reason: 'production letterSpacing must remain fixed at 0.25');
          final letterOnlyStyle = baseStyle.copyWith(
            letterSpacing: 0.25,
          );

          final reference = _renderConfigMirror(render, _renderWidth);
          _assertLivePositiveControl(reference, render, value);

          final baseline = _candidatePainter(
            render, value, _renderWidth, baseStyle,
          );
          final letterOnly = _candidatePainter(
            render, value, _renderWidth, letterOnlyStyle,
          );
          // Negative control: identical inputs, but letterSpacing omitted.
          expect(baseStyle.letterSpacing, isNull,
              reason: 'negative control must omit letterSpacing');

          debugPrint(
            '[production-pair-fixed-inputs ${fixture.$1} font=$fontSize] '
            'width=$_renderWidth height=$_productionHeight '
            'locale=$_productionLocale fontFamily=${renderStyle.fontFamily} '
            'renderLetterSpacing=${renderStyle.letterSpacing} '
            'renderLeadingDistribution=${renderStyle.leadingDistribution} '
            'referenceHeight=${reference.height.toStringAsFixed(4)}',
          );
          _expectLineMetricsParity(letterOnly, reference);
          _expectWordAndPunctuationBoxesParity(letterOnly, reference, value);
          expect(letterOnly.height, closeTo(reference.height, _tolerance),
              reason: 'paragraph height with letterSpacing=0.25');

          expect(
            _hasAnyMeasurementDifference(baseline, reference, value),
            isTrue,
            reason: 'negative control without letterSpacing must diverge',
          );

          debugPrint(
            '[letter-spacing-confirmed ${fixture.$1} font=$fontSize] '
            'positive=lineMetrics+word/punctuation boxes match within '
            '$_tolerance; negativeControl=${_boxDeltas(baseline, reference, value)}',
          );

          baseline.dispose();
          letterOnly.dispose();
          reference.dispose();
        },
      );
    }
  }
}
