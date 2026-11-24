// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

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

void _dumpRenderGeometry(WidgetTester tester, String fixtureId, String text) {
  final paragraph = tester.renderObject<RenderParagraph>(
    find.byKey(const Key('production-question-text')),
  );
  final renderMetricsPainter = TextPainter(
    text: paragraph.text,
    textDirection: paragraph.textDirection,
    textAlign: paragraph.textAlign,
    textScaler: paragraph.textScaler,
    maxLines: paragraph.maxLines,
    locale: paragraph.locale,
    strutStyle: paragraph.strutStyle,
    textWidthBasis: paragraph.textWidthBasis,
    textHeightBehavior: paragraph.textHeightBehavior,
  )..layout(maxWidth: paragraph.constraints.maxWidth);
  final renderLines = renderMetricsPainter.computeLineMetrics();
  debugPrint('[$fixtureId-RenderParagraph-derived] size=${paragraph.size} '
      'constraints=${paragraph.constraints} '
      'direction=${paragraph.textDirection} align=${paragraph.textAlign} '
      'lineCount=${renderLines.length}');
  for (var i = 0; i < renderLines.length; i++) {
    final line = renderLines[i];
    debugPrint('[$fixtureId-RenderParagraph-derived] line ${i + 1}: left='
        '${line.left.toStringAsFixed(2)} width=${line.width.toStringAsFixed(2)} '
        'baseline=${line.baseline.toStringAsFixed(2)} height=${line.height.toStringAsFixed(2)}');
  }
  renderMetricsPainter.dispose();
  for (final mark in ['.', ',', ':', ';', '(', ')', '[', ']', '"', '%']) {
    var from = 0;
    while (true) {
      final index = text.indexOf(mark, from);
      if (index < 0) break;
      final boxes = paragraph.getBoxesForSelection(
        TextSelection(baseOffset: index, extentOffset: index + mark.length),
      );
      debugPrint('[$fixtureId-RenderParagraph] mark=$mark index=$index boxes='
          '${boxes.map((b) => "(${b.left.toStringAsFixed(2)},"
          "${b.top.toStringAsFixed(2)}-${b.right.toStringAsFixed(2)},"
          "${b.bottom.toStringAsFixed(2)})").join(";")}');
      from = index + mark.length;
    }
  }
}

void _dumpPainterGeometry(String fixtureId, String text, double maxWidth) {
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
  )..layout(maxWidth: maxWidth);
  final lines = painter.computeLineMetrics();
  debugPrint('[$fixtureId-TextPainter] width=$maxWidth lineCount=${lines.length}');
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    debugPrint('[$fixtureId-TextPainter] line ${i + 1}: left='
        '${line.left.toStringAsFixed(2)} width=${line.width.toStringAsFixed(2)} '
        'baseline=${line.baseline.toStringAsFixed(2)}');
  }
  for (final mark in ['.', ',', ':', ';', '(', ')', '[', ']', '"', '%']) {
    var from = 0;
    while (true) {
      final index = text.indexOf(mark, from);
      if (index < 0) break;
      final boxes = painter.getBoxesForSelection(
        TextSelection(baseOffset: index, extentOffset: index + mark.length),
      );
      debugPrint('[$fixtureId-TextPainter] mark=$mark index=$index boxes='
          '${boxes.map((b) => "(${b.left.toStringAsFixed(2)},"
          "${b.top.toStringAsFixed(2)}-${b.right.toStringAsFixed(2)},"
          "${b.bottom.toStringAsFixed(2)})").join(";")}');
      from = index + mark.length;
    }
  }
  painter.dispose();
}

