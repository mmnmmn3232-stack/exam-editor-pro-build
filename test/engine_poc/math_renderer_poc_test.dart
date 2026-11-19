import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_math_fork/flutter_math.dart';

/// Research-only widget smoke tests. These establish whether the existing renderer
/// can mount representative formulas; they do not prove visual/PDF fidelity.
const mathCorpus = <String>[
  r'x + 5 = 12',
  r'\frac{a+b}{c}',
  r'\frac{1}{1+\frac{1}{x}}',
  r'\sqrt{x}',
  r'\sqrt[3]{x^2+1}',
  r'x_1^2',
  r'\lim_{x\to0}',
  r'\begin{pmatrix}1&2\\3&4\end{pmatrix}',
  r'\begin{cases}x^2 & x>0\\-x & x\le0\end{cases}',
  r'\ce{H2SO4 + 2 NaOH -> Na2SO4 + 2 H2O}',
  r'\ce{Ca(OH)2}',
  r'\ce{NH4+ + OH- -> NH3 + H2O}',
  r'\ce{2 H2 + O2 -> 2 H2O (g)}',
  r'\ce{Fe^3+ + e- -> Fe^2+}',
];

void main() {
  for (final formula in mathCorpus) {
    testWidgets('PoC-02: mounts formula $formula', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Directionality(
              textDirection: TextDirection.rtl,
              child: Center(
                child: SingleChildScrollView(
                  child: Math.tex(
                    formula,
                    textStyle: const TextStyle(fontSize: 22),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(Math), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('PoC-02: malformed formula mounts without taking down editor',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(child: Math.tex(r'\frac{a}{')),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(Math), findsOneWidget);
    // Parser errors may be rendered by the package; the important gate is that
    // the containing widget tree remains mounted.
    expect(tester.takeException(), isNull);
  });
}
