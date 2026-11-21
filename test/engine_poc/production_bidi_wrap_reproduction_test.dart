import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

/// Diagnostic reproduction of the production question-body widget path.
/// Mirrors Arial theme, element width, outer padding, question padding,
/// font size/style/weight, line height, direction, and alignment.
/// Geometry is logged without asserting a guessed bidi punctuation outcome.
const _rtlFixtureT0502 =
    'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, '
    'then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.';
const _rtlFixtureT0503 =
    'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها '
    'تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.';

Widget _productionQuestion({
  required String text,
  double pageScale = 1,
  double widthFactor = 1,
  TextDirection direction = TextDirection.rtl,
  TextAlign alignment = TextAlign.right,
}) {
  return MaterialApp(
    theme: ThemeData(fontFamily: 'Arial'),
    home: Scaffold(
      body: Center(
        child: SizedBox(
          width: 475 * pageScale * widthFactor,
          child: Container(
            padding: EdgeInsets.all(5 * pageScale),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 14 * pageScale),
              child: SizedBox(
                width: double.infinity,
                child: Text(
                  text,
                  key: const Key('production-question-text'),
                  textDirection: direction,
                  textAlign: alignment,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 15 * pageScale,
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
}

void _dumpTextGeometry(WidgetTester tester, String fixtureId, String text) {
  final paragraph = tester.renderObject<RenderParagraph>(
    find.byKey(const Key('production-question-text')),
  );
  final lines = paragraph.computeLineMetrics();
  debugPrint('[' + fixtureId + '] direction=' + paragraph.textDirection.toString() +
      ' align=' + paragraph.textAlign.toString() +
      ' width=' + paragraph.size.width.toString() + ' lineCount=' + lines.length.toString());
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    debugPrint('[' + fixtureId + '] line ' + (i + 1).toString() +
        ': left=' + line.left.toStringAsFixed(2) +
        ' width=' + line.width.toStringAsFixed(2) +
        ' baseline=' + line.baseline.toStringAsFixed(2) +
        ' height=' + line.height.toStringAsFixed(2));
  }

  // Selection boxes are diagnostic only; no expected visual side is assumed.
  for (final mark in ['.', ',', ':', ';', '(', ')', '[', ']', '"', '%']) {
    var from = 0;
    while (true) {
      final index = text.indexOf(mark, from);
      if (index < 0) break;
      final boxes = paragraph.getBoxesForSelection(
        TextSelection(baseOffset: index, extentOffset: index + mark.length),
      );
      debugPrint('[' + fixtureId + '] mark=' + mark + ' index=' + index.toString() +
          ' boxes=' + boxes.map((b) => '(' + b.left.toStringAsFixed(2) + ',' +
          b.top.toStringAsFixed(2) + '-' + b.right.toStringAsFixed(2) + ',' +
          b.bottom.toStringAsFixed(2) + ')').join(';'));
      from = index + mark.length;
    }
  }
}


void _dumpPainterGeometry(String fixtureId, String text) {
  final painter = TextPainter(
    text: TextSpan(
      text: text,
      style: const TextStyle(
        fontFamily: 'Arial',
        fontSize: 15,
        fontWeight: FontWeight.normal,
        fontStyle: FontStyle.normal,
        height: 1.45,
      ),
    ),
    textDirection: TextDirection.rtl,
    textAlign: TextAlign.right,
  )..layout(maxWidth: 441);
  final lines = painter.computeLineMetrics();
  debugPrint('[' + fixtureId + '-TextPainter] width=441 lineCount=' + lines.length.toString());
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    debugPrint('[' + fixtureId + '-TextPainter] line ' + (i + 1).toString() +
        ': left=' + line.left.toStringAsFixed(2) +
        ' width=' + line.width.toStringAsFixed(2) +
        ' baseline=' + line.baseline.toStringAsFixed(2));
  }
  for (final mark in ['.', ',', ':', ';', '(', ')', '[', ']', '"', '%']) {
    var from = 0;
    while (true) {
      final index = text.indexOf(mark, from);
      if (index < 0) break;
      final boxes = painter.getBoxesForSelection(
        TextSelection(baseOffset: index, extentOffset: index + mark.length),
      );
      debugPrint('[' + fixtureId + '-TextPainter] mark=' + mark +
          ' index=' + index.toString() + ' boxes=' +
          boxes.map((b) => '(' + b.left.toStringAsFixed(2) + ',' +
              b.top.toStringAsFixed(2) + '-' + b.right.toStringAsFixed(2) +
              ',' + b.bottom.toStringAsFixed(2) + ')').join(';'));
      from = index + mark.length;
    }
  }
  painter.dispose();
}

void main() {
  testWidgets('T05-02: production RTL mixed-language wrapped punctuation geometry',
      (tester) async {
    await tester.pumpWidget(_productionQuestion(text: _rtlFixtureT0502));
    _dumpTextGeometry(tester, 'T05-02', _rtlFixtureT0502);
    _dumpPainterGeometry('T05-02', _rtlFixtureT0502);
    expect(find.byKey(const Key('production-question-text')), findsOneWidget);
    expect(tester.renderObject<RenderParagraph>(
      find.byKey(const Key('production-question-text')),
    ).computeLineMetrics().length, greaterThan(1));
  });

  testWidgets('T05-03: production RTL brackets, quotes and decimal punctuation',
      (tester) async {
    await tester.pumpWidget(_productionQuestion(text: _rtlFixtureT0503));
    _dumpTextGeometry(tester, 'T05-03', _rtlFixtureT0503);
    _dumpPainterGeometry('T05-03', _rtlFixtureT0503);
    expect(find.byKey(const Key('production-question-text')), findsOneWidget);
    expect(tester.renderObject<RenderParagraph>(
      find.byKey(const Key('production-question-text')),
    ).computeLineMetrics().length, greaterThan(1));
  });

  testWidgets('fixture geometry can be compared at nearby render widths',
      (tester) async {
    await tester.pumpWidget(_productionQuestion(
      text: _rtlFixtureT0503,
      pageScale: 1,
    ));
    final baselineLines = tester.renderObject<RenderParagraph>(
      find.byKey(const Key('production-question-text')),
    ).computeLineMetrics().length;

    await tester.pumpWidget(_productionQuestion(
      text: _rtlFixtureT0503,
      pageScale: 1,\n      widthFactor: 0.98,
    ));
    final narrowedLines = tester.renderObject<RenderParagraph>(
      find.byKey(const Key('production-question-text')),
    ).computeLineMetrics().length;

    debugPrint('[T05-width-boundary] baselineLines=' + baselineLines.toString() +
        ' narrowedLines=' + narrowedLines.toString());
    expect(baselineLines, greaterThan(0));
    expect(narrowedLines, greaterThan(0));
  });
}
