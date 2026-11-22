// ignore_for_file: deprecated_member_use
// Integration diagnostic: exercise the actual ExamEditorPage question widget.
// Production sources are imported but not modified.
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

const fixtures = <(String, String)>[
  ('T05-02', 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.'),
  ('T05-03', 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.'),
];
const measurementWidth = 441.0;

ExamDocument fixtureDocument(String value, double fontSize) => ExamDocument(
  id: 'production-mirror',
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
        width: 475,
        height: QuestionLayout.measureHeight(
          value,
          fontSize,
          maxWidth: measurementWidth,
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

int renderedLineCount(RenderParagraph render, String value) {
  final boxes = render.getBoxesForSelection(
    TextSelection(baseOffset: 0, extentOffset: value.length),
  );
  final tops = <double>[];
  for (final box in boxes) {
    if (!tops.any((top) => (top - box.top).abs() <= 0.5)) {
      tops.add(box.top);
    }
  }
  return tops.length;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final fixture in fixtures) {
    for (final fontSize in <double>[15, 18]) {
      testWidgets('actual production page ${fixture.$1} font=$fontSize', (tester) async {
        tester.view.physicalSize = const Size(900, 1200);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final value = fixture.$2;
        await tester.pumpWidget(MaterialApp(
          theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
          home: ExamEditorPage(document: fixtureDocument(value, fontSize)),
        ));

        // The paragraph is built by ExamEditorPage._elementContent().
        final render = tester.renderObject<RenderParagraph>(find.text(value));
        final measured = measurementPainter(value, fontSize);
        final exact = renderMirror(render);

        debugPrint(
          '[production-mirror ${fixture.$1} font=$fontSize] '
          'renderConstraints=${render.constraints} renderSize=${render.size} '
          'measurementMaxWidth=$measurementWidth '
          'direction=${render.textDirection} align=${render.textAlign} '
          'effectiveStyle=${render.text.style} textScaler=${render.textScaler} '
          'locale=${render.locale} strutStyle=${render.strutStyle} '
          'widthBasis=${render.textWidthBasis} '
          'heightBehavior=${render.textHeightBehavior} '
          'maxLines=${render.maxLines} softWrap=${render.softWrap}',
        );
        debugPrint(
          '[production-mirror-metrics ${fixture.$1} font=$fontSize] '
          'measureHeight=${measured.height} renderHeight=${render.size.height} '
          'exactMirrorHeight=${exact.height} '
          'measureLines=${measured.computeLineMetrics().length} '
          'renderSelectionLines=${renderedLineCount(render, value)} '
          'exactMirrorLines=${exact.computeLineMetrics().length} '
          'renderMaxHeight=${render.constraints.maxHeight}',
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
                  (x[i].bottom-y[i].bottom).abs() > 0.02) {
                return true;
              }
            }
            return false;
          }
          if (differs(a, b)) measureDiffs++;
          if (differs(c, b)) exactDiffs++;
        }
        debugPrint(
          '[production-mirror-boxes ${fixture.$1} font=$fontSize] '
          'wordRanges=${wordRanges(value).length} '
          'measurementDiffs=$measureDiffs exactRenderMirrorDiffs=$exactDiffs',
        );

        expect(render.constraints.maxWidth, closeTo(437, 0.02));
        expect(exactDiffs, 0);
        // RenderParagraph.size is constrained by its parent and may be smaller
        // than the paragraph's intrinsic TextPainter height. Compare line
        // geometry directly instead of treating the constrained box height
        // as the paragraph's intrinsic height.
        expect(
          exact.computeLineMetrics().length,
          renderedLineCount(render, value),
        );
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
