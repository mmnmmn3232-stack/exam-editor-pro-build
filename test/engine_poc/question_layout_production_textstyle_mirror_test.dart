// Production Mirror: isolate the effective production TextStyle for T05-02/15px.
// Test-only diagnostic. No production source changes.
 // ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

const _value = 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.';
const _widths = <double>[441.0, 437.0];
const _tol = 0.02;

List<(int, int)> _ranges() => [
  for (final m in RegExp(r'\\S+').allMatches(_value)) (m.start, m.end),
  for (final mark in <String>['.', ',', ':', ';', '!', '?', '،', '؛', '؟', '(', ')', '[', ']', '"', '%'])
    for (var i = 0; i < _value.length; i++)
      if (_value[i] == mark) (i, i + 1),
];

Widget _mirror(double width) => MaterialApp(
  locale: const Locale('en', 'US'),
  supportedLocales: const [Locale('en', 'US')],
  theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: Directionality(
    textDirection: TextDirection.rtl,
    child: Center(
      child: SizedBox(
        width: width,
        child: Text(
          _value,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 15,
            height: 1.45,
            fontWeight: FontWeight.normal,
            fontStyle: FontStyle.normal,
          ),
        ),
      ),
    ),
  ),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('T05-02/15px effective production TextStyle parity at 441 and 437', (tester) async {
    tester.view.physicalSize = const Size(1000, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final width in _widths) {
      await tester.pumpWidget(_mirror(width));
      final render = tester.renderObject<RenderParagraph>(find.text(_value));
      final effectiveStyle = render.text.style;
      expect(effectiveStyle, isNotNull);
      expect(render.locale, const Locale('en', 'US'));
      expect(effectiveStyle!.fontFamily, 'Arial');
      expect(effectiveStyle.fontSize, 15);
      expect(effectiveStyle.height, 1.45);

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
        'locale=${render.locale} style=${effectiveStyle} '
        'lines=${aMetrics.length} boxDiffs=$boxDiffs '
        'horizontalDiffs=$horizontalDiffs verticalDiffs=$verticalDiffs '
        'maxDx=${maxDx.toStringAsFixed(4)} maxDy=${maxDy.toStringAsFixed(4)} '
        'baseline=${aMetrics.map((m) => m.baseline.toStringAsFixed(4)).join(",")} '
        'ascent=${aMetrics.map((m) => m.ascent.toStringAsFixed(4)).join(",")} '
        'descent=${aMetrics.map((m) => m.descent.toStringAsFixed(4)).join(",")}');

      candidate.dispose();
      reference.dispose();
    }
  });
}
