// ignore_for_file: deprecated_member_use
// Diagnostic-only: compare word and punctuation placement in three paths.
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';

const fixtures = <(String, String)>[
  ('T05-02', 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.'),
  ('T05-03', 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.'),
];
const paragraphKey = Key('word-punctuation-parity');

Widget app(String value, double size, double width) => MaterialApp(
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: Scaffold(body: Center(child: SizedBox(width: width + 28,
    child: Padding(padding: const EdgeInsets.symmetric(horizontal: 14),
      child: SizedBox(width: double.infinity, child: Text(value,
        key: paragraphKey, textDirection: TextDirection.rtl,
        textAlign: TextAlign.right,
        style: TextStyle(color: Colors.black, fontSize: size,
          fontWeight: FontWeight.normal, fontStyle: FontStyle.normal,
          height: QuestionLayout.lineHeight)))))),
));

TextPainter currentPainter(String value, double size, double width) => TextPainter(
  text: TextSpan(text: value, style: TextStyle(fontSize: size,
    height: QuestionLayout.lineHeight, fontWeight: FontWeight.normal,
    fontStyle: FontStyle.normal)),
  textDirection: TextDirection.rtl, textAlign: TextAlign.right,
)..layout(maxWidth: width);

TextPainter matchedPainter(RenderParagraph p) => TextPainter(
  text: p.text, textDirection: p.textDirection, textAlign: p.textAlign,
  textScaler: p.textScaler, maxLines: p.maxLines, locale: p.locale,
  strutStyle: p.strutStyle, textWidthBasis: p.textWidthBasis,
  textHeightBehavior: p.textHeightBehavior,
)..layout(maxWidth: p.constraints.maxWidth);

List<(String, int, int)> probes(String value) {
  final out = <(String, int, int)>[];
  for (final m in RegExp(r'\S+').allMatches(value)) {
    out.add(('word:' + m.group(0)!, m.start, m.end));
  }
  for (final mark in ['.', ',', ':', ';', '!', '?', '،', '؛', '؟',
    '(', ')', '[', ']', '{', '}', '"', '%']) {
    var from = 0;
    while (true) {
      final i = value.indexOf(mark, from);
      if (i < 0) break;
      out.add(('punct:' + mark, i, i + mark.length));
      from = i + mark.length;
    }
  }
  return out;
}

String boxText(List<TextBox> boxes) => boxes.isEmpty ? 'no-box' : boxes.map((b) =>
  'y' + b.top.toStringAsFixed(1) + '-' + b.bottom.toStringAsFixed(1) +
  '/x' + b.left.toStringAsFixed(1) + '-' + b.right.toStringAsFixed(1)).join('|');

String painterGeometry(TextPainter p, int a, int b) =>
  boxText(p.getBoxesForSelection(TextSelection(baseOffset: a, extentOffset: b)));
String renderGeometry(RenderParagraph p, int a, int b) =>
  boxText(p.getBoxesForSelection(TextSelection(baseOffset: a, extentOffset: b)));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final fixture in fixtures) {
    for (final size in <double>[15, 18]) {
      for (final width in <double>[441, 437]) {
        testWidgets('word punctuation offsets ' + fixture.$1 +
          ' size=' + size.toString() + ' width=' + width.toString(), (tester) async {
          final value = fixture.$2;
          await tester.pumpWidget(app(value, size, width));
          final render = tester.renderObject<RenderParagraph>(find.byKey(paragraphKey));
          final current = currentPainter(value, size, width);
          final exact = matchedPainter(render);
          var currentDiffs = 0;
          var exactDiffs = 0;
          final all = probes(value);
          for (final probe in all) {
            final a = painterGeometry(current, probe.$2, probe.$3);
            final b = renderGeometry(render, probe.$2, probe.$3);
            final c = painterGeometry(exact, probe.$2, probe.$3);
            if (a != b) currentDiffs++;
            if (c != b) exactDiffs++;
            debugPrint('[offset ' + fixture.$1 + '] ' + probe.$1 +
              ' @' + probe.$2.toString() + ' current=' +
              (a == b ? 'MATCH' : a) + ' render=' + b +
              ' exact=' + (c == b ? 'MATCH' : c));
          }
          debugPrint('[offset-summary ' + fixture.$1 + ' size=' +
            size.toString() + ' width=' + width.toString() +
            '] probes=' + all.length.toString() +
            ' currentDiffs=' + currentDiffs.toString() +
            ' exactDiffs=' + exactDiffs.toString());

          // Exact-config painter must agree with RenderParagraph for every
          // word and punctuation range, including bidi multi-box selections.
          for (final probe in all) {
            final rb = render.getBoxesForSelection(
              TextSelection(baseOffset: probe.$2, extentOffset: probe.$3));
            final eb = exact.getBoxesForSelection(
              TextSelection(baseOffset: probe.$2, extentOffset: probe.$3));
            expect(eb.length, rb.length);
            for (var i = 0; i < rb.length; i++) {
              expect(eb[i].top, closeTo(rb[i].top, 0.02));
              expect(eb[i].bottom, closeTo(rb[i].bottom, 0.02));
              expect(eb[i].left, closeTo(rb[i].left, 0.02));
              expect(eb[i].right, closeTo(rb[i].right, 0.02));
            }
          }
          current.dispose();
          exact.dispose();
        });
      }
    }
  }
}
