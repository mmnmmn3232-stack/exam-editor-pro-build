import 'package:flutter/material.dart';
import 'package:flutter_test/flutter.dart';

const fixtures = <String, String>{
  'T05-02': 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.',
  'T05-03': 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.',
};

Widget _fixture(String text, TextStyle style) {
  return MaterialApp(
    theme: ThemeData(fontFamily: 'Arial'),
    home: Scaffold(
      body: Center(
        child: SizedBox(
          width: 475,
          child: Padding(
            padding: const EdgeInsets.all(19),
            child: Text(
              text,
              key: const Key('probe'),
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.right,
              style: style,
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets(
    'confirmatory style isolation: letterSpacing and vertical height',
    (tester) async {
      const baseline = TextStyle(
        fontFamily: 'Arial',
        fontSize: 15,
        height: 1.45,
      );
      const letter = TextStyle(
        fontFamily: 'Arial',
        fontSize: 15,
        height: 1.45,
        letterSpacing: 0.3,
      );
      const letterHeight14 = TextStyle(
        fontFamily: 'Arial',
        fontSize: 15,
        height: 1.4,
        letterSpacing: 0.3,
      );
      for (final fixture in fixtures.entries) {
        final variants = <String, TextStyle>{
          'baseline-no-spacing': baseline,
          'letterSpacing-only-0.3': letter,
          'letterSpacing-0.3-height-1.4': letterHeight14,
        };
        for (final variant in variants.entries) {
          await tester.pumpWidget(_fixture(fixture.value, variant.value));
          final p = tester.renderObject<RenderParagraph>(
            find.byKey(const Key('probe')),
          );
          final boxes = p.getBoxesForSelection(
            TextSelection(baseOffset: 0, extentOffset: fixture.value.length),
          );
          final lineRects = <Rect>[];
          for (final box in boxes) {
            final rect = Rect.fromLTRB(box.left, box.top, box.right, box.bottom);
            final idx = lineRects.indexWhere(
              (r) => (r.top - rect.top).abs() < 0.5 &&
                  (r.bottom - rect.bottom).abs() < 0.5,
            );
            if (idx < 0) {
              lineRects.add(rect);
            } else {
              lineRects[idx] = lineRects[idx].expandToInclude(rect);
            }
          }
          lineRects.sort((a, b) => a.top.compareTo(b.top));
          debugPrint(
            '[${fixture.key}-${variant.key}] lineCount=${lineRects.length}',
          );
          for (var i = 0; i < lineRects.length; i++) {
            final r = lineRects[i];
            debugPrint(
              '[${fixture.key}-${variant.key}] line ${i + 1}: '
              'left=${r.left.toStringAsFixed(2)} '
              'width=${r.width.toStringAsFixed(2)} '
              'top=${r.top.toStringAsFixed(2)} '
              'height=${r.height.toStringAsFixed(2)}',
            );
          }
          for (final mark in ['.', ',', ':', ';', '(', ')', '[', ']', '"', '%']) {
            var offset = 0;
            while (true) {
              final pos = fixture.value.indexOf(mark, offset);
              if (pos < 0) {
                break;
              }
              final selected = p.getBoxesForSelection(
                TextSelection(baseOffset: pos, extentOffset: pos + mark.length),
              );
              debugPrint(
                '[${fixture.key}-${variant.key}] punctuation=$mark '
                'index=$pos boxes=${selected.map((b) => '
                '"(${b.left.toStringAsFixed(2)},${b.top.toStringAsFixed(2)}-'
                '${b.right.toStringAsFixed(2)},${b.bottom.toStringAsFixed(2)})").join(";")}',
              );
              offset = pos + mark.length;
            }
          }
        }
      }
    },
  );
}
