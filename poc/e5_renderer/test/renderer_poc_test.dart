import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:val_latex_flutter/val_latex_flutter.dart' as val;

const mhchemCorpus = <String>[
  r'\ce{H2O}',
  r'\ce{CO2}',
  r'\ce{Fe^{2+}}',
  r'\ce{SO4^{2-}}',
  r'\ce{NH4+}',
  r'\ce{Ca(OH)2}',
  r'\ce{2 H2 + O2 -> 2 H2O}',
  r'\ce{Fe^{3+} + e- -> Fe^{2+}}',
  r'\ce{Ca(OH)2 + 2 HCl -> CaCl2 + 2 H2O}',
];

void main() {
  for (final source in mhchemCorpus) {
    test('val_latex parses and lays out $source', () {
      final parsed = val.parseLatex(source);
      expect(
        parsed.diagnostics,
        isEmpty,
        reason: parsed.diagnostics.map((item) => item.toString()).join('\n'),
      );
      final layout = val.layoutFormula(parsed);
      expect(layout.width, greaterThan(0));
      expect(layout.height, greaterThan(0));
    });

    testWidgets('val_latex_flutter renders $source', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Directionality(
              textDirection: TextDirection.rtl,
              child: Center(
                child: val.Math.tex(source, displayMode: true),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(val.Math), findsOneWidget);
      expect(tester.takeException(), isNull);
      final size = tester.getSize(find.byType(val.Math));
      expect(size.width, greaterThan(0));
      expect(size.height, greaterThan(0));
    });
  }

  testWidgets('Arabic text with inline chemistry remains mounted',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: val.MathText(r'يتفاعل $\ce{H2 + O2 -> H2O}$ في هذا المثال.'),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(val.MathText), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('malformed TeX is represented by diagnostics, not an uncaught throw',
      () {
    expect(
      () => val.parseLatex(r'\notARealCommand{x}'),
      returnsNormally,
    );
    final parsed = val.parseLatex(r'\notARealCommand{x}');
    expect(parsed.diagnostics, isNotEmpty);
  });
}
