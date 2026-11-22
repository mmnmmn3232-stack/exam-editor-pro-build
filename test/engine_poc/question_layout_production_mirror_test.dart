// Diagnostic mirror of the production question layout tree.
// No production source is modified by this test.
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';

const fixtures = <(String, String)>[
  ('T05-02', 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.'),
  ('T05-03', 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.'),
];
const pageWidth = 595.0;
const questionWidth = 475.0;
const measurementWidth = questionWidth - 34.0;
const paragraphKey = Key('production-mirror-question');

Widget productionMirror(String value, double fontSize) => MaterialApp(
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: const Directionality(
    textDirection: TextDirection.rtl,
    child: SizedBox.shrink(),
  ),
);

Widget buildMirror(String value, double fontSize) => MaterialApp(
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      body: SizedBox(
        width: pageWidth,
        height: 842,
        child: Stack(children: [
          Positioned(
            left: 58, top: 265.5, width: questionWidth, height: 180,
            child: GestureDetector(
              child: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.all(5),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: SizedBox(
                    width: double.infinity,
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
            ),
          ),
        ]),
      ),
    ),
  ),
);

TextPainter measurementPainter(String value, double fontSize) => TextPainter(
  text: TextSpan(
    text: value,
    style: TextStyle(
      fontSize: fontSize,
      height: QuestionLayout.lineHeight,
      fontWeight: FontWeight.normal,
      fontStyle: FontStyle.normal,
    ),
  ),
  textDirection: TextDirection.rtl,
  textAlign: TextAlign.right,
)..layout(maxWidth: measurementWidth);

TextPainter renderMirror(RenderParagraph render) => TextPainter(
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

List<(int, int)> wordRanges(String value) => [
  for (final m in RegExp(r'\S+').allMatches(value)) (m.start, m.end),
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final fixture in fixtures) {
    for (final fontSize in <double>[15, 18]) {
      testWidgets('production mirror \${fixture.$1} font=$fontSize', (tester) async {
        final value = fixture.$2;
        await tester.pumpWidget(buildMirror(value, fontSize));
        final render = tester.renderObject<RenderParagraph>(find.byKey(paragraphKey));
        final measured = measurementPainter(value, fontSize);
        final exact = renderMirror(render);

        debugPrint(
          '[production-mirror \${fixture.$1} font=$fontSize] '
          'pageWidth=$pageWidth questionWidth=$questionWidth '
          'measurementMaxWidth=$measurementWidth '
          'constraints=\${render.constraints} renderSize=\${render.size} '
          'direction=\${render.textDirection} align=\${render.textAlign} '
          'effectiveStyle=\${render.text.style} '
          'textScaler=\${render.textScaler} locale=\${render.locale} '
          'strutStyle=\${render.strutStyle} widthBasis=\${render.textWidthBasis} '
          'heightBehavior=\${render.textHeightBehavior} maxLines=\${render.maxLines} '
          'softWrap=\${render.softWrap}',
        );
        debugPrint(
          '[production-mirror-metrics \${fixture.$1} font=$fontSize] '
          'measureHeight=\${measured.height} renderHeight=\${render.size.height} '
          'exactMirrorHeight=\${exact.height} '
          'measureLines=\${measured.computeLineMetrics().length} '
          'renderLines=\${exact.computeLineMetrics().length}',
        );

        var measureDiffs = 0;
        var exactDiffs = 0;
        for (final range in wordRanges(value)) {
          final selection = TextSelection(baseOffset: range.$1, extentOffset: range.$2);
          final a = measured.getBoxesForSelection(selection);
          final b = render.getBoxesForSelection(selection);
          final c = exact.getBoxesForSelection(selection);
          bool differs(List<TextBox> x, List<TextBox> y) {
            if (x.length != y.length) return true;
            for (var i = 0; i < x.length; i++) {
              if ((x[i].left-y[i].left).abs() > 0.02 ||
                  (x[i].right-y[i].right).abs() > 0.02 ||
                  (x[i].top-y[i].top).abs() > 0.02 ||
                  (x[i].bottom-y[i].bottom).abs() > 0.02) return true;
            }
            return false;
          }
          if (differs(a, b)) measureDiffs++;
          if (differs(c, b)) exactDiffs++;
        }
        debugPrint(
          '[production-mirror-boxes \${fixture.$1} font=$fontSize] '
          'wordRanges=\${wordRanges(value).length} '
          'measurementDiffs=$measureDiffs exactRenderMirrorDiffs=$exactDiffs',
        );

        expect(exactDiffs, 0);
        expect(exact.height, closeTo(render.size.height, 0.02));
        expect(
          QuestionLayout.measureHeight(
            value, fontSize, maxWidth: measurementWidth,
            isBold: false, isItalic: false,
            textDirection: TextDirection.rtl, textAlign: TextAlign.right,
          ),
          closeTo(measured.height + QuestionLayout.verticalPadding, 0.02),
        );
        measured.dispose();
        exact.dispose();
      });
    }
  }
}
