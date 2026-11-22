// ignore_for_file: prefer_interpolation_to_compose_strings
// Diagnostic output is assembled from labeled fragments to keep measurement
// fields readable and stable in CI logs.

// Diagnostic-only width isolation.
// All TextPainter configuration is copied from one live RenderParagraph.
// Only maxWidth changes between candidates. No production code is modified.
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

const _fixtures = <(String, String)>[
  ('T05-02', 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.'),
  ('T05-03', 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.'),
];
const _paragraphKey = Key('width-only-isolation');
const _referenceWidth = 437.0;
const _candidateWidths = <double>[441, 440, 439, 438, 437];

Widget _app(String value, double fontSize) => MaterialApp(
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: Scaffold(
    body: Center(
      child: SizedBox(
        width: _referenceWidth,
        child: Text(
          value,
          key: _paragraphKey,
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

TextPainter _painterAtWidth(RenderParagraph paragraph, double width) =>
    TextPainter(
      text: paragraph.text,
      textDirection: paragraph.textDirection,
      textAlign: paragraph.textAlign,
      textScaler: paragraph.textScaler,
      maxLines: paragraph.maxLines,
      locale: paragraph.locale,
      strutStyle: paragraph.strutStyle,
      textWidthBasis: paragraph.textWidthBasis,
      textHeightBehavior: paragraph.textHeightBehavior,
    )..layout(maxWidth: width);

List<(String, int, int)> _probes(String value) {
  final result = <(String, int, int)>[];
  for (final match in RegExp(r'\S+').allMatches(value)) {
    result.add(('word:' + match.group(0)!, match.start, match.end));
  }
  for (final mark in <String>[
    '.', ',', ':', ';', '!', '?', '،', '؛', '؟',
    '(', ')', '[', ']', '{', '}', '"', '%',
  ]) {
    var from = 0;
    while (true) {
      final index = value.indexOf(mark, from);
      if (index < 0) break;
      result.add(('punct:' + mark, index, index + mark.length));
      from = index + mark.length;
    }
  }
  return result;
}

List<TextBox> _boxes(TextPainter painter, int start, int end) =>
    painter.getBoxesForSelection(
      TextSelection(baseOffset: start, extentOffset: end),
    );

List<TextBox> _renderBoxes(RenderParagraph paragraph, int start, int end) =>
    paragraph.getBoxesForSelection(
      TextSelection(baseOffset: start, extentOffset: end),
    );

int _lineCount(TextPainter painter) => painter.computeLineMetrics().length;

String _signature(TextPainter painter, String value) {
  final parts = <String>[
    'lines:' + _lineCount(painter).toString(),
    'height:' + painter.height.toStringAsFixed(3),
  ];
  for (final probe in _probes(value)) {
    final boxes = _boxes(painter, probe.$2, probe.$3);
    final geometry = boxes.map((b) =>
      b.left.toStringAsFixed(3) + ',' +
      b.top.toStringAsFixed(3) + ',' +
      b.right.toStringAsFixed(3) + ',' +
      b.bottom.toStringAsFixed(3)
    ).join('|');
    parts.add(probe.$1 + ':' + geometry);
  }
  return parts.join(';');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final fixture in _fixtures) {
    for (final fontSize in <double>[15, 18]) {
      testWidgets(
        'width-only isolation ' + fixture.$1 + ' font=' + fontSize.toString(),
        (tester) async {
          final value = fixture.$2;
          await tester.pumpWidget(_app(value, fontSize));

          final render = tester.renderObject<RenderParagraph>(
            find.byKey(_paragraphKey),
          );
          final renderLines = _painterAtWidth(render, _referenceWidth);
          final renderLineCount = _lineCount(renderLines);
          final renderHeight = render.size.height;
          final probes = _probes(value);

          debugPrint(
            '[width-only reference ' + fixture.$1 +
            ' size=' + fontSize.toString() +
            '] width=' + render.constraints.maxWidth.toString() +
            ' lines=' + renderLineCount.toString() +
            ' height=' + renderHeight.toStringAsFixed(3) +
            ' probes=' + probes.length.toString(),
          );

          for (final width in _candidateWidths) {
            final first = _painterAtWidth(render, width);
            final second = _painterAtWidth(render, width);
            expect(
              _signature(second, value),
              _signature(first, value),
              reason: 'Repeated width=' + width.toString() +
                  ' must produce identical geometry',
            );

            var horizontalDiffs = 0;
            var verticalDiffs = 0;
            var shapeDiffs = 0;
            var maxHorizontalDelta = 0.0;
            var maxVerticalDelta = 0.0;
            var comparedBoxes = 0;

            for (final probe in probes) {
              final candidateBoxes = _boxes(first, probe.$2, probe.$3);
              final actualBoxes = _renderBoxes(render, probe.$2, probe.$3);
              if (candidateBoxes.length != actualBoxes.length) {
                shapeDiffs++;
                continue;
              }
              for (var i = 0; i < candidateBoxes.length; i++) {
                final candidate = candidateBoxes[i];
                final actual = actualBoxes[i];
                final dx = [
                  (candidate.left - actual.left).abs(),
                  (candidate.right - actual.right).abs(),
                ].reduce((a, b) => a > b ? a : b);
                final dy = [
                  (candidate.top - actual.top).abs(),
                  (candidate.bottom - actual.bottom).abs(),
                ].reduce((a, b) => a > b ? a : b);
                if (dx > 0.02) horizontalDiffs++;
                if (dy > 0.02) verticalDiffs++;
                if (dx > maxHorizontalDelta) maxHorizontalDelta = dx;
                if (dy > maxVerticalDelta) maxVerticalDelta = dy;
                comparedBoxes++;
              }
            }

            final candidateLines = _lineCount(first);
            debugPrint(
              '[width-only ' + fixture.$1 +
              ' size=' + fontSize.toString() +
              ' width=' + width.toString() +
              '] lines=' + candidateLines.toString() +
              ' lineDelta=' + (candidateLines - renderLineCount).toString() +
              ' height=' + first.height.toStringAsFixed(3) +
              ' heightDelta=' + (first.height - renderHeight).toStringAsFixed(3) +
              ' horizontalDiffs=' + horizontalDiffs.toString() +
              ' verticalDiffs=' + verticalDiffs.toString() +
              ' shapeDiffs=' + shapeDiffs.toString() +
              ' comparedBoxes=' + comparedBoxes.toString() +
              ' maxDx=' + maxHorizontalDelta.toStringAsFixed(3) +
              ' maxDy=' + maxVerticalDelta.toStringAsFixed(3),
            );

            if (width == _referenceWidth) {
              expect(candidateLines, renderLineCount);
              expect(horizontalDiffs, 0);
              expect(verticalDiffs, 0);
              expect(shapeDiffs, 0);
            }

            first.dispose();
            second.dispose();
          }

          renderLines.dispose();
        },
      );
    }
  }
}
