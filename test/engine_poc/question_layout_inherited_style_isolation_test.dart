// Diagnostic-only one-factor-at-a-time isolation of inherited TextStyle fields.
// The render width is fixed at 437 for every candidate. No production source is changed.
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

const _fixtures = <(String, String)>[
  ('T05-02', 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.'),
  ('T05-03', 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.'),
];
const _paragraphKey = Key('inherited-style-isolation');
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

TextPainter _painter(
  String value,
  double fontSize,
  TextStyle style,
) => TextPainter(
  text: TextSpan(text: value, style: style),
  textDirection: TextDirection.rtl,
  textAlign: TextAlign.right,
)..layout(maxWidth: _fixedWidth);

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
  for (final match in RegExp(r'\\S+').allMatches(value)) {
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

bool _sameGeometry(List<TextBox> a, List<TextBox> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if ((a[i].left - b[i].left).abs() > 0.02 ||
        (a[i].right - b[i].right).abs() > 0.02 ||
        (a[i].top - b[i].top).abs() > 0.02 ||
        (a[i].bottom - b[i].bottom).abs() > 0.02) {
      return false;
    }
  }
  return true;
}

class _Metrics {
  const _Metrics({
    required this.probeDiffs,
    required this.horizontalDiffs,
    required this.verticalDiffs,
    required this.shapeDiffs,
    required this.maxDx,
    required this.maxDy,
  });

  final int probeDiffs;
  final int horizontalDiffs;
  final int verticalDiffs;
  final int shapeDiffs;
  final double maxDx;
  final double maxDy;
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
    final a = _boxes(candidate, probe.$2, probe.$3);
    final b = _renderBoxes(render, probe.$2, probe.$3);
    if (a.length != b.length) {
      shapeDiffs++;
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
  );
}

void _expectRepeatable(
  TextPainter first,
  TextPainter second,
  List<(String, int, int)> probes,
) {
  for (final probe in probes) {
    final a = _boxes(first, probe.$2, probe.$3);
    final b = _boxes(second, probe.$2, probe.$3);
    expect(a.length, b.length, reason: 'repeat box count: ${probe.$1}');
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
        'inherited style isolation ${fixture.$1} font=$fontSize width=437',
        (tester) async {
          final value = fixture.$2;
          await tester.pumpWidget(_app(value, fontSize));
          final render = tester.renderObject<RenderParagraph>(
            find.byKey(_paragraphKey),
          );
          expect(render.constraints.maxWidth, _fixedWidth);

          final effective = render.text.style!;
          final baselineStyle = TextStyle(
            fontSize: fontSize,
            height: 1.45,
            fontWeight: FontWeight.normal,
            fontStyle: FontStyle.normal,
          );
          final candidates = <String, TextStyle>{
            'baseline_no_inherited_field': baselineStyle,
            'fontFamily_only': baselineStyle.copyWith(
              fontFamily: effective.fontFamily,
            ),
            'letterSpacing_only': baselineStyle.copyWith(
              letterSpacing: effective.letterSpacing,
            ),
            'textBaseline_only': baselineStyle.copyWith(
              textBaseline: effective.textBaseline,
            ),
            'leadingDistribution_only': baselineStyle.copyWith(
              leadingDistribution: effective.leadingDistribution,
            ),
          };

          final exact = _exactPainter(render);
          final probes = _probes(value);
          for (final probe in probes) {
            expect(
              _sameGeometry(
                _boxes(exact, probe.$2, probe.$3),
                _renderBoxes(render, probe.$2, probe.$3),
              ),
              isTrue,
              reason: 'positive control ${fixture.$1} ${probe.$1}',
            );
          }

          debugPrint(
            '[style-isolation-reference ${fixture.$1} font=$fontSize] '
            'width=${render.constraints.maxWidth} '
            'effectiveFamily=${effective.fontFamily} '
            'effectiveLetterSpacing=${effective.letterSpacing} '
            'effectiveBaseline=${effective.textBaseline} '
            'effectiveLeadingDistribution=${effective.leadingDistribution} '
            'effectiveHeight=${effective.height} '
            'probes=${probes.length}',
          );

          for (final entry in candidates.entries) {
            final first = _painter(value, fontSize, entry.value);
            final second = _painter(value, fontSize, entry.value);
            _expectRepeatable(first, second, probes);
            final metrics = _compare(first, render, probes);
            debugPrint(
              '[style-isolation-result ${fixture.$1} font=$fontSize '
              '${entry.key}] '
              'lines=${first.computeLineMetrics().length} '
              'lineDelta=${first.computeLineMetrics().length - exact.computeLineMetrics().length} '
              'heightDelta=${(first.height - render.size.height).toStringAsFixed(3)} '
              'probeDiffs=${metrics.probeDiffs}/${probes.length} '
              'horizontalDiffs=${metrics.horizontalDiffs} '
              'verticalDiffs=${metrics.verticalDiffs} '
              'shapeDiffs=${metrics.shapeDiffs} '
              'maxDx=${metrics.maxDx.toStringAsFixed(3)} '
              'maxDy=${metrics.maxDy.toStringAsFixed(3)}',
            );
            first.dispose();
            second.dispose();
          }
          exact.dispose();
        },
      );
    }
  }
}