void main() {
  testWidgets('T05-02: production RTL mixed-language wrapped punctuation geometry',
      (tester) async {
    await tester.pumpWidget(_productionQuestion(text: _rtlFixtureT0502));
    _dumpRenderGeometry(tester, 'T05-02', _rtlFixtureT0502);
    _dumpPainterGeometry('T05-02', _rtlFixtureT0502, 437);
    expect(find.byKey(const Key('production-question-text')), findsOneWidget);
    final paragraph = tester.renderObject<RenderParagraph>(
      find.byKey(const Key('production-question-text')),
    );
    expect(paragraph.size.height, greaterThan(0));
  });

  testWidgets('T05-03: production RTL brackets, quotes and decimal punctuation',
      (tester) async {
    await tester.pumpWidget(_productionQuestion(text: _rtlFixtureT0503));
    _dumpRenderGeometry(tester, 'T05-03', _rtlFixtureT0503);
    _dumpPainterGeometry('T05-03', _rtlFixtureT0503, 437);
    expect(find.byKey(const Key('production-question-text')), findsOneWidget);
    final paragraph = tester.renderObject<RenderParagraph>(
      find.byKey(const Key('production-question-text')),
    );
    expect(paragraph.size.height, greaterThan(0));
  });

  testWidgets('diagnostic: isolate RenderParagraph settings against manual painter', (tester) async {
    for (final fixture in [
      ('T05-02', _rtlFixtureT0502),
      ('T05-03', _rtlFixtureT0503),
    ]) {
      await tester.pumpWidget(_productionQuestion(text: fixture.$2));
      final paragraph = tester.renderObject<RenderParagraph>(
        find.byKey(const Key('production-question-text')),
      );
      _dumpManualSettingVariants(fixture.$1, fixture.$2, paragraph);
    }
  });

  testWidgets('fixture geometry can be compared at nearby render widths',
      (tester) async {
    await tester.pumpWidget(_productionQuestion(
      text: _rtlFixtureT0503,
      pageScale: 1,
    ));
    final baselineSize = tester.renderObject<RenderParagraph>(
      find.byKey(const Key('production-question-text')),
    ).size;

    await tester.pumpWidget(_productionQuestion(
      text: _rtlFixtureT0503,
      pageScale: 1,
      widthFactor: 0.98,
    ));
    final narrowedSize = tester.renderObject<RenderParagraph>(
      find.byKey(const Key('production-question-text')),
    ).size;

    debugPrint('[T05-width-boundary] baselineSize=$baselineSize '
        'narrowedSize=$narrowedSize');
    expect(baselineSize.height, greaterThan(0));
    expect(narrowedSize.height, greaterThan(0));
  });
  testWidgets('diagnostic: direct RenderParagraph vs matched TextPainter vs manual',
      (tester) async {
    for (final fixture in [
      ('T05-02', _rtlFixtureT0502),
      ('T05-03', _rtlFixtureT0503),
    ]) {
      await tester.pumpWidget(_productionQuestion(text: fixture.$2));
      _dumpParityIsolation(tester, fixture.$1, fixture.$2);
      _dumpPainterGeometry('${fixture.$1}-manual', fixture.$2, 437);
      final paragraph = tester.renderObject<RenderParagraph>(
        find.byKey(const Key('production-question-text')),
      );
      final directBoxes = paragraph.getBoxesForSelection(
        TextSelection(baseOffset: 0, extentOffset: fixture.$2.length),
      );
      expect(directBoxes, isNotEmpty);
    }
  });
  testWidgets('diagnostic: compare TextSpan tree and constructor source', (tester) async {
    for (final fixture in [
      ('T05-02', _rtlFixtureT0502),
      ('T05-03', _rtlFixtureT0503),
    ]) {
      await tester.pumpWidget(_productionQuestion(text: fixture.$2));
      final p = tester.renderObject<RenderParagraph>(find.byKey(const Key('production-question-text')));
      debugPrint('[${fixture.$1}-spanTree] ${_describeSpanTree(p.text)}');
      debugPrint('[${fixture.$1}-paragraph] style=${p.text.style} direction=${p.textDirection} align=${p.textAlign} maxLines=${p.maxLines} constraints=${p.constraints} textScaler=${p.textScaler} locale=${p.locale} strut=${p.strutStyle} widthBasis=${p.textWidthBasis} heightBehavior=${p.textHeightBehavior}');
      _dumpStyleMatrix(fixture.$1, fixture.$2, p);
      _dumpConfirmatoryStyleProbes(fixture.$1, fixture.$2, p);
      final manualStyle = const TextStyle(fontFamily: 'Arial', fontSize: 15, height: 1.45);
      final probes = <String, TextPainter Function()>{
        'manual-span-matched-settings': () => TextPainter(
          text: TextSpan(text: fixture.$2, style: manualStyle),
          textDirection: TextDirection.rtl, textAlign: TextAlign.right,
          textScaler: p.textScaler, maxLines: p.maxLines, locale: p.locale,
          strutStyle: p.strutStyle, textWidthBasis: p.textWidthBasis,
          textHeightBehavior: p.textHeightBehavior),
        'paragraph-span-manual-settings': () => TextPainter(
          text: p.text, textDirection: TextDirection.rtl, textAlign: TextAlign.right),
      };
      for (final probe in probes.entries) {
        final painter = probe.value()..layout(maxWidth: p.constraints.maxWidth);
        final metrics = painter.computeLineMetrics();
        debugPrint('[${fixture.$1}-${probe.key}] lineCount=${metrics.length}');
        for (var i=0; i<metrics.length; i++) {
          final m=metrics[i];
          debugPrint('[${fixture.$1}-${probe.key}] line ${i+1}: left=${m.left.toStringAsFixed(2)} width=${m.width.toStringAsFixed(2)} baseline=${m.baseline.toStringAsFixed(2)}');
        }
        painter.dispose();
      }
    }
  });


}


