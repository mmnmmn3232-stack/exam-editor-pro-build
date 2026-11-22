// Diagnostic-only 2^4 factorial interaction test for inherited TextStyle fields.
// Fixed at 437px. No production source is imported or modified.
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

const _fixtures = <(String, String)>[
  ('T05-02', 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.'),
  ('T05-03', 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.'),
];
const _paragraphKey = Key('style-factorial-interaction');
const _fixedWidth = 437.0;
const _fontSizes = <double>[15, 18];

Widget _app(String value, double fontSize) => MaterialApp(
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: Scaffold(
    body: Center(
      child: SizedBox(
        width: _fixedWidth,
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
            height: 1.45,
          ),
        ),
      ),
    ),
  ),
);

TextStyle _candidateStyle(
  TextStyle baseline,
  TextStyle effective,
  int mask,
) => baseline.copyWith(
  fontFamily: (mask & 1) != 0 ? effective.fontFamily : null,
  letterSpacing: (mask & 2) != 0 ? effective.letterSpacing : null,
  textBaseline: (mask & 4) != 0 ? effective.textBaseline : null,
  leadingDistribution: (mask & 8) != 0
      ? effective.leadingDistribution
      : null,
);

TextPainter _painter(
  String value,
  RenderParagraph render,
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
)..layout(maxWidth: render.constraints.maxWidth);

TextPainter _exactPainter(RenderParagraph paragraph) => TextPainter(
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

List<(String, int, int)> _probes(String value) {
  final result = <(String, int, int)>[];
  for (final match in RegExp(r'\S+').allMatches(value)) {
    result.add(('word:${match.group(0)!}', match.start, match.end));
  }
  for (final mark in <String>[
    '.', ',', ':', ';', '!', '?', '،', '؛', '؟',
    '(', ')', '[', ']', '{', '}', '"', '%',
  ]) {
    var from = 0;
    while (true) {
      final index = value.indexOf(mark, from);
      if (index < 0) break;
      result.add(('punct:$mark', index, index + mark.length));
      from = index + mark.length;
    }
  }
  return result;
}

List<TextBox> _boxes(TextPainter painter, int start, int end) =>
    painter.getBoxesForSelection(
      TextSelection(baseOffset: start, extentOffset: end),
    );

List<TextBox> _renderBoxes(RenderParagraph paragraph, int start, int end) =>
    paragraph.getBoxesForSelection(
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
  TextPainter candidate,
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
    final actual = _boxes(candidate, probe.$2, probe.$3);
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
    lineCount: candidate.computeLineMetrics().length,
    heightDelta: candidate.height - render.size.height,
  );
}

void _expectPositiveControl(
  TextPainter painter,
  RenderParagraph render,
  List<(String, int, int)> probes,
) {
  expect(painter.height, closeTo(render.size.height, 0.02));
  for (final probe in probes) {
    final actual = _boxes(painter, probe.$2, probe.$3);
    final expected = _renderBoxes(render, probe.$2, probe.$3);
    expect(actual.length, expected.length, reason: probe.$1);
    for (var i = 0; i < actual.length; i++) {
      expect(actual[i].left, closeTo(expected[i].left, 0.02));
      expect(actual[i].right, closeTo(expected[i].right, 0.02));
      expect(actual[i].top, closeTo(expected[i].top, 0.02));
      expect(actual[i].bottom, closeTo(expected[i].bottom, 0.02));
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
    final a = _boxes(first, probe.$2, probe.$3);
    final b = _boxes(second, probe.$2, probe.$3);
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
    for (final fontSize in _fontSizes) {
      testWidgets(
        'TextStyle 2^4 factorial interactions ${fixture.$1} '
        'font=$fontSize width=437',
        (tester) async {
          final value = fixture.$2;
          await tester.pumpWidget(_app(value, fontSize));
          final render = tester.renderObject<RenderParagraph>(
            find.byKey(_paragraphKey),
          );
          expect(render.constraints.maxWidth, _fixedWidth);

          final effective = render.text.style!;
          expect(effective.fontFamily, isNotNull);
          expect(effective.letterSpacing, isNotNull);
          expect(effective.textBaseline, isNotNull);
          expect(effective.leadingDistribution, isNotNull);

          final baseline = TextStyle(
            fontSize: fontSize,
            height: 1.45,
            fontWeight: FontWeight.normal,
            fontStyle: FontStyle.normal,
          );
          final probes = _probes(value);
          final positive = _exactPainter(render);
          _expectPositiveControl(positive, render, probes);

          debugPrint(
            '[style-factorial-reference ${fixture.$1} font=$fontSize] '
            'width=${render.constraints.maxWidth} '
            'fontFamily=${effective.fontFamily} '
            'letterSpacing=${effective.letterSpacing} '
            'textBaseline=${effective.textBaseline} '
            'leadingDistribution=${effective.leadingDistribution} '
            'probes=${probes.length}',
          );

          // 2^4 full factorial: every property is toggled independently,
          // and every pair/higher-order interaction is represented.
          for (var mask = 0; mask < 16; mask++) {
            final style = _candidateStyle(baseline, effective, mask);
            final first = _painter(value, render, style);
            final second = _painter(value, render, style);
            final label =
                'family=${(mask & 1) != 0},'
                'letterSpacing=${(mask & 2) != 0},'
                'baseline=${(mask & 4) != 0},'
                'leadingDistribution=${(mask & 8) != 0}';
            _expectRepeatable(first, second, probes, label);
            final metrics = _compare(first, render, probes);
            debugPrint(
              '[style-factorial-result ${fixture.$1} font=$fontSize] '
              'mask=$mask $label $metrics',
            );
            first.dispose();
            second.dispose();
          }

          positive.dispose();
        },
      );
    }
  }
}
