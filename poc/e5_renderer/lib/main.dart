import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart' as baseline;
import 'package:val_latex_flutter/val_latex_flutter.dart' as val;

const corpus = <String>[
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

void main() => runApp(const RendererPocApp());

class RendererPocApp extends StatelessWidget {
  const RendererPocApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E5 Chemistry Renderer PoC',
      home: Scaffold(
        appBar: AppBar(title: const Text('E5 Renderer PoC')),
        body: Directionality(
          textDirection: TextDirection.rtl,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text('Incumbent: flutter_math_fork (direct mhchem input)'),
              for (final source in corpus)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: baseline.Math.tex(
                    source,
                    textStyle: const TextStyle(fontSize: 20),
                    onErrorFallback: (_) => const Text('Baseline: mhchem unsupported'),
                  ),
                ),
              const Divider(),
              const Text('Candidate: val_latex_flutter (native mhchem)'),
              for (final source in corpus)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: val.Math.tex(
                    source,
                    displayMode: true,
                    textStyle: const TextStyle(fontSize: 20),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