// Diagnostic-only parity isolation: measure the live RenderParagraph directly,
// then compare with a TextPainter rebuilt using its exposed configuration.
void _dumpParityIsolation(WidgetTester tester, String fixtureId, String text) {
  final paragraph = tester.renderObject<RenderParagraph>(
    find.byKey(const Key('production-question-text')),
  );
  // RenderParagraph exposes selection boxes but not direct LineMetrics. Group
  // those boxes by vertical extent to obtain live-rendered line rectangles.
  final directBoxes = paragraph.getBoxesForSelection(
    TextSelection(baseOffset: 0, extentOffset: text.length),
  );
  final directLines = <Rect>[];
  for (final box in directBoxes) {
    final rect = Rect.fromLTRB(box.left, box.top, box.right, box.bottom);
    final match = directLines.indexWhere(
      (line) => (line.top - rect.top).abs() < 0.5 &&
          (line.bottom - rect.bottom).abs() < 0.5,
    );
    if (match < 0) {
      directLines.add(rect);
    } else {
      directLines[match] = directLines[match].expandToInclude(rect);
    }
  }
  directLines.sort((a, b) => a.top.compareTo(b.top));
  debugPrint('[$fixtureId-RenderParagraph-selection-boxes] '
      'lineCount=${directLines.length}');
  for (var i = 0; i < directLines.length; i++) {
    final line = directLines[i];
    debugPrint('[$fixtureId-RenderParagraph-selection-boxes] line ${i + 1}: '
        'left=${line.left.toStringAsFixed(2)} '
        'width=${line.width.toStringAsFixed(2)} '
        'top=${line.top.toStringAsFixed(2)} '
        'height=${line.height.toStringAsFixed(2)}');
  }

  final matched = TextPainter(
    text: paragraph.text,
    textDirection: paragraph.textDirection,
    textAlign: paragraph.textAlign,
    textScaler: paragraph.textScaler,
    maxLines: paragraph.maxLines,
    locale: paragraph.locale,
    strutStyle: paragraph.strutStyle,
    textWidthBasis: paragraph.textWidthBasis,
    textHeightBehavior: paragraph.textHeightBehavior,
  )..layout(maxWidth: paragraph.constraints.maxWidth);
  final matchedLines = matched.computeLineMetrics();
  debugPrint('[$fixtureId-TextPainter-matched] '
      'width=${paragraph.constraints.maxWidth} lineCount=${matchedLines.length}');
  for (var i = 0; i < matchedLines.length; i++) {
    final line = matchedLines[i];
    debugPrint('[$fixtureId-TextPainter-matched] line ${i + 1}: '
        'left=${line.left.toStringAsFixed(2)} '
        'width=${line.width.toStringAsFixed(2)} '
        'baseline=${line.baseline.toStringAsFixed(2)} '
        'height=${line.height.toStringAsFixed(2)}');
  }

  for (final mark in ['.', ',', ':', ';', '(', ')', '[', ']', '"', '%']) {
    var from = 0;
    while (true) {
      final index = text.indexOf(mark, from);
      if (index < 0) break;
      final renderBoxes = paragraph.getBoxesForSelection(
        TextSelection(baseOffset: index, extentOffset: index + mark.length),
      );
      final matchedBoxes = matched.getBoxesForSelection(
        TextSelection(baseOffset: index, extentOffset: index + mark.length),
      );
      debugPrint('[$fixtureId-parity] mark=$mark index=$index '
          'render=${renderBoxes.map((b) => "(${b.left.toStringAsFixed(2)},"
              "${b.top.toStringAsFixed(2)}-${b.right.toStringAsFixed(2)},"
              "${b.bottom.toStringAsFixed(2)})").join(";")} '
          'matched=${matchedBoxes.map((b) => "(${b.left.toStringAsFixed(2)},"
              "${b.top.toStringAsFixed(2)}-${b.right.toStringAsFixed(2)},"
              "${b.bottom.toStringAsFixed(2)})").join(";")}');
      from = index + mark.length;
    }
  }
  matched.dispose();
}

