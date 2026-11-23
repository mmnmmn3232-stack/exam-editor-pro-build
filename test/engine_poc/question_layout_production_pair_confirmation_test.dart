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
const _measurementWidth = 441.0;
const _renderWidth = 437.0;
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

TextStyle _productionStyle(double fontSize) => TextStyle(
  fontSize: fontSize,
  height: QuestionLayout.lineHeight,
  fontWeight: FontWeight.normal,
  fontStyle: FontStyle.normal,
);

TextPainter _productionInputPainter(
  String value,
  double fontSize,
  double width, {
  TextStyle? style,
}) => TextPainter(
  text: TextSpan(text: value, style: style ?? _productionStyle(fontSize)),
  textDirection: TextDirection.rtl,
  textAlign: TextAlign.right,
)..layout(maxWidth: width);

// Rebuild the live RenderParagraph configuration at a requested width.
// At 437 this is the exact live-width positive control; at 441 it is the
// same render configuration reflowed to isolate width from style changes.
TextPainter _renderConfigMirror(RenderParagraph render, double width) =>
    TextPainter(
      text: render.text,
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
    for (final match in RegExp(r'\\S+').allMatches(value))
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
          final renderLetterSpacing = renderStyle.letterSpacing;
          expect(renderLetterSpacing, isNotNull);

          final productionHeight = QuestionLayout.measureHeight(
            value,
            fontSize,
            maxWidth: _measurementWidth,
            isBold: false,
            isItalic: false,
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
          );

          // Preserve the original production inputs and prove that the
          // reconstructed TextPainter height is the helper's measured height.
          final base441 = _productionInputPainter(
            value, fontSize, _measurementWidth,
          );
          expect(
            base441.height + QuestionLayout.verticalPadding,
            closeTo(productionHeight, _tolerance),
          );

          final baseStyle = _productionStyle(fontSize);
          final letterOnlyStyle = baseStyle.copyWith(
            letterSpacing: renderLetterSpacing,
          );
          final leadingOnlyStyle = baseStyle.copyWith(
            leadingDistribution: TextLeadingDistribution.even,
          );
          final pairStyle = letterOnlyStyle.copyWith(
            leadingDistribution: TextLeadingDistribution.even,
          );

          final widths = <double>[_measurementWidth, _renderWidth];
          for (final width in widths) {
            // At 441px, compare against the RenderParagraph configuration
            // reflowed to 441px. At 437px, compare against the live render's
            // exact configuration and assert its box geometry directly.
            final reference = _renderConfigMirror(render, width);
            if (width == _renderWidth) {
              _assertLivePositiveControl(reference, render, value);
            }
            final baseline = width == _measurementWidth
                ? base441
                : _productionInputPainter(value, fontSize, width);
            final letterOnly = _productionInputPainter(
              value, fontSize, width, style: letterOnlyStyle,
            );
            final leadingOnly = _productionInputPainter(
              value, fontSize, width, style: leadingOnlyStyle,
            );
            final pair = _productionInputPainter(
              value, fontSize, width, style: pairStyle,
            );

            debugPrint(
              '[production-pair-inputs ${fixture.$1} font=$fontSize width=$width] '
              'productionStyle=$baseStyle renderStyle=$renderStyle '
              'renderLocale=${render.locale} '
              'renderLetterSpacing=$renderLetterSpacing '
              'productionHeight=${baseline.height.toStringAsFixed(4)} '
              'referenceHeight=${reference.height.toStringAsFixed(4)}',
            );
            for (final entry in <(String, TextPainter)>[
              ('baseline', baseline),
              ('letterSpacingOnly', letterOnly),
              ('leadingEvenOnly', leadingOnly),
              ('letterSpacingPlusLeadingEven', pair),
            ]) {
              debugPrint(
                '[production-pair-result ${fixture.$1} font=$fontSize width=$width] '
                '${entry.$1} lineMetrics={${_lineDeltas(entry.$2, reference)}} '
                'wordAndPunctuationBoxes={${_boxDeltas(entry.$2, reference, value)}} '
                'heightDelta=${(entry.$2.height - reference.height).toStringAsFixed(4)}',
              );
            }

            if (width == _renderWidth) {
              debugPrint(
                '[production-pair-live-render ${fixture.$1} font=$fontSize] '
                'baseline={${_boxDeltas(baseline, reference, value)}} '
                'letterSpacingOnly={${_boxDeltas(letterOnly, reference, value)}} '
                'leadingEvenOnly={${_boxDeltas(leadingOnly, reference, value)}} '
                'pair={${_boxDeltas(pair, reference, value)}}',
              );
            }

            baseline.dispose();
            letterOnly.dispose();
            leadingOnly.dispose();
            pair.dispose();
            reference.dispose();
          }
          base441.dispose();
        },
      );
    }
  }
}
