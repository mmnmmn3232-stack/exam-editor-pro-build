// Focused production-path isolation: locale and fontFamily, T05-02/15px only.
// Test-only diagnostic. No production source changes.
// MaterialApp/ThemeData remain required by this widget-test harness on Flutter 3.50+.
// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

const _value = 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.';
const _pageWidth = 475.0;
const _measureWidth = 441.0;
const _renderWidth = 437.0;
const _tol = 0.02;

ExamDocument _document() => ExamDocument(
  id: 'locale-family-isolation',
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
        width: _pageWidth,
        height: QuestionLayout.measureHeight(
          _value, 15,
          maxWidth: _measureWidth,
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

Widget _page() => MaterialApp(
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: ExamEditorPage(document: _document()),
);

TextStyle _pairStyle({String? fontFamily}) => TextStyle(
  fontSize: 15,
  height: QuestionLayout.lineHeight,
  fontWeight: FontWeight.normal,
  fontStyle: FontStyle.normal,
  letterSpacing: 0.25,
  leadingDistribution: TextLeadingDistribution.even,
  fontFamily: fontFamily,
);

TextPainter _candidate(double width, {Locale? locale, String? fontFamily}) =>
    TextPainter(
      text: TextSpan(text: _value, style: _pairStyle(fontFamily: fontFamily)),
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
      locale: locale,
    )..layout(maxWidth: width);

TextPainter _reference(RenderParagraph render, double width) => TextPainter(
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

List<(int, int)> _ranges() => [
  for (final m in RegExp(r'\S+').allMatches(_value)) (m.start, m.end),
  for (final mark in <String>['.', ',', ':', ';', '!', '?', '،', '؛', '؟', '(', ')', '[', ']', '"', '%'])
    for (var i = 0; i < _value.length; i++)
      if (_value[i] == mark) (i, i + 1),
];

String _diff(TextPainter candidate, TextPainter reference) {
  var probeDiffs = 0, horizontal = 0, vertical = 0;
  var maxDx = 0.0, maxDy = 0.0;
  for (final range in _ranges()) {
    final selection = TextSelection(baseOffset: range.$1, extentOffset: range.$2);
    final a = candidate.getBoxesForSelection(selection);
    final b = reference.getBoxesForSelection(selection);
    if (a.length != b.length) { probeDiffs++; continue; }
    var changed = false;
    for (var i = 0; i < a.length; i++) {
      final dx = [(a[i].left-b[i].left).abs(), (a[i].right-b[i].right).abs()].reduce((x,y)=>x>y?x:y);
      final dy = [(a[i].top-b[i].top).abs(), (a[i].bottom-b[i].bottom).abs()].reduce((x,y)=>x>y?x:y);
      if (dx > _tol) { horizontal++; changed = true; }
      if (dy > _tol) { vertical++; changed = true; }
      if (dx > maxDx) maxDx = dx;
      if (dy > maxDy) maxDy = dy;
    }
    if (changed) probeDiffs++;
  }
  return 'probeDiffs=$probeDiffs horizontalDiffs=$horizontal verticalDiffs=$vertical '
      'maxDx=${maxDx.toStringAsFixed(4)} maxDy=${maxDy.toStringAsFixed(4)} '
      'lines=${candidate.computeLineMetrics().length}/${reference.computeLineMetrics().length} '
      'heightDelta=${(candidate.height-reference.height).toStringAsFixed(4)}';
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('T05-02 font=15 locale and fontFamily one-factor isolation', (tester) async {
    tester.view.physicalSize = const Size(900, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_page());
    final render = tester.renderObject<RenderParagraph>(find.text(_value));
    final effectiveLocale = render.locale;
    final effectiveFamily = render.text.style!.fontFamily;
    expect(effectiveLocale, isNotNull);
    expect(effectiveFamily, isNotNull);

    for (final width in <double>[_measureWidth, _renderWidth]) {
      final reference = _reference(render, width);
      if (width == _renderWidth) {
        for (final range in _ranges()) {
          final selection = TextSelection(baseOffset: range.$1, extentOffset: range.$2);
          final a = reference.getBoxesForSelection(selection);
          final b = render.getBoxesForSelection(selection);
          expect(a.length, b.length);
          for (var i = 0; i < a.length; i++) {
            expect(a[i].left, closeTo(b[i].left, _tol));
            expect(a[i].right, closeTo(b[i].right, _tol));
            expect(a[i].top, closeTo(b[i].top, _tol));
            expect(a[i].bottom, closeTo(b[i].bottom, _tol));
          }
        }
      }

      final cases = <(String, Locale?, String?)>[
        ('pair_baseline_locale_null_family_null', null, null),
        ('locale_only', effectiveLocale, null),
        ('fontFamily_only', null, effectiveFamily),
        ('locale_plus_fontFamily', effectiveLocale, effectiveFamily),
      ];
      for (final item in cases) {
        final painter = _candidate(width, locale: item.$2, fontFamily: item.$3);
        debugPrint('[locale-family-isolation width=$width] ${item.$1} '
          'locale=${item.$2} fontFamily=${item.$3} ${_diff(painter, reference)}');
        painter.dispose();
      }
      reference.dispose();
    }
  });
}