// Diagnostic: apply each exposed RenderParagraph property independently to the
// manual TextPainter. This is a screening experiment, not proof of causality.
void _dumpManualSettingVariants(String fixtureId, String text, RenderParagraph p) {
  final style = const TextStyle(
    fontFamily: 'Arial',
    fontSize: 15,
    fontWeight: FontWeight.normal,
    fontStyle: FontStyle.normal,
    height: 1.45,
  );
  final variants = <String, TextPainter Function()>{
    'manual-baseline': () => TextPainter(text: TextSpan(text: text, style: style), textDirection: TextDirection.rtl, textAlign: TextAlign.right),
    'plus-textScaler': () => TextPainter(text: TextSpan(text: text, style: style), textDirection: TextDirection.rtl, textAlign: TextAlign.right, textScaler: p.textScaler),
    'plus-maxLines': () => TextPainter(text: TextSpan(text: text, style: style), textDirection: TextDirection.rtl, textAlign: TextAlign.right, maxLines: p.maxLines),
    'plus-locale': () => TextPainter(text: TextSpan(text: text, style: style), textDirection: TextDirection.rtl, textAlign: TextAlign.right, locale: p.locale),
    'plus-strut': () => TextPainter(text: TextSpan(text: text, style: style), textDirection: TextDirection.rtl, textAlign: TextAlign.right, strutStyle: p.strutStyle),
    'plus-widthBasis': () => TextPainter(text: TextSpan(text: text, style: style), textDirection: TextDirection.rtl, textAlign: TextAlign.right, textWidthBasis: p.textWidthBasis),
    'plus-textHeightBehavior': () => TextPainter(text: TextSpan(text: text, style: style), textDirection: TextDirection.rtl, textAlign: TextAlign.right, textHeightBehavior: p.textHeightBehavior),
  };
  for (final entry in variants.entries) {
    final painter = entry.value()..layout(maxWidth: p.constraints.maxWidth);
    final metrics = painter.computeLineMetrics();
    debugPrint('[$fixtureId-${entry.key}] lineCount=${metrics.length}');
    for (var i = 0; i < metrics.length; i++) {
      final m = metrics[i];
      debugPrint('[$fixtureId-${entry.key}] line ${i+1}: left=${m.left.toStringAsFixed(2)} width=${m.width.toStringAsFixed(2)} baseline=${m.baseline.toStringAsFixed(2)} height=${m.height.toStringAsFixed(2)}');
    }
    final indices = fixtureId == 'T05-03' ? [23, 44, 55, 56, 90, 94, 112, 113] : [68, 86, 149];
    for (final index in indices) {
      final boxes = painter.getBoxesForSelection(TextSelection(baseOffset: index, extentOffset: index+1));
      debugPrint('[$fixtureId-${entry.key}] selection@index boxes=${boxes.map((b) => '(${b.left.toStringAsFixed(2)},${b.top.toStringAsFixed(2)}-${b.right.toStringAsFixed(2)},${b.bottom.toStringAsFixed(2)})').join(';')}');
    }
    painter.dispose();
  }
}


