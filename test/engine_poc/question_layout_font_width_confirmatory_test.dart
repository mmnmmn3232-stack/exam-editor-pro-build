// Diagnostic-only confirmatory factorial for the two measurement/render deltas:
// inherited font family (absent in QuestionLayout.measureHeight) and width
// (441 measurement units vs 437 rendered inner width).
// No production source, template, schema, or dependency is changed.
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

const _fixtures = <(String, String)>[
  (
    'T05-02',
    'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.',
  ),
  (
    'T05-03',
    'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.',
  ),
];

const _paragraphKey = Key('font-width-confirmatory-paragraph');
const _renderWidth = 437.0;
const _measurementWidth = 441.0;

Widget _app(String value, double fontSize) => MaterialApp(
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: Scaffold(
    body: Center(
      child: SizedBox(
        width: _renderWidth,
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
  RenderParagraph paragraph,
  String value,
  double width, {
  required bool useArial,
}) {
  // Match QuestionLayout.measureHeight's explicit style. The only font
  // difference between variants is whether Arial is specified.
  final style = TextStyle(
    fontFamily: useArial ? 'Arial' : null,
    fontSize: paragraph.text.style?.fontSize,
    fontWeight: paragraph.text.style?.fontWeight,
    fontStyle: paragraph.text.style?.fontStyle,
    height: paragraph.text.style?.height,
    color: paragraph.text.style?.color,
  );
  return TextPainter(
    text: TextSpan(text: value, style: style),
    textDirection: paragraph.textDirection,
    textAlign: paragraph.textAlign,
    textScaler: paragraph.textScaler,
    maxLines: paragraph.maxLines,
    locale: paragraph.locale,
    strutStyle: paragraph.strutStyle,
    textWidthBasis: paragraph.textWidthBasis,
    textHeightBehavior: paragraph.textHeightBehavior,
  )..layout(maxWidth: width);
}

List<(String, int, int)> _probes(String value) {
  final result = <(String, int, int)>[];
  for (final match in RegExp(r'\S+').allMatches(value)) {
    result.add(('word:\${match.group(0)}', match.start, match.end));
  }
  for (final mark in [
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

bool _sameBoxes(List<TextBox> a, List<TextBox> b) {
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

int _differentProbeCount(
  TextPainter a,
  TextPainter b,
  List<(String, int, int)> probes,
) {
  var count = 0;
  for (final probe in probes) {
    if (!_sameBoxes(
      _boxes(a, probe.$2, probe.$3),
      _boxes(b, probe.$2, probe.$3),
    )) {
      count++;
    }
  }
  return count;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final fixture in _fixtures) {
    for (final fontSize in <double>[15, 18]) {
      testWidgets(
        'confirm font-family and width factors \${fixture.$1} font=$fontSize',
        (tester) async {
          await tester.pumpWidget(_app(fixture.$2, fontSize));
          final paragraph = tester.renderObject<RenderParagraph>(
            find.byKey(_paragraphKey),
          );
          final exact = TextPainter(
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

          // 2x2 design: A baseline; B font only; C width only; D both.
          final variants = <String, TextPainter>{
            'A_noArial_441': _painter(
              paragraph, fixture.$2, _measurementWidth, useArial: false,
            ),
            'B_Arial_441': _painter(
              paragraph, fixture.$2, _measurementWidth, useArial: true,
            ),
            'C_noArial_437': _painter(
              paragraph, fixture.$2, _renderWidth, useArial: false,
            ),
            'D_Arial_437': _painter(
              paragraph, fixture.$2, _renderWidth, useArial: true,
            ),
          };
          final probes = _probes(fixture.$2);
          final baseline = variants['A_noArial_441']!;
          final fontOnly = variants['B_Arial_441']!;
          final widthOnly = variants['C_noArial_437']!;
          final both = variants['D_Arial_437']!;

          debugPrint(
            '[confirm-factor \${fixture.$1} font=$fontSize] '
            'renderWidth=\${paragraph.constraints.maxWidth} '
            'renderLines=\${exact.computeLineMetrics().length} '
            'probeCount=\${probes.length}',
          );
          for (final entry in variants.entries) {
            debugPrint(
              '[confirm-result \${fixture.$1} font=$fontSize \${entry.key}] '
              'lines=\${entry.value.computeLineMetrics().length} '
              'height=\${entry.value.height.toStringAsFixed(3)} '
              'diffVsExact=\${_differentProbeCount(entry.value, exact, probes)}/\${probes.length}',
            );
          }

          // Pairwise effects isolate each factor while holding the other fixed.
          debugPrint(
            '[confirm-pairwise \${fixture.$1} font=$fontSize] '
            'fontEffectAt441=\${_differentProbeCount(baseline, fontOnly, probes)}/\${probes.length} '
            'fontEffectAt437=\${_differentProbeCount(widthOnly, both, probes)}/\${probes.length} '
            'widthEffectWithoutArial=\${_differentProbeCount(baseline, widthOnly, probes)}/\${probes.length} '
            'widthEffectWithArial=\${_differentProbeCount(fontOnly, both, probes)}/\${probes.length}',
          );

          // Positive control: exact reconstruction must match the live render.
          for (final probe in probes) {
            expect(
              _boxes(exact, probe.$2, probe.$3),
              isNotEmpty,
              reason: '\${fixture.$1} \${probe.$1} must be measurable',
            );
            expect(
              _sameBoxes(
                _boxes(exact, probe.$2, probe.$3),
                paragraph.getBoxesForSelection(
                  TextSelection(baseOffset: probe.$2, extentOffset: probe.$3),
                ),
              ),
              isTrue,
              reason: '\${fixture.$1} exact control \${probe.$1}',
            );
          }

          for (final painter in variants.values) {
            painter.dispose();
          }
          exact.dispose();
        },
      );
    }
  }
}
