// ignore_for_file: prefer_interpolation_to_compose_strings
// Diagnostic-only: isolate TextStyle and Locale at the proven render width.
// No production source is modified. The RenderParagraph positive control is
// validated before any candidate result is interpreted.
import 'dart:ui' show Locale;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';

const _fixtures = <(String, String)>[
  ('T05-02', 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.'),
  ('T05-03', 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.'),
];
const _paragraphKey = Key('style-locale-isolation');
const _elementWidth = 475.0;
const _renderWidth = 437.0;
const _lineHeight = QuestionLayout.lineHeight;

Widget _productionTree(String value, double fontSize) => MaterialApp(
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: Scaffold(
    body: Center(
      child: SizedBox(
        width: _elementWidth,
        child: Container(
          padding: const EdgeInsets.all(5),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: SizedBox(
              width: double.infinity,
              child: Text(
                value,
                key: _paragraphKey,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: fontSize,
                  fontWeight: FontWeight.normal,
                  fontStyle: FontStyle.normal,
                  height: _lineHeight,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  ),
);

TextStyle _measurementStyle(double fontSize) => TextStyle(
  fontSize: fontSize,
  height: _lineHeight,
  fontWeight: FontWeight.normal,
  fontStyle: FontStyle.normal,
);

List<(String, int, int)> _probes(String value) {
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

TextPainter _painter(
  RenderParagraph render,
  String value,
  TextStyle style,
  Locale? locale,
) => TextPainter(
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

TextPainter _renderInputPainter(RenderParagraph render) => TextPainter(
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

List<TextBox> _painterBoxes(TextPainter painter, int start, int end) =>
    painter.getBoxesForSelection(
      TextSelection(baseOffset: start, extentOffset: end),
    );

List<TextBox> _renderBoxes(RenderParagraph render, int start, int end) =>
    render.getBoxesForSelection(
      TextSelection(baseOffset: start, extentOffset: end),
    );

class _Metrics {
  const _Metrics({
    required this.probeDiffs,
    required this.horizontalDiffs,
    required this.verticalDiffs,
    required this.shapeDiffs,
    required this.maxDx,
    required this.maxDy,
    required this.lineCount,
    required this.heightDelta,
  });

  final int probeDiffs;
  final int horizontalDiffs;
  final int verticalDiffs;
  final int shapeDiffs;
  final double maxDx;
  final double maxDy;
  final int lineCount;
  final double heightDelta;

  @override
  String toString() =>
      'probeDiffs=$probeDiffs '
      'horizontalDiffs=$horizontalDiffs '
      'verticalDiffs=$verticalDiffs '
      'shapeDiffs=$shapeDiffs '
      'maxDx=${maxDx.toStringAsFixed(3)} '
      'maxDy=${maxDy.toStringAsFixed(3)} '
      'lines=$lineCount '
      'heightDelta=${heightDelta.toStringAsFixed(3)}';
}

_Metrics _compare(
  TextPainter painter,
  RenderParagraph render,
  List<(String, int, int)> probes,
) {
  var probeDiffs = 0;
  var horizontalDiffs = 0;
  var verticalDiffs = 0;
  var shapeDiffs = 0;
  var maxDx = 0.0;
  var maxDy = 0.0;

  for (final probe in probes) {
    final actual = _painterBoxes(painter, probe.$2, probe.$3);
    final expected = _renderBoxes(render, probe.$2, probe.$3);
    if (actual.length != expected.length) {
      shapeDiffs++;
      probeDiffs++;
      continue;
    }
    var changed = false;
    for (var i = 0; i < actual.length; i++) {
      final dx = [
        (actual[i].left - expected[i].left).abs(),
        (actual[i].right - expected[i].right).abs(),
      ].reduce((a, b) => a > b ? a : b);
      final dy = [
        (actual[i].top - expected[i].top).abs(),
        (actual[i].bottom - expected[i].bottom).abs(),
      ].reduce((a, b) => a > b ? a : b);
      if (dx > 0.02) {
        horizontalDiffs++;
        changed = true;
      }
      if (dy > 0.02) {
        verticalDiffs++;
        changed = true;
      }
      if (dx > maxDx) maxDx = dx;
      if (dy > maxDy) maxDy = dy;
    }
    if (changed) probeDiffs++;
  }

  return _Metrics(
    probeDiffs: probeDiffs,
    horizontalDiffs: horizontalDiffs,
    verticalDiffs: verticalDiffs,
    shapeDiffs: shapeDiffs,
    maxDx: maxDx,
    maxDy: maxDy,
    lineCount: painter.computeLineMetrics().length,
    heightDelta: painter.height - render.size.height,
  );
}

void _expectPositiveControl(
  TextPainter painter,
  RenderParagraph render,
  List<(String, int, int)> probes,
  String label,
) {
  expect(painter.height, closeTo(render.size.height, 0.02),
      reason: '$label height');
  for (final probe in probes) {
    final actual = _painterBoxes(painter, probe.$2, probe.$3);
    final expected = _renderBoxes(render, probe.$2, probe.$3);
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

void _expectRepeatable(
  TextPainter first,
  TextPainter second,
  List<(String, int, int)> probes,
  String label,
) {
  for (final probe in probes) {
    final a = _painterBoxes(first, probe.$2, probe.$3);
    final b = _painterBoxes(second, probe.$2, probe.$3);
    expect(a.length, b.length, reason: '$label ${probe.$1} count');
    for (var i = 0; i < a.length; i++) {
      expect(a[i].left, closeTo(b[i].left, 0.001));
      expect(a[i].right, closeTo(b[i].right, 0.001));
      expect(a[i].top, closeTo(b[i].top, 0.001));
      expect(a[i].bottom, closeTo(b[i].bottom, 0.001));
    }
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final fixture in _fixtures) {
    for (final fontSize in <double>[15, 18]) {
      testWidgets(
        'isolate TextStyle and Locale ${fixture.$1} font=$fontSize width=437',
        (tester) async {
          final value = fixture.$2;
          await tester.pumpWidget(_productionTree(value, fontSize));
          final render = tester.renderObject<RenderParagraph>(
            find.byKey(_paragraphKey),
          );
          expect(render.constraints.maxWidth, _renderWidth);

          final renderStyle = render.text.style!;
          final measurementStyle = _measurementStyle(fontSize);
          final renderLocale = render.locale;
          expect(renderLocale, isNotNull);

          final probes = _probes(value);
          final positive = _renderInputPainter(render);
          _expectPositiveControl(
            positive, render, probes, 'RenderParagraph positive control',
          );

          debugPrint(
            '[style-locale-input ${fixture.$1} font=$fontSize] '
            'width=${render.constraints.maxWidth} '
            'measurementStyle=$measurementStyle '
            'renderStyle=$renderStyle '
            'measurementLocale=null renderLocale=$renderLocale '
            'styleEqual=${measurementStyle == renderStyle}',
          );

          // Experiment A: TextStyle alone. Locale is held at the live
          // RenderParagraph locale for both the baseline and candidate.
          final styleBaseline = _painter(
            render, value, measurementStyle, renderLocale,
          );
          final styleCandidate = _painter(
            render, value, renderStyle, renderLocale,
          );
          final styleBaselineRepeat = _painter(
            render, value, measurementStyle, renderLocale,
          );
          final styleCandidateRepeat = _painter(
            render, value, renderStyle, renderLocale,
          );
          _expectRepeatable(
            styleBaseline, styleBaselineRepeat, probes, 'style baseline',
          );
          _expectRepeatable(
            styleCandidate, styleCandidateRepeat, probes, 'style candidate',
          );
          debugPrint(
            '[style-only ${fixture.$1} font=$fontSize] '
            'baseline=${_compare(styleBaseline, render, probes)} '
            'candidate=${_compare(styleCandidate, render, probes)}',
          );

          // Experiment B: Locale alone. TextStyle is held at the original
          // measurement style for both locale values.
          final localeBaseline = _painter(
            render, value, measurementStyle, null,
          );
          final localeCandidate = _painter(
            render, value, measurementStyle, renderLocale,
          );
          final localeBaselineRepeat = _painter(
            render, value, measurementStyle, null,
          );
          final localeCandidateRepeat = _painter(
            render, value, measurementStyle, renderLocale,
          );
          _expectRepeatable(
            localeBaseline, localeBaselineRepeat, probes, 'locale baseline',
          );
          _expectRepeatable(
            localeCandidate, localeCandidateRepeat, probes, 'locale candidate',
          );
          debugPrint(
            '[locale-only ${fixture.$1} font=$fontSize] '
            'baseline=${_compare(localeBaseline, render, probes)} '
            'candidate=${_compare(localeCandidate, render, probes)}',
          );

          // Experiment C: 2x2 interaction matrix. This is interpreted only
          // after A and B have independently reported their effects.
          final combinations = <(String, TextStyle, Locale?)>[
            ('measurementStyle_nullLocale', measurementStyle, null),
            ('measurementStyle_renderLocale', measurementStyle, renderLocale),
            ('renderStyle_nullLocale', renderStyle, null),
            ('renderStyle_renderLocale', renderStyle, renderLocale),
          ];
          for (final combination in combinations) {
            final first = _painter(
              render, value, combination.$2, combination.$3,
            );
            final second = _painter(
              render, value, combination.$2, combination.$3,
            );
            _expectRepeatable(
              first, second, probes, combination.$1,
            );
            final metrics = _compare(first, render, probes);
            debugPrint(
              '[style-locale-interaction ${fixture.$1} font=$fontSize] '
              'case=${combination.$1} $metrics',
            );
            if (combination.$1 == 'renderStyle_renderLocale') {
              _expectPositiveControl(
                first, render, probes, 'interaction exact positive control',
              );
            }
            first.dispose();
            second.dispose();
          }

          styleBaseline.dispose();
          styleCandidate.dispose();
          styleBaselineRepeat.dispose();
          styleCandidateRepeat.dispose();
          localeBaseline.dispose();
          localeCandidate.dispose();
          localeBaselineRepeat.dispose();
          localeCandidateRepeat.dispose();
          positive.dispose();
        },
      );
    }
  }
}
