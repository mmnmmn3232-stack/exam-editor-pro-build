// Diagnostic-only factorial screen for the two verified measurement/render
// configuration differences. No production code is changed by this test.
// A/B isolate font-family inheritance; A/C isolate width; D tests both factors.
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

const fixtures = <(String, String)>[
  ('T05-02', 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.'),
  ('T05-03', 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.'),
];
const paragraphKey = Key('production-config-factorial');

Widget testApp(String value, double fontSize, double renderWidth) => MaterialApp(
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: Scaffold(
    body: Center(
      child: SizedBox(
        width: renderWidth,
        child: Text(
          value,
          key: paragraphKey,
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

TextPainter candidatePainter(
  String value,
  double fontSize,
  double width, {
  String? fontFamily,
}) => TextPainter(
  text: TextSpan(
    text: value,
    style: TextStyle(
      fontSize: fontSize,
      height: 1.45,
      fontWeight: FontWeight.normal,
      fontStyle: FontStyle.normal,
      fontFamily: fontFamily,
    ),
  ),
  textDirection: TextDirection.rtl,
  textAlign: TextAlign.right,
)..layout(maxWidth: width);

TextPainter exactPainter(RenderParagraph paragraph) => TextPainter(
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

List<(String, int, int)> probes(String value) {
  final out = <(String, int, int)>[];
  for (final match in RegExp(r'\S+').allMatches(value)) {
    out.add(('word:${match.group(0)!}', match.start, match.end));
  }
  for (final mark in [
    '.', ',', ':', ';', '!', '?', '،', '؛', '؟',
    '(', ')', '[', ']', '{', '}', '"', '%',
  ]) {
    var from = 0;
    while (true) {
      final index = value.indexOf(mark, from);
      if (index < 0) break;
      out.add(('punct:$mark', index, index + mark.length));
      from = index + mark.length;
    }
  }
  return out;
}

String geometry(List<TextBox> boxes) => boxes.map((box) =>
  'y${box.top.toStringAsFixed(2)}-${box.bottom.toStringAsFixed(2)}/'
  'x${box.left.toStringAsFixed(2)}-${box.right.toStringAsFixed(2)}').join('|');

String painterBoxes(TextPainter painter, int start, int end) =>
  geometry(painter.getBoxesForSelection(
    TextSelection(baseOffset: start, extentOffset: end),
  ));

String renderBoxes(RenderParagraph paragraph, int start, int end) =>
  geometry(paragraph.getBoxesForSelection(
    TextSelection(baseOffset: start, extentOffset: end),
  ));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final fixture in fixtures) {
    for (final fontSize in <double>[15, 18]) {
      testWidgets(
        'production config factorial ${fixture.$1} font=$fontSize renderWidth=437',
        (tester) async {
          const renderWidth = 437.0;
          const measurementWidth = 441.0;
          final value = fixture.$2;
          await tester.pumpWidget(testApp(value, fontSize, renderWidth));
          final render = tester.renderObject<RenderParagraph>(
            find.byKey(paragraphKey),
          );
          final exact = exactPainter(render);

          // The four cells isolate the font-family and width factors:
          // A = production measurement baseline (no Arial, width 441)
          // B = Arial only (width 441)
          // C = render width only (no Arial, width 437)
          // D = Arial + render width (width 437)
          final variants = <String, TextPainter>{
            'A_baseline_noFont_441': candidatePainter(
              value, fontSize, measurementWidth,
            ),
            'B_Arial_441': candidatePainter(
              value, fontSize, measurementWidth, fontFamily: 'Arial',
            ),
            'C_noFont_437': candidatePainter(
              value, fontSize, renderWidth,
            ),
            'D_Arial_437': candidatePainter(
              value, fontSize, renderWidth, fontFamily: 'Arial',
            ),
          };

          final allProbes = probes(value);
          final renderLines = exact.computeLineMetrics();
          final renderHeight = render.size.height;
          debugPrint(
            '[factorial-render ${fixture.$1} font=$fontSize] '
            'width=${render.constraints.maxWidth} '
            'height=${renderHeight.toStringAsFixed(3)} '
            'lines=${renderLines.length}',
          );

          for (final entry in variants.entries) {
            var differingProbes = 0;
            var verticalProbeDiffs = 0;
            var horizontalProbeDiffs = 0;
            final shifted = <String>[];
            for (final probe in allProbes) {
              final candidate = painterBoxes(
                entry.value, probe.$2, probe.$3,
              );
              final actual = renderBoxes(render, probe.$2, probe.$3);
              if (candidate != actual) {
                differingProbes++;
                if (candidate != actual) shifted.add('${probe.$1}@${probe.$2}');
                final cBoxes = entry.value.getBoxesForSelection(
                  TextSelection(baseOffset: probe.$2, extentOffset: probe.$3),
                );
                final rBoxes = render.getBoxesForSelection(
                  TextSelection(baseOffset: probe.$2, extentOffset: probe.$3),
                );
                if (cBoxes.length == rBoxes.length && cBoxes.isNotEmpty) {
                  if (cBoxes.asMap().entries.any((e) =>
                    (e.value.top - rBoxes[e.key].top).abs() > 0.02 ||
                    (e.value.bottom - rBoxes[e.key].bottom).abs() > 0.02)) {
                    verticalProbeDiffs++;
                  }
                  if (cBoxes.asMap().entries.any((e) =>
                    (e.value.left - rBoxes[e.key].left).abs() > 0.02 ||
                    (e.value.right - rBoxes[e.key].right).abs() > 0.02)) {
                    horizontalProbeDiffs++;
                  }
                }
              }
            }
            final candidateLines = entry.value.computeLineMetrics();
            debugPrint(
              '[factorial ${fixture.$1} font=$fontSize ${entry.key}] '
              'width=${entry.value.width.toStringAsFixed(3)} '
              'height=${entry.value.height.toStringAsFixed(3)} '
              'lines=${candidateLines.length} '
              'lineDiff=${candidateLines.length - renderLines.length} '
              'heightDelta=${(entry.value.height - renderHeight).toStringAsFixed(3)} '
              'probeDiffs=$differingProbes/${allProbes.length} '
              'vertical=$verticalProbeDiffs horizontal=$horizontalProbeDiffs '
              'tokens=${shifted.join(';')}',
            );
          }

          // The exact reconstruction remains the positive control.
          for (final probe in allProbes) {
            expect(
              painterBoxes(exact, probe.$2, probe.$3),
              renderBoxes(render, probe.$2, probe.$3),
              reason: '${fixture.$1} ${probe.$1} @${probe.$2}',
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
