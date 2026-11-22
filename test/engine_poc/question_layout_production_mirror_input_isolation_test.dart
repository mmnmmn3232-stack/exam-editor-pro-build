// ignore_for_file: deprecated_member_use
// Production-mirror diagnostics: isolate width, TextStyle, and Locale one at a time.
// This test mounts the real ExamEditorPage; production sources are not modified.
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

const _fixtures = <(String, String)>[
  ('T05-02', 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.'),
  ('T05-03', 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.'),
];
const _paragraphWidth = 475.0;
const _measurementWidth = 441.0;
const _renderWidth = 437.0;

ExamDocument _document(String value, double fontSize) => ExamDocument(
  id: 'production-mirror-input-isolation',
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
        width: _paragraphWidth,
        height: QuestionLayout.measureHeight(
          value, fontSize,
          maxWidth: _measurementWidth,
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

Widget _productionPage(String value, double fontSize) => MaterialApp(
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: ExamEditorPage(document: _document(value, fontSize)),
);

TextStyle _measurementStyle(double fontSize) => TextStyle(
  fontSize: fontSize,
  height: QuestionLayout.lineHeight,
  fontWeight: FontWeight.normal,
  fontStyle: FontStyle.normal,
);

TextPainter _painter(
  RenderParagraph render, {
  required String value,
  required TextStyle style,
  required Locale? locale,
  required double width,
}) => TextPainter(
  text: TextSpan(text: value, style: style),
  textDirection: render.textDirection,
  textAlign: render.textAlign,
  textScaler: render.textScaler,
  maxLines: render.maxLines,
  locale: locale,
  strutStyle: render.strutStyle,
  textWidthBasis: render.textWidthBasis,
  textHeightBehavior: render.textHeightBehavior,
)..layout(maxWidth: width);

TextPainter _exactMirror(RenderParagraph render) => TextPainter(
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

List<(int, int)> _ranges(String value) {
  final result = <(int, int)>[
    for (final match in RegExp(r'\\S+').allMatches(value))
      (match.start, match.end),
  ];
  for (final mark in <String>[
    '.', ',', ':', ';', '!', '?', '،', '؛', '؟',
    '(', ')', '[', ']', '"', '%',
  ]) {
    var from = 0;
    while (true) {
      final index = value.indexOf(mark, from);
      if (index < 0) break;
      result.add((index, index + mark.length));
      from = index + mark.length;
    }
  }
  return result;
}

class _Delta {
  const _Delta(this.probes, this.horizontal, this.vertical, this.shape, this.maxDx, this.maxDy);
  final int probes;
  final int horizontal;
  final int vertical;
  final int shape;
  final double maxDx;
  final double maxDy;

  @override
  String toString() => 'probeDiffs=$probes horizontalDiffs=$horizontal '
      'verticalDiffs=$vertical shapeDiffs=$shape '
      'maxDx=${maxDx.toStringAsFixed(3)} maxDy=${maxDy.toStringAsFixed(3)}';
}

_Delta _compare(TextPainter painter, RenderParagraph render, String value) {
  var probes = 0, horizontal = 0, vertical = 0, shape = 0;
  var maxDx = 0.0, maxDy = 0.0;
  for (final range in _ranges(value)) {
    if (range.$1 == range.$2) continue;
    final a = painter.getBoxesForSelection(TextSelection(baseOffset: range.$1, extentOffset: range.$2));
    final b = render.getBoxesForSelection(TextSelection(baseOffset: range.$1, extentOffset: range.$2));
    if (a.length != b.length) {
      probes++;
      shape++;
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
      if (dx > maxDx) maxDx = dx;
      if (dy > maxDy) maxDy = dy;
      if (dx > 0.02) { horizontal++; changed = true; }
      if (dy > 0.02) { vertical++; changed = true; }
    }
    if (changed) probes++;
  }
  return _Delta(probes, horizontal, vertical, shape, maxDx, maxDy);
}

void _assertExactPositiveControl(TextPainter exact, RenderParagraph render, String value) {
  expect(exact.height, closeTo(render.size.height, 0.02));
  for (final range in _ranges(value)) {
    if (range.$1 == range.$2) continue;
    final a = exact.getBoxesForSelection(TextSelection(baseOffset: range.$1, extentOffset: range.$2));
    final b = render.getBoxesForSelection(TextSelection(baseOffset: range.$1, extentOffset: range.$2));
    expect(a.length, b.length, reason: 'positive-control box count');
    for (var i = 0; i < a.length; i++) {
      expect(a[i].left, closeTo(b[i].left, 0.02));
      expect(a[i].right, closeTo(b[i].right, 0.02));
      expect(a[i].top, closeTo(b[i].top, 0.02));
      expect(a[i].bottom, closeTo(b[i].bottom, 0.02));
    }
  }
}

void _assertRepeatable(TextPainter a, TextPainter b, String value) {
  for (final range in _ranges(value)) {
    if (range.$1 == range.$2) continue;
    final x = a.getBoxesForSelection(TextSelection(baseOffset: range.$1, extentOffset: range.$2));
    final y = b.getBoxesForSelection(TextSelection(baseOffset: range.$1, extentOffset: range.$2));
    expect(x.length, y.length);
    for (var i = 0; i < x.length; i++) {
      expect(x[i].left, closeTo(y[i].left, 0.001));
      expect(x[i].right, closeTo(y[i].right, 0.001));
      expect(x[i].top, closeTo(y[i].top, 0.001));
      expect(x[i].bottom, closeTo(y[i].bottom, 0.001));
    }
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final fixture in _fixtures) {
    for (final fontSize in <double>[15, 18]) {
      testWidgets('Production Mirror input isolation ${fixture.$1} font=$fontSize', (tester) async {
        tester.view.physicalSize = const Size(900, 1200);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final value = fixture.$2;
        await tester.pumpWidget(_productionPage(value, fontSize));
        final render = tester.renderObject<RenderParagraph>(find.text(value));
        expect(render.constraints.maxWidth, closeTo(_renderWidth, 0.02));
        final renderStyle = render.text.style!;
        final renderLocale = render.locale;
        expect(renderLocale, isNotNull);
        final measurementStyle = _measurementStyle(fontSize);

        final exact = _exactMirror(render);
        _assertExactPositiveControl(exact, render, value);
        debugPrint('[production-isolation-input ${fixture.$1} font=$fontSize] '
            'renderWidth=${render.constraints.maxWidth} measurementWidth=$_measurementWidth '
            'measurementStyle=$measurementStyle renderStyle=$renderStyle '
            'measurementLocale=null renderLocale=$renderLocale');

        // 1) Width only: keep the live RenderParagraph style and locale fixed.
        final width441 = _painter(render, value: value, style: renderStyle, locale: renderLocale, width: _measurementWidth);
        final width437 = _painter(render, value: value, style: renderStyle, locale: renderLocale, width: _renderWidth);
        final width437Repeat = _painter(render, value: value, style: renderStyle, locale: renderLocale, width: _renderWidth);
        _assertRepeatable(width437, width437Repeat, value);
        debugPrint('[production-isolation-width ${fixture.$1} font=$fontSize] '
            'width441=${_compare(width441, render, value)} width437=${_compare(width437, render, value)}');

        // 2) TextStyle only: width=437 and Locale=RenderParagraph locale.
        final styleBaseline = _painter(render, value: value, style: measurementStyle, locale: renderLocale, width: _renderWidth);
        final styleCandidate = _painter(render, value: value, style: renderStyle, locale: renderLocale, width: _renderWidth);
        final styleRepeat = _painter(render, value: value, style: measurementStyle, locale: renderLocale, width: _renderWidth);
        _assertRepeatable(styleBaseline, styleRepeat, value);
        _assertExactPositiveControl(styleCandidate, render, value);
        debugPrint('[production-isolation-style ${fixture.$1} font=$fontSize] '
            'baseline=${_compare(styleBaseline, render, value)} candidate=${_compare(styleCandidate, render, value)}');

        // 3) Locale only: width=437 and the measurement TextStyle is held fixed.
        final localeBaseline = _painter(render, value: value, style: measurementStyle, locale: null, width: _renderWidth);
        final localeCandidate = _painter(render, value: value, style: measurementStyle, locale: renderLocale, width: _renderWidth);
        final localeRepeat = _painter(render, value: value, style: measurementStyle, locale: null, width: _renderWidth);
        _assertRepeatable(localeBaseline, localeRepeat, value);
        debugPrint('[production-isolation-locale ${fixture.$1} font=$fontSize] '
            'baseline=${_compare(localeBaseline, render, value)} candidate=${_compare(localeCandidate, render, value)}');

        for (final painter in [exact, width441, width437, width437Repeat, styleBaseline, styleCandidate, styleRepeat, localeBaseline, localeCandidate, localeRepeat]) {
          painter.dispose();
        }
      });
    }
  }
}
