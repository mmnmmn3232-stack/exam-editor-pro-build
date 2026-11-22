// ignore_for_file: deprecated_member_use
// Production-mirror diagnostics: isolate individual TextStyle fields, then
// pair only fields that independently alter geometry. No production source edits.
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
const _tolerance = 0.02;

ExamDocument _document(String value, double fontSize) => ExamDocument(
  id: 'production-mirror-textstyle-property-isolation',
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
)..layout(maxWidth: _renderWidth);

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
    for (final match in RegExp(r'\S+').allMatches(value))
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

  bool get hasDifference =>
      probes > 0 || horizontal > 0 || vertical > 0 || shape > 0;

  @override
  String toString() => 'probeDiffs=$probes horizontalDiffs=$horizontal '
      'verticalDiffs=$vertical shapeDiffs=$shape '
      'maxDx=\${maxDx.toStringAsFixed(3)} maxDy=\${maxDy.toStringAsFixed(3)}';
}

_Delta _comparePainters(TextPainter a, TextPainter b, String value) {
  var probes = 0, horizontal = 0, vertical = 0, shape = 0;
  var maxDx = 0.0, maxDy = 0.0;
  for (final range in _ranges(value)) {
    if (range.$1 == range.$2) continue;
    final boxesA = a.getBoxesForSelection(
      TextSelection(baseOffset: range.$1, extentOffset: range.$2),
    );
    final boxesB = b.getBoxesForSelection(
      TextSelection(baseOffset: range.$1, extentOffset: range.$2),
    );
    if (boxesA.length != boxesB.length) {
      probes++;
      shape++;
      continue;
    }
    var changed = false;
    for (var i = 0; i < boxesA.length; i++) {
      final dx = [
        (boxesA[i].left - boxesB[i].left).abs(),
        (boxesA[i].right - boxesB[i].right).abs(),
      ].reduce((x, y) => x > y ? x : y);
      final dy = [
        (boxesA[i].top - boxesB[i].top).abs(),
        (boxesA[i].bottom - boxesB[i].bottom).abs(),
      ].reduce((x, y) => x > y ? x : y);
      if (dx > maxDx) maxDx = dx;
      if (dy > maxDy) maxDy = dy;
      if (dx > _tolerance) { horizontal++; changed = true; }
      if (dy > _tolerance) { vertical++; changed = true; }
    }
    if (changed) probes++;
  }
  return _Delta(probes, horizontal, vertical, shape, maxDx, maxDy);
}

void _assertRepeatable(TextPainter a, TextPainter b, String value) {
  final delta = _comparePainters(a, b, value);
  expect(delta.hasDifference, isFalse,
      reason: 'independent painters must be repeatable: $delta');
}

void _assertPositiveControl(
  TextPainter exact,
  RenderParagraph render,
  String value,
) {
  for (final range in _ranges(value)) {
    if (range.$1 == range.$2) continue;
    final a = exact.getBoxesForSelection(
      TextSelection(baseOffset: range.$1, extentOffset: range.$2),
    );
    final b = render.getBoxesForSelection(
      TextSelection(baseOffset: range.$1, extentOffset: range.$2),
    );
    expect(a.length, b.length, reason: 'positive-control box count');
    for (var i = 0; i < a.length; i++) {
      expect(a[i].left, closeTo(b[i].left, _tolerance));
      expect(a[i].right, closeTo(b[i].right, _tolerance));
      expect(a[i].top, closeTo(b[i].top, _tolerance));
      expect(a[i].bottom, closeTo(b[i].bottom, _tolerance));
    }
  }
}

typedef _StyleMutation = ({
  String name,
  TextStyle Function(TextStyle, TextStyle) apply,
});

const _mutations = <_StyleMutation>[
  (name: 'fontFamily', apply: _copyFontFamily),
  (name: 'letterSpacing', apply: _copyLetterSpacing),
  (name: 'textBaseline', apply: _copyTextBaseline),
  (name: 'leadingDistribution', apply: _copyLeadingDistribution),
  (name: 'height', apply: _copyHeight),
  (name: 'fontWeight', apply: _copyFontWeight),
  (name: 'fontStyle', apply: _copyFontStyle),
];

TextStyle _copyFontFamily(TextStyle base, TextStyle actual) =>
    base.copyWith(fontFamily: actual.fontFamily);
TextStyle _copyLetterSpacing(TextStyle base, TextStyle actual) =>
    base.copyWith(letterSpacing: actual.letterSpacing);