// Diagnostic matrix: isolate style differences surfaced by the paragraph span.
void _dumpStyleMatrix(String fixtureId, String text, RenderParagraph p) {
  const base = TextStyle(fontFamily: 'Arial', fontSize: 15, height: 1.45);
  final style = p.text.style ?? base;
  final variants = <String, TextStyle>{
    'manual-baseline': base,
    'manual-letterSpacing-0.3': base.copyWith(letterSpacing: 0.3),
    'manual-height-1.4': base.copyWith(height: 1.4),
    'manual-letterSpacing-height': base.copyWith(letterSpacing: 0.3, height: 1.4),
    'paragraph-style-plain-span': style,
  };
  for (final entry in variants.entries) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: entry.value),
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
    )..layout(maxWidth: p.constraints.maxWidth);
    final metrics = painter.computeLineMetrics();
    debugPrint('[$fixtureId-styleMatrix-${entry.key}] lineCount=${metrics.length}');
    for (var i = 0; i < metrics.length; i++) {
      final m = metrics[i];
      debugPrint('[$fixtureId-styleMatrix-${entry.key}] line ${i + 1}: left=${m.left.toStringAsFixed(2)} width=${m.width.toStringAsFixed(2)} baseline=${m.baseline.toStringAsFixed(2)} height=${m.height.toStringAsFixed(2)}');
    }
    final indices = fixtureId == 'T05-03' ? [23, 44, 55, 56, 90, 94, 112, 113] : [68, 86, 149];
    for (final index in indices) {
      final boxes = painter.getBoxesForSelection(TextSelection(baseOffset: index, extentOffset: index + 1));
      final boxSummary = boxes.map((b) =>
          '(${b.left.toStringAsFixed(2)},${b.top.toStringAsFixed(2)}-'
          '${b.right.toStringAsFixed(2)},${b.bottom.toStringAsFixed(2)})').join(';');
      debugPrint('[$fixtureId-styleMatrix-${entry.key}] selection@$index boxes=$boxSummary');
    }
    painter.dispose();
  }
}

