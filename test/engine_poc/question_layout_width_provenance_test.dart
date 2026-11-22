// Diagnostic-only production width provenance test.
// Reconstructs the question's actual nested width constraints without changing
// production files. The only candidate variable is TextPainter maxWidth.
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

const _fixtures = <(String, String)>[
  ('T05-02', 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.'),
  ('T05-03', 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.'),
];
const _paragraphKey = Key('production-width-provenance');
const _elementWidth = 475.0;
const _outerHorizontalPadding = 10.0; // Container EdgeInsets.all(5).
const _questionHorizontalPadding = 28.0; // Padding EdgeInsets.symmetric(14).
const _measurementHorizontalInset = 34.0; // QuestionLayout: _questionWidth - 34.
const _measurementWidth = _elementWidth - _measurementHorizontalInset;
const _renderWidth = _elementWidth -
    _outerHorizontalPadding -
    _questionHorizontalPadding;
const _candidateWidths = <double>[_measurementWidth, _renderWidth];

Widget _productionWidthTree(String value, double fontSize) => MaterialApp(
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
                  height: 1.45,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  ),
);

TextPainter _productionMeasurementPainter(
  String value,
  double fontSize,
  double width,
) => TextPainter(
  text: TextSpan(
    text: value,
    style: TextStyle(
      fontSize: fontSize,
      height: 1.45,
      fontWeight: FontWeight.normal,
      fontStyle: FontStyle.normal,
    ),
  ),
  textDirection: TextDirection.rtl,
  textAlign: TextAlign.right,
)..layout(maxWidth: width);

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

List<TextBox> _painterBoxes(TextPainter painter, int start, int end) =>
    painter.getBoxesForSelection(
      TextSelection(baseOffset: start, extentOffset: end),
    );

List<TextBox> _renderBoxes(RenderParagraph render, int start, int end) =>
    render.getBoxesForSelection(
      TextSelection(baseOffset: start, extentOffset: end),
    );

int _lineCount(TextPainter painter) => painter.computeLineMetrics().length;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final fixture in _fixtures) {
    for (final fontSize in <double>[15, 18]) {
      testWidgets(
        'production width provenance ${fixture.$1} font=$fontSize',
        (tester) async {
          final value = fixture.$2;
          await tester.pumpWidget(_productionWidthTree(value, fontSize));
          final render = tester.renderObject<RenderParagraph>(
            find.byKey(_paragraphKey),
          );

          debugPrint(
            '[width-provenance ${fixture.$1} font=$fontSize] '
            'elementWidth=$_elementWidth '
            'outerPadding=$_outerHorizontalPadding '
            'questionPadding=$_questionHorizontalPadding '
            'renderConstraint=${render.constraints.maxWidth} '
            'measurementInset=$_measurementHorizontalInset '
            'measurementArgument=$_measurementWidth '
            'gap=${_measurementWidth - render.constraints.maxWidth}',
          );

          expect(render.constraints.maxWidth, _renderWidth);
          expect(_measurementWidth, 441);
          expect(_renderWidth, 437);
          expect(_measurementWidth - render.constraints.maxWidth, 4);

          final exact = _exactPainter(render);
          final probes = _probes(value);

          // Positive control: the reconstructed painter must exactly match
          // the live RenderParagraph before candidate widths are interpreted.
          for (final probe in probes) {
            expect(
              _painterBoxes(exact, probe.$2, probe.$3),
              _renderBoxes(render, probe.$2, probe.$3),
              reason: 'positive control ${fixture.$1} ${probe.$1}',
            );
          }

          for (final width in _candidateWidths) {
            final first = _productionMeasurementPainter(value, fontSize, width);
            final second = _productionMeasurementPainter(value, fontSize, width);
            var probeDiffs = 0;
            var horizontalDiffs = 0;
            var verticalDiffs = 0;
            var shapeDiffs = 0;
            var maxDx = 0.0;
            var maxDy = 0.0;

            for (final probe in probes) {
              final a = _painterBoxes(first, probe.$2, probe.$3);
              final b = _painterBoxes(second, probe.$2, probe.$3);
              final actual = _renderBoxes(render, probe.$2, probe.$3);
              expect(a.length, b.length, reason: 'repeat box count');
              for (var i = 0; i < a.length; i++) {
                expect(a[i].left, closeTo(b[i].left, 0.001));
                expect(a[i].top, closeTo(b[i].top, 0.001));
                expect(a[i].right, closeTo(b[i].right, 0.001));
                expect(a[i].bottom, closeTo(b[i].bottom, 0.001));
              }

              if (a.length != actual.length) {
                shapeDiffs++;
                probeDiffs++;
                continue;
              }
              var probeChanged = false;
              for (var i = 0; i < a.length; i++) {
                final dx = [
                  (a[i].left - actual[i].left).abs(),
                  (a[i].right - actual[i].right).abs(),
                ].reduce((x, y) => x > y ? x : y);
                final dy = [
                  (a[i].top - actual[i].top).abs(),
                  (a[i].bottom - actual[i].bottom).abs(),
                ].reduce((x, y) => x > y ? x : y);
                if (dx > 0.02) {
                  horizontalDiffs++;
                  probeChanged = true;
                }
                if (dy > 0.02) {
                  verticalDiffs++;
                  probeChanged = true;
                }
                if (dx > maxDx) maxDx = dx;
                if (dy > maxDy) maxDy = dy;
              }
              if (probeChanged) probeDiffs++;
            }

            debugPrint(
              '[production-width-candidate ${fixture.$1} font=$fontSize '
              'width=$width] '
              'lines=${_lineCount(first)} '
              'lineDelta=${_lineCount(first) - _lineCount(exact)} '
              'heightDelta=${(first.height - render.size.height).toStringAsFixed(3)} '
              'probeDiffs=$probeDiffs/${probes.length} '
              'horizontalDiffs=$horizontalDiffs '
              'verticalDiffs=$verticalDiffs '
              'shapeDiffs=$shapeDiffs '
              'maxDx=${maxDx.toStringAsFixed(3)} '
              'maxDy=${maxDy.toStringAsFixed(3)}',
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