TextStyle _copyTextBaseline(TextStyle base, TextStyle actual) =>
    base.copyWith(textBaseline: actual.textBaseline);
TextStyle _copyLeadingDistribution(TextStyle base, TextStyle actual) =>
    base.copyWith(leadingDistribution: actual.leadingDistribution);
TextStyle _copyHeight(TextStyle base, TextStyle actual) =>
    base.copyWith(height: actual.height);
TextStyle _copyFontWeight(TextStyle base, TextStyle actual) =>
    base.copyWith(fontWeight: actual.fontWeight);
TextStyle _copyFontStyle(TextStyle base, TextStyle actual) =>
    base.copyWith(fontStyle: actual.fontStyle);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final fixture in _fixtures) {
    for (final fontSize in <double>[15, 18]) {
      testWidgets(
        'Production Mirror TextStyle property isolation \${fixture.$1} font=$fontSize',
        (tester) async {
          tester.view.physicalSize = const Size(900, 1200);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          final value = fixture.$2;
          await tester.pumpWidget(_productionPage(value, fontSize));
          final render = tester.renderObject<RenderParagraph>(find.text(value));
          expect(render.constraints.maxWidth, closeTo(_renderWidth, 0.02));
          final actualStyle = render.text.style!;
          final actualLocale = render.locale;
          expect(actualLocale, isNotNull);

          final baselineStyle = _measurementStyle(fontSize);
          final baseline = _painter(
            render, value: value, style: baselineStyle, locale: actualLocale,
          );
          final baselineRepeat = _painter(
            render, value: value, style: baselineStyle, locale: actualLocale,
          );
          final exact = _exactMirror(render);
          _assertRepeatable(baseline, baselineRepeat, value);
          _assertPositiveControl(exact, render, value);

          final baselineParity = _comparePainters(baseline, exact, value);
          debugPrint(
            '[style-property-input \${fixture.$1} font=$fontSize] '
            'width=\${render.constraints.maxWidth} locale=$actualLocale '
            'baselineStyle=$baselineStyle actualStyle=$actualStyle '
            'baselineToExact=$baselineParity',
          );

          final effective = <({String name, TextStyle Function(TextStyle, TextStyle) apply})>[];
          final painters = <TextPainter>[baseline, baselineRepeat, exact];
          for (final mutation in _mutations) {
            final candidateStyle = mutation.apply(baselineStyle, actualStyle);
            final candidate = _painter(
              render, value: value, style: candidateStyle, locale: actualLocale,
            );
            final repeat = _painter(
              render, value: value, style: candidateStyle, locale: actualLocale,
            );
            _assertRepeatable(candidate, repeat, value);
            final fromBaseline = _comparePainters(baseline, candidate, value);
            final toExact = _comparePainters(candidate, exact, value);
            debugPrint(
              '[style-property \${fixture.$1} font=$fontSize] '
              '\${mutation.name} fromBaseline=$fromBaseline toExact=$toExact '
              'candidateStyle=$candidateStyle',
            );
            if (fromBaseline.hasDifference) {
              effective.add((name: mutation.name, apply: mutation.apply));
            }
            painters.addAll([candidate, repeat]);
          }

          // Pairwise interaction is tested only for properties that changed
          // geometry independently in this same production-mirror fixture.
          for (var i = 0; i < effective.length; i++) {
            for (var j = i + 1; j < effective.length; j++) {
              final first = effective[i];
              final second = effective[j];
              final pairStyle = second.apply(
                first.apply(baselineStyle, actualStyle),
                actualStyle,
              );
              final pair = _painter(
                render, value: value, style: pairStyle, locale: actualLocale,
              );
              final pairRepeat = _painter(
                render, value: value, style: pairStyle, locale: actualLocale,
              );
              _assertRepeatable(pair, pairRepeat, value);
              debugPrint(
                '[style-property-pair \${fixture.$1} font=$fontSize] '
                '\${first.name}+\${second.name} '
                'fromBaseline=\${_comparePainters(baseline, pair, value)} '
                'toExact=\${_comparePainters(pair, exact, value)}',
              );
              painters.addAll([pair, pairRepeat]);
            }
          }
          debugPrint(
            '[style-property-effective \${fixture.$1} font=$fontSize] '
            '\${effective.map((item) => item.name).join(',')}',
          );

          for (final painter in painters) {
            painter.dispose();
          }
        },
      );
    }
  }
}
