// ignore_for_file: deprecated_member_use

// Test-only comparison of legacy Flutter Material and standalone material_ui
// typography defaults. No production source changes.
import 'package:flutter/material.dart' as legacy;
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as standalone;

const _value =
    'هذا نص عربي للاختبار يتضمن English phrase that wraps across the line, then punctuation. ونكمل بالعربية بعد ذلك حتى تظهر علامات الترقيم عند حدود السطر.';
const _key = legacy.ValueKey<String>('material-typography-probe');

legacy.Widget _legacyTree() => legacy.MaterialApp(
  theme: legacy.ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: legacy.Scaffold(
    body: legacy.Center(
      child: legacy.SizedBox(
        width: 475,
        child: legacy.Container(
          padding: const legacy.EdgeInsets.all(5),
          child: legacy.Padding(
            padding: const legacy.EdgeInsets.symmetric(horizontal: 14),
            child: legacy.SizedBox(
              width: double.infinity,
              child: legacy.Text(
                _value,
                key: _key,
                textDirection: legacy.TextDirection.rtl,
                textAlign: legacy.TextAlign.right,
                style: const legacy.TextStyle(
                  color: legacy.Colors.black,
                  fontSize: 15,
                  fontWeight: legacy.FontWeight.normal,
                  fontStyle: legacy.FontStyle.normal,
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

standalone.Widget _standaloneTree() => standalone.MaterialApp(
  theme: standalone.ThemeData(useMaterial3: true, fontFamily: 'Arial'),
  home: standalone.Scaffold(
    body: standalone.Center(
      child: standalone.SizedBox(
        width: 475,
        child: standalone.Container(
          padding: const standalone.EdgeInsets.all(5),
          child: standalone.Padding(
            padding: const standalone.EdgeInsets.symmetric(horizontal: 14),
            child: standalone.SizedBox(
              width: double.infinity,
              child: standalone.Text(
                _value,
                key: _key,
                textDirection: standalone.TextDirection.rtl,
                textAlign: standalone.TextAlign.right,
                style: const standalone.TextStyle(
                  color: standalone.Colors.black,
                  fontSize: 15,
                  fontWeight: standalone.FontWeight.normal,
                  fontStyle: standalone.FontStyle.normal,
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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('legacy Flutter Material resolves its inherited letterSpacing',
      (tester) async {
    await tester.pumpWidget(_legacyTree());
    final context = tester.element(find.byKey(_key));
    final render = tester.renderObject<RenderParagraph>(find.byKey(_key));
    final inherited = legacy.DefaultTextStyle.of(context).style;
    final themeBody = legacy.Theme.of(context).textTheme.bodyMedium!;

    debugPrint('[material-typography legacy] '
        'bodyMedium=${themeBody.letterSpacing} '
        'DefaultTextStyle=${inherited.letterSpacing} '
        'RenderParagraph=${render.text.style?.letterSpacing} '
        'fontFamily=${render.text.style?.fontFamily} '
        'height=${render.text.style?.height}');

    expect(render.text.style?.letterSpacing, inherited.letterSpacing);
    // Flutter stable 3.50.1 currently resolves both Material 3 variants to 0.25.
    expect(render.text.style?.letterSpacing, 0.25);
  });

  testWidgets('standalone material_ui resolves its inherited letterSpacing',
      (tester) async {
    await tester.pumpWidget(_standaloneTree());
    final context = tester.element(find.byKey(_key));
    final render = tester.renderObject<RenderParagraph>(find.byKey(_key));
    final inherited = standalone.DefaultTextStyle.of(context).style;
    final themeBody = standalone.Theme.of(context).textTheme.bodyMedium!;

    debugPrint('[material-typography standalone] '
        'bodyMedium=${themeBody.letterSpacing} '
        'DefaultTextStyle=${inherited.letterSpacing} '
        'RenderParagraph=${render.text.style?.letterSpacing} '
        'fontFamily=${render.text.style?.fontFamily} '
        'height=${render.text.style?.height}');

    expect(render.text.style?.letterSpacing, inherited.letterSpacing);
    expect(render.text.style?.letterSpacing, 0.25);
  });
}