// Confirmatory diagnostic: letterSpacing A-B-A while height and leading
// distribution are fixed, then compare original span, flattening, and inheritance.
void _dumpConfirmatoryStyleProbes(String fixtureId, String text, RenderParagraph p) {
  final effective = p.text.style ?? const TextStyle(fontFamily: 'Arial', fontSize: 15);
  TextStyle controlledStyle({required double height, double? letterSpacing}) =>
      TextStyle(
        fontFamily: effective.fontFamily ?? 'Arial',
        fontFamilyFallback: effective.fontFamilyFallback,
        package: effective.package,
        fontSize: effective.fontSize ?? 15,
        fontWeight: effective.fontWeight ?? FontWeight.normal,
        fontStyle: effective.fontStyle ?? FontStyle.normal,
        fontFeatures: effective.fontFeatures,
        fontVariations: effective.fontVariations,
        textBaseline: effective.textBaseline,
        color: effective.color,
        inherit: effective.inherit,
        height: height,
        leadingDistribution: effective.leadingDistribution ?? TextLeadingDistribution.even,
        letterSpacing: letterSpacing,
        wordSpacing: effective.wordSpacing,
        locale: effective.locale,
      );

  final indices = fixtureId == 'T05-03'
      ? [23, 44, 55, 56, 90, 94, 112, 113]
      : [68, 86, 149];

  String probe(String label, InlineSpan span) {
    final painter = TextPainter(
      text: span,
      textDirection: p.textDirection,
      textAlign: p.textAlign,
      textScaler: p.textScaler,
      maxLines: p.maxLines,
      locale: p.locale,
      strutStyle: p.strutStyle,
      textWidthBasis: p.textWidthBasis,
      textHeightBehavior: p.textHeightBehavior,
    )..layout(maxWidth: p.constraints.maxWidth);
    final metrics = painter.computeLineMetrics();
    final signatureParts = <String>[];
    debugPrint('[$fixtureId-confirm-$label] lineCount=${metrics.length}');
    for (var i = 0; i < metrics.length; i++) {
      final m = metrics[i];
      final part = '${m.left.toStringAsFixed(2)},${m.width.toStringAsFixed(2)},'
          '${m.baseline.toStringAsFixed(2)},${m.height.toStringAsFixed(2)}';
      signatureParts.add(part);
      debugPrint('[$fixtureId-confirm-$label] line ${i+1}: left=${m.left.toStringAsFixed(2)} '
          'width=${m.width.toStringAsFixed(2)} baseline=${m.baseline.toStringAsFixed(2)} '
          'height=${m.height.toStringAsFixed(2)}');
    }
    for (final index in indices) {
      final boxes = painter.getBoxesForSelection(
        TextSelection(baseOffset: index, extentOffset: index + 1),
      );
      final summary = boxes.map((b) =>
          '(${b.left.toStringAsFixed(2)},${b.top.toStringAsFixed(2)}-'
          '${b.right.toStringAsFixed(2)},${b.bottom.toStringAsFixed(2)})').join(';');
      signatureParts.add('sel$index=$summary');
      debugPrint('[$fixtureId-confirm-$label] selection@$index boxes=$summary');
    }
    painter.dispose();
    return signatureParts.join('|');
  }

  // A-B-A: only letterSpacing toggles; height=1.4 and leading distribution
  // remain fixed. The repeated OFF should reproduce exactly.
  final offA = probe('letterSpacing-OFF-A', TextSpan(
    text: text, style: controlledStyle(height: 1.4)));
  final on = probe('letterSpacing-ON-0.3', TextSpan(
    text: text, style: controlledStyle(height: 1.4, letterSpacing: 0.3)));
  final offB = probe('letterSpacing-OFF-B', TextSpan(
    text: text, style: controlledStyle(height: 1.4)));
  expect(offB, equals(offA), reason: 'A-B-A OFF replications must be stable');
  expect(on, isNot(equals(offA)), reason: 'letterSpacing toggle must change geometry');

  // Height control with letterSpacing ON and leading distribution fixed.
  final heightAlt = probe('height-1.45-letterSpacing-ON',
      TextSpan(text: text, style: controlledStyle(height: 1.45, letterSpacing: 0.3)));
  expect(heightAlt, isNot(equals(on)), reason: 'height control should change vertical geometry');

  // Original span tree versus flattened effective-style text versus a child
  // inheriting the same root style. The original paragraph has no child spans.
  final original = probe('original-tree-matched-settings', p.text);
  expect(
    on,
    equals(original),
    reason: 'letterSpacing ON with fixed height/leading distribution must match the original paragraph span',
  );
  expect(
    offA,
    isNot(equals(original)),
    reason: 'letterSpacing OFF must remain distinguishable from the paragraph span',
  );
  final flattened = probe('flattened-effective-style-matched-settings',
      TextSpan(text: text, style: p.text.style));
  final inherited = probe('parent-style-child-inheritance-matched-settings',
      TextSpan(style: p.text.style, children: [TextSpan(text: text)]));
  expect(flattened, equals(original), reason: 'flattening should preserve span geometry');
  expect(inherited, equals(original), reason: 'style inheritance should preserve geometry');
}

String _describeSpanTree(InlineSpan span) {
  if (span is TextSpan) {
    final style = span.style;
    final own = 'TextSpan(textLength=${span.text?.length ?? 0},style=$style,children=${span.children?.length})';
    return span.children == null || span.children!.isEmpty
        ? own
        : '$own[${span.children!.map(_describeSpanTree).join(' | ')}]';
  }
  return span.runtimeType.toString();
}
