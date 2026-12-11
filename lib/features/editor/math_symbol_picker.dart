// ignore_for_file: deprecated_member_use
import 'package:material_ui/material_ui.dart';

/// A compact symbol palette inspired by the original Exam Editor 25 toolbar.
/// Returns the selected character so the caller can insert it at the caret.
Future<String?> showMathSymbolPicker(BuildContext context) {
  const symbols = <String>[
    '+', '−', '×', '÷', '=', '≠', '<', '>', '≤', '≥',
    '≈', '≡', '±', '∓', '%', '‰', '√', '∛', '∞', 'π',
    'θ', 'α', 'β', 'γ', 'Δ', 'Ω', '∑', '∏', '∫', '∬',
    '∂', '∇', '∈', '∉', '⊂', '⊃', '⊆', '⊇', '∪', '∩',
    '∅', 'ℕ', 'ℤ', 'ℚ', 'ℝ', 'ℂ', '→', '←', '↔', '⇒',
    '⇔', '↑', '↓', '∠', '⊥', '∥', '°', '′', '″', '¹',
    '²', '³', 'ⁿ', '₀', '₁', '₂', '₃', 'ₓ', '∞', '∴',
    '∵', '∝', '∅', '∧', '∨', '¬', '∅', '∩', '∪', '∅',
    '(', ')', '[', ']', '{', '}', '|', '±', '÷', '×',
  ];

  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    builder: (sheetContext) {
      final height = MediaQuery.sizeOf(sheetContext).height * 0.48;
      return SafeArea(
        child: SizedBox(
          height: height,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Row(
                  children: [
                    const Icon(Icons.functions),
                    const SizedBox(width: 10),
                    Text(
                      'الرموز الرياضية',
                      style: Theme.of(sheetContext).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    mainAxisSpacing: 7,
                    crossAxisSpacing: 7,
                    childAspectRatio: 1.12,
                  ),
                  itemCount: symbols.length,
                  itemBuilder: (context, index) {
                    final symbol = symbols[index];
                    return Material(
                      color: Theme.of(context).colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(9),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(9),
                        onTap: () => Navigator.of(sheetContext).pop(symbol),
                        child: Center(
                          child: Text(
                            symbol,
                            style: const TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
