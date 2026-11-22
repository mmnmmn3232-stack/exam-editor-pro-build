// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

const _fixtures = <String, String>{
  'T05-02': 'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.',
  'T05-03': 'راجع العبارة (Version 1.0) ثم اكتب "Français: très bien." وبعدها تابع بالعربية مع الأقواس [A/B] وعلامة النسبة 25%.',
};

Widget _buildFixture(String text, TextStyle style) {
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
              key: const Key('confirmatory-text'),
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
  testWidgets('letterSpacing and line-height isolated on T05 fixtures',
      (tester) async {
    const baseline = TextStyle(
      fontFamily: 'Arial',
      fontSize: 15,
      height: 1.45,
      letterSpacing: 0.0,
    );
    const letterSpacingOnly = TextStyle(
      fontFamily: 'Arial',
      fontSize: 15,
      height: 1.45,
      letterSpacing: 0.3,
    );
    const heightOnly = TextStyle(
      fontFamily: 'Arial',
      fontSize: 15,
      height: 1.4,
      letterSpacing: 0.0,
    );
    const letterSpacingAndHeight = TextStyle(
      fontFamily: 'Arial',
      fontSize: 15,
      height: 1.4,
      letterSpacing: 0.3,
    );

    for (final fixture in _fixtures.entries) {
      final punctuationTopByVariant = <String, double>{};
      final variants = <String, TextStyle>{
        'baseline': baseline,
        'letterSpacing-0.3-only': letterSpacingOnly,
        'height-1.4-only': heightOnly,
        'letterSpacing-0.3-height-1.4': letterSpacingAndHeight,
      };

      for (final variant in variants.entries) {
        await tester.pumpWidget(_buildFixture(fixture.value, variant.value));
        final paragraph = tester.renderObject<RenderParagraph>(
          find.byKey(const Key('confirmatory-text')),
        );
        expect(
          paragraph.text.style?.letterSpacing,
          variant.value.letterSpacing,
          reason: '${fixture.key}/${variant.key}: effective letterSpacing',
        );
        expect(
          paragraph.text.style?.height,
          variant.value.height,
          reason: '${fixture.key}/${variant.key}: effective line height',
        );
        final boxes = paragraph.getBoxesForSelection(
          TextSelection(baseOffset: 0, extentOffset: fixture.value.length),
        );
        final lines = <Rect>[];

        for (final box in boxes) {
          final rect = Rect.fromLTRB(box.left, box.top, box.right, box.bottom);
          final index = lines.indexWhere(
            (line) =>
                (line.top - rect.top).abs() < 0.5 &&
                (line.bottom - rect.bottom).abs() < 0.5,
          );
          if (index < 0) {
            lines.add(rect);
          } else {
            lines[index] = lines[index].expandToInclude(rect);
          }
        }
        lines.sort((a, b) => a.top.compareTo(b.top));
        expect(
          lines.length,
          fixture.key == 'T05-02' ? 6 : 5,
          reason: '${fixture.key}/${variant.key}: expected wrapped line count',
        );
        if (fixture.key == 'T05-03') {
          final periodBoxes = paragraph.getBoxesForSelection(
            const TextSelection(baseOffset: 55, extentOffset: 56),
          );
          expect(periodBoxes, isNotEmpty, reason: 'T05-03 period must be measurable');
          punctuationTopByVariant[variant.key] = periodBoxes.first.top;
        }

        debugPrint('[${fixture.key}/${variant.key}] lineCount=${lines.length}');
        for (var i = 0; i < lines.length; i++) {
          final line = lines[i];
          debugPrint(
            '[${fixture.key}/${variant.key}] line ${i + 1}: '
            'left=${line.left.toStringAsFixed(2)} '
            'width=${line.width.toStringAsFixed(2)} '
            'top=${line.top.toStringAsFixed(2)} '
            'height=${line.height.toStringAsFixed(2)}',
          );
        }

        for (final punctuation in [
          '.',
          ',',
          ':',
          ';',
          '(',
          ')',
          '[',
          ']',
          '"',
          '%',
        ]) {
          var offset = 0;
          while (true) {
            final position = fixture.value.indexOf(punctuation, offset);
            if (position < 0) {
              break;
            }
            final selected = paragraph.getBoxesForSelection(
              TextSelection(
                baseOffset: position,
                extentOffset: position + punctuation.length,
              ),
            );
            debugPrint(
              '[${fixture.key}/${variant.key}] punctuation=$punctuation '
              'index=$position boxes=${selected.map((box) => box.toString()).join(";")}',
            );
            offset = position + punctuation.length;
          }
        }
      }
      if (fixture.key == 'T05-03') {
        final baselineTop = punctuationTopByVariant['baseline']!;
        final letterSpacingTop = punctuationTopByVariant['letterSpacing-0.3-only']!;
        final heightOnlyTop = punctuationTopByVariant['height-1.4-only'];
        final combinedTop = punctuationTopByVariant['letterSpacing-0.3-height-1.4']!;
        expect(
          (baselineTop - letterSpacingTop).abs(),
          greaterThan(10.0),
          reason: 'letterSpacing alone should move the period to a different wrapped line',
        );
        expect(
          (baselineTop - heightOnlyTop!).abs(),
          lessThan(5.0),
          reason: 'height-only change should not move the period to another wrapped line',
        );
        expect(
          (letterSpacingTop - combinedTop).abs(),
          lessThan(5.0),
          reason: 'adding line height to letterSpacing should preserve the changed line assignment',
        );
      }
    }
  });
}
