// Diagnostic-only factorial screen for the two verified measurement/render
// configuration differences. No production code is changed by this test.
// A/B isolate font-family inheritance; A/C isolate width; D is the matched
// Arial + 437-width case. The RenderParagraph-derived painter is the control.
import 'package:flutter/material.dart';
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

List<Rect> boxesFor(TextPainter painter, int offset) =>
    painter.getBoxesForSelection(TextSelection(baseOffset: offset, extentOffset: offset + 1))
        .map((box) => box.toRect())
        .toList();

List<Rect> renderBoxesFor(RenderParagraph paragraph, int offset) =>
    paragraph.getBoxesForSelection(TextSelection(baseOffset: offset, extentOffset: offset + 1))
        .map((box) => box.toRect())
        .toList();

String tokenAt(String value, int offset) {
  final match = RegExp(r'\\S+').allMatches(value).firstWhere(
    (match) => match.start <= offset && offset < match.end,
  );
  return match.group(0)!;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final fixture in fixtures) {
    for (final fontSize in [15.0, 18.0]) {
      testWidgets('${fixture.$1} / font $fontSize / config factorial', (tester) async {
        final value = fixture.$2;
        await tester.view.setPhysicalSize(const Size(900, 1200));
        await tester.view.setDevicePixelRatio(1);
        await tester.pumpWidget(testApp(value, fontSize, 437));
        final paragraph = tester.renderObject<RenderParagraph>(find.byKey(paragraphKey));
        final exact = exactPainter(paragraph);

        final configs = <String, TextPainter>{
          'A_omitted_441': candidatePainter(value, fontSize, 441),
          'B_Arial_441': candidatePainter(value, fontSize, 441, fontFamily: 'Arial'),
          'C_omitted_437': candidatePainter(value, fontSize, 437),
          'D_Arial_437': candidatePainter(value, fontSize, 437, fontFamily: 'Arial'),
        };

        for (final entry in configs.entries) {
          final painter = entry.value;
          final lineCount = painter.computeLineMetrics().length;
          final height = painter.height;
          final renderLineCount = exact.computeLineMetrics().length;
          final renderHeight = paragraph.size.height;
          final diffs = <String>[];
          for (final match in RegExp(r'\\S+').allMatches(value)) {
            final offset = match.start;
            final candidateBoxes = boxesFor(painter, offset);
            final renderBoxes = renderBoxesFor(paragraph, offset);
            if (candidateBoxes.length != renderBoxes.length) {
              diffs.add('${tokenAt(value, offset)}:boxCount ${candidateBoxes.length}/${renderBoxes.length}');
              continue;
            }
            for (var i = 0; i < candidateBoxes.length; i++) {
              final a = candidateBoxes[i];
              final b = renderBoxes[i];
              if ((a.top - b.top).abs() > 0.1 ||
                  (a.bottom - b.bottom).abs() > 0.1 ||
                  (a.left - b.left).abs() > 0.1 ||
                  (a.right - b.right).abs() > 0.1) {
                diffs.add('${tokenAt(value, offset)}#$i');
              }
            }
          }
          // ignore: avoid_print
          print('FACTORIAL ${fixture.$1} font=$fontSize config=${entry.key} '
              'lines=$lineCount/$renderLineCount height=$height/$renderHeight '
              'diffs=${diffs.length} details=${diffs.join(',')}');
        }

        expect(exact.computeLineMetrics().length, greaterThan(0));
        expect(exact.height, closeTo(paragraph.size.height, 0.1));
      });
    }
  }
}
