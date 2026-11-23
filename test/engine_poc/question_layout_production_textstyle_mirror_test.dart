// Production Mirror: isolate the effective production TextStyle for T05-02/15px.
// Test-only diagnostic. No production source changes.
// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

const _value = 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.';
const _widths = <double>[441.0, 437.0];
const _tol = 0.02;

List<(int, int)> _ranges() => [
  for (final m in RegExp(r'\S+').allMatches(_value)) (m.start, m.end),
  for (final mark in <String>['.', ',', ':', ';', '!', '?', '،', '؛', '؟', '(', ')', '[', ']', '"', '%'])
    for (var i = 0; i < _value.length; i++)
      if (_value[i] == mark) (i, i + 1),
];

ExamDocument _fixtureDocument() => ExamDocument(
  id: 'production-textstyle-mirror',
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
          _value,
          15,
          maxWidth: 441,
          isBold: false,
          isItalic: false,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
        ),
        content: _value,
        fontSize: 15,
      ),
    ]),
  ],
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('T05-02/15px effective production TextStyle parity at 441 and 437', (tester) async {
    tester.view.physicalSize = const Size(900, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    // Build the same ExamEditorPage question widget used by the passing
    // production mirror test. This preserves its actual Theme/DefaultTextStyle
    // resolution instead of reconstructing a standalone Text widget.
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('en', 'US'),
      supportedLocales: const [Locale('en', 'US')],
      theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
      home: ExamEditorPage(document: _fixtureDocument()),
    ));
    final render = tester.renderObject<RenderParagraph>(find.text(_value));
    final effectiveStyle = render.text.style;
    expect(effectiveStyle, isNotNull);
    expect(render.locale, const Locale('en', 'US'));

    // Compare the typed values from the actual RenderParagraph style with
    // the inherited DefaultTextStyle/Material theme and the style declared
    // by ExamEditorPage._elementContent(). Do not use TextStyle.toString()
    // as a numeric source: its diagnostic formatting is rounded.
    final textContext = tester.element(find.text(_value));
    final inheritedStyle = DefaultTextStyle.of(textContext).style;
    final themeBodyStyle = Theme.of(textContext).textTheme.bodyMedium!;
    final declaredProductionStyle = TextStyle(
      color: Colors.black,
      fontSize: 15,
      height: QuestionLayout.lineHeight,
      fontWeight: FontWeight.normal,
      fontStyle: FontStyle.normal,
    );
    final expectedMergedStyle = inheritedStyle.merge(declaredProductionStyle);
    String preciseStyle(String label, TextStyle style) =>
        '[style-provenance $label] '
        'fontFamily=${style.fontFamily} '
        'fontSize=${style.fontSize?.toStringAsFixed(3)} '
        'letterSpacing=${style.letterSpacing?.toStringAsFixed(3)} '
        'wordSpacing=${style.wordSpacing?.toStringAsFixed(3)} '
        'height=${style.height?.toStringAsFixed(3)} '
        'baseline=${style.textBaseline} '
        'leadingDistribution=${style.leadingDistribution} '
        'weight=${style.fontWeight?.value} '
        'fontStyle=${style.fontStyle} '
        'inherit=${style.inherit}';
    debugPrint(preciseStyle('theme.bodyMedium', themeBodyStyle));
    debugPrint(preciseStyle('DefaultTextStyle', inheritedStyle));
    debugPrint(preciseStyle('production-declared', declaredProductionStyle));
    debugPrint(preciseStyle('expected-merged', expectedMergedStyle));
    debugPrint(preciseStyle('RenderParagraph.text.style', effectiveStyle!));
    debugPrint(
      '[style-provenance render-inputs] locale=${render.locale} '
      'direction=${render.textDirection} align=${render.textAlign} '
      'textScaler=${render.textScaler} maxLines=${render.maxLines} '
      'softWrap=${render.softWrap} widthBasis=${render.textWidthBasis} '
      'strutStyle=${render.strutStyle} '
      'heightBehavior=${render.textHeightBehavior}',
    );
    expect(effectiveStyle.letterSpacing, inheritedStyle.letterSpacing);
    expect(effectiveStyle.fontFamily, inheritedStyle.fontFamily);
    expect(effectiveStyle.letterSpacing, expectedMergedStyle.letterSpacing);
    expect(effectiveStyle.fontFamily, expectedMergedStyle.fontFamily);
    expect(effectiveStyle.fontSize, 15);
    expect(effectiveStyle.height, QuestionLayout.lineHeight);
    expect(effectiveStyle!.fontFamily, 'Arial');
    expect(effectiveStyle.fontSize, 15);
    expect(effectiveStyle.height, 1.45);
    debugPrint('[production-textstyle-mirror effective-style] '
      'letterSpacing=${effectiveStyle.letterSpacing} style=$effectiveStyle');
    expect(effectiveStyle.leadingDistribution, TextLeadingDistribution.even);

    for (final width in _widths) {

      // Candidate measurement receives the effective TextStyle produced by
      // the real Text/Theme resolution, rather than a hand-reconstructed style.
      final candidate = TextPainter(
        text: TextSpan(text: _value, style: effectiveStyle),
        textDirection: render.textDirection,
        textAlign: render.textAlign,
        textScaler: render.textScaler,
        locale: render.locale,
        strutStyle: render.strutStyle,
        textWidthBasis: render.textWidthBasis,
        textHeightBehavior: render.textHeightBehavior,
      )..layout(maxWidth: width);

      final reference = TextPainter(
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

      final aMetrics = candidate.computeLineMetrics();
      final bMetrics = reference.computeLineMetrics();
      expect(aMetrics.length, bMetrics.length, reason: 'line count at width=$width');
      for (var i = 0; i < aMetrics.length; i++) {
        expect(aMetrics[i].baseline, closeTo(bMetrics[i].baseline, _tol), reason: 'baseline[$i] width=$width');
        expect(aMetrics[i].ascent, closeTo(bMetrics[i].ascent, _tol), reason: 'ascent[$i] width=$width');
        expect(aMetrics[i].descent, closeTo(bMetrics[i].descent, _tol), reason: 'descent[$i] width=$width');
        expect(aMetrics[i].height, closeTo(bMetrics[i].height, _tol), reason: 'height[$i] width=$width');
      }

      var boxDiffs = 0;
      var horizontalDiffs = 0;
      var verticalDiffs = 0;
      var maxDx = 0.0;
      var maxDy = 0.0;
      for (final range in _ranges()) {
        final selection = TextSelection(baseOffset: range.$1, extentOffset: range.$2);
        final a = candidate.getBoxesForSelection(selection);
        final b = reference.getBoxesForSelection(selection);
        expect(a.length, b.length, reason: 'word box count range=$range width=$width');
        var changed = false;
        for (var i = 0; i < a.length; i++) {
          final dx = [(a[i].left - b[i].left).abs(), (a[i].right - b[i].right).abs()].reduce((x, y) => x > y ? x : y);
          final dy = [(a[i].top - b[i].top).abs(), (a[i].bottom - b[i].bottom).abs()].reduce((x, y) => x > y ? x : y);
          if (dx > _tol) { horizontalDiffs++; changed = true; }
          if (dy > _tol) { verticalDiffs++; changed = true; }
          if (dx > maxDx) maxDx = dx;
          if (dy > maxDy) maxDy = dy;
        }
        if (changed) boxDiffs++;
      }

      debugPrint('[production-textstyle-mirror width=$width] '
        'locale=${render.locale} letterSpacing=${effectiveStyle.letterSpacing} '
        'lines=${aMetrics.length} boxDiffs=$boxDiffs '
        'horizontalDiffs=$horizontalDiffs verticalDiffs=$verticalDiffs '
        'maxDx=${maxDx.toStringAsFixed(4)} maxDy=${maxDy.toStringAsFixed(4)}');
      for (var i = 0; i < aMetrics.length; i++) {
        final a = aMetrics[i];
        final b = bMetrics[i];
        debugPrint('[line-metrics width=$width line=$i] '
          'candidate=(baseline:${a.baseline.toStringAsFixed(4)}, '
          'ascent:${a.ascent.toStringAsFixed(4)}, '
          'descent:${a.descent.toStringAsFixed(4)}, '
          'height:${a.height.toStringAsFixed(4)}, '
          'width:${a.width.toStringAsFixed(4)}, '
          'left:${a.left.toStringAsFixed(4)}) '
          'reference=(baseline:${b.baseline.toStringAsFixed(4)}, '
          'ascent:${b.ascent.toStringAsFixed(4)}, '
          'descent:${b.descent.toStringAsFixed(4)}, '
          'height:${b.height.toStringAsFixed(4)}, '
          'width:${b.width.toStringAsFixed(4)}, '
          'left:${b.left.toStringAsFixed(4)})');
      }
      for (final range in _ranges()) {
        final selection = TextSelection(baseOffset: range.$1, extentOffset: range.$2);
        final a = candidate.getBoxesForSelection(selection);
        final b = reference.getBoxesForSelection(selection);
        debugPrint('[word-box width=$width range=$range] '
          'candidate=${a.map((box) => '(${box.left.toStringAsFixed(3)},'
            '${box.top.toStringAsFixed(3)},${box.right.toStringAsFixed(3)},'
            '${box.bottom.toStringAsFixed(3)})').join(';')} '
          'reference=${b.map((box) => '(${box.left.toStringAsFixed(3)},'
            '${box.top.toStringAsFixed(3)},${box.right.toStringAsFixed(3)},'
            '${box.bottom.toStringAsFixed(3)})').join(';')}');
      }

      candidate.dispose();
      reference.dispose();
    }
  });
}
