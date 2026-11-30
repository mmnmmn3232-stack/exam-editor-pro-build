import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_math_fork/flutter_math.dart';

/// Phase 2 renderer PoC only. This suite distinguishes ordinary TeX rendering
/// from mhchem syntax support; mounting a Math widget alone is not proof that
/// a chemistry expression parsed or rendered successfully.

const renderableTexCorpus = <String>[
  r'\\mathrm{H}_2\\mathrm{O}',
  r'\\mathrm{CO}_2',
  r'\\mathrm{Fe}^{2+}',
  r'\\mathrm{SO}_4^{2-}',
  r'\\mathrm{NH}_4^+',
  r'\\mathrm{Ca(OH)}_2',
  r'2\\,\\mathrm{H}_2 + \\mathrm{O}_2 \\longrightarrow 2\\,\\mathrm{H}_2\\mathrm{O}',
  r'\\mathrm{Fe}^{3+} + e^- \\longrightarrow \\mathrm{Fe}^{2+}',
];

const mhchemCorpus = <String>[
  r'\\ce{H2O}',
  r'\\ce{Ca(OH)2}',
  r'\\ce{SO4^2- + Ba^2+ -> BaSO4}',
  r'\\ce{2 H2 + O2 -> 2 H2O (g)}',
  r'\\ce{Fe^3+ + e- -> Fe^2+}',
];

void main() {
  for (final formula in renderableTexCorpus) {
    testWidgets('baseline renders TeX chemical projection: $formula',
        (tester) async {
      var parseOrBuildError = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Directionality(
              textDirection: TextDirection.rtl,
              child: Center(
                child: Math.tex(
                  formula,
                  textStyle: const TextStyle(fontSize: 22),
                  onErrorFallback: (error) {
                    parseOrBuildError = true;
                    return Text('RENDER_ERROR: ${error.messageWithType}');
                  },
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(parseOrBuildError, isFalse,
          reason: 'The baseline must parse this ordinary TeX projection.');
      expect(tester.takeException(), isNull);
      final size = tester.getSize(find.byType(Math));
      expect(size.width, greaterThan(0));
      expect(size.height, greaterThan(0));
    });
  }

  for (final formula in mhchemCorpus) {
    testWidgets('baseline explicitly reports direct mhchem input: $formula',
        (tester) async {
      var mhchemReportedUnsupported = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Math.tex(
              formula,
              onErrorFallback: (error) {
                mhchemReportedUnsupported = true;
                return Text('UNSUPPORTED_MHCHEM');
              },
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(Math), findsOneWidget);
      expect(mhchemReportedUnsupported, isTrue,
          reason: 'flutter_math_fork is not treated as an mhchem parser.');
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('baseline keeps Arabic RTL text and formula widget mounted',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: Center(
              child: Text.rich(
                TextSpan(
                  text: 'صيغة الماء ',
                  children: [
                    WidgetSpan(
                      child: Math.tex(r'\\mathrm{H}_2\\mathrm{O}'),
                    ),
                  ],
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

  testWidgets('malformed TeX reports a recoverable renderer error',
      (tester) async {
    var errorReported = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Math.tex(
            r'\\frac{a}{',
            onErrorFallback: (error) {
              errorReported = true;
              return const Text('RECOVERABLE_RENDER_ERROR');
            },
          ),
        ),
      ),
    );
    await tester.pump();
    expect(errorReported, isTrue);
    expect(find.text('RECOVERABLE_RENDER_ERROR'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
