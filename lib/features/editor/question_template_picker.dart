// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

const legacyQuestionTemplates = <String>[
  'ثالثـــاً التجويد :-',
  'ثانيـــاً التفسير :-',
  'اولاً الحفظ :-',
  'إكتب من اول سورة (    )  الى قوله تعالى (     ).',
  'اكمل من قوله تعالى (    )  الى قوله تعالى (    ).',
  'إذكر معاني الكلمات الاتيه :-',
  'إذكر سبب نزول قوله تعالى (   )',
  'إشرح بإيجاز قوله تعالى (   ) .',
  'ضع علامة ( ✓ ) أمام العباره الصحيحه وعلامه ( X ) امام العباره الخطا في ما ياتي :-',
  'إختر الاجابه الصحيحه من بين الاقواس :-',
  'إكمل الفراغ بالكلمه المناسبه في كلاً مماياتي :-',
  'عرف كلاً مما يلي :-',
];

const legacyQuestionMarkers = <String>[
  'أ -', 'ب -', 'جـ -', 'د -', '١ -', '٢ -', '٣ -', '٤ -',
  'الفقره ( أ ) :-', 'الفقره ( ب ) :-', 'الفقره ( جـ ) :-', 'الفقره ( د ) :-',
  '؟', '(   )', '....................', 'ــــــــــــــ',
  'ـــــــــــــــ',
];

Future<String?> showQuestionTemplatePicker(
  BuildContext context, {
  bool isEnglish = false,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) => Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(sheetContext).height * .72,
          child: DefaultTabController(
            length: 3,
            child: Column(children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Align(alignment: Alignment.centerRight,
                  child: Text(isEnglish ? 'Question tools' : 'قوالب تحرير السؤال',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
              ),
              const TabBar(tabs: [
                Tab(text: isEnglish ? 'Question templates' : 'نماذج الأسئلة'),
                Tab(text: isEnglish ? 'Numbering & separators' : 'الترقيم والفواصل'),
                Tab(text: isEnglish ? 'Math symbols' : 'الرموز الرياضية'),
              ]),
              Expanded(child: TabBarView(children: [
                _TemplateList(items: legacyQuestionTemplates),
                _TemplateList(items: legacyQuestionMarkers),
                _MathSymbolGrid(),
              ])),
            ]),
          ),
        ),
      ),
    ),
  );
}

const _questionMathSymbols = <String>[
  '+', '−', '×', '÷', '=', '≠', '<', '>', '≤', '≥', '≈', '≡',
  '±', '∓', '%', '‰', '√', '∛', '∞', 'π', 'θ', 'α', 'β', 'γ',
  'Δ', 'Ω', '∑', '∏', '∫', '∬', '∂', '∇', '∈', '∉', '⊂', '⊃',
  '⊆', '⊇', '∪', '∩', '∅', 'ℕ', 'ℤ', 'ℚ', 'ℝ', 'ℂ', '→', '←',
  '↔', '⇒', '⇔', '↑', '↓', '∠', '⊥', '∥', '°', '′', '″', '¹',
  '²', '³', 'ⁿ', '₀', '₁', '₂', '₃', 'ₓ', '∴', '∵', '∝',
];

class _MathSymbolGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) => GridView.builder(
    padding: const EdgeInsets.all(12),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 7,
      mainAxisSpacing: 7,
      crossAxisSpacing: 7,
      childAspectRatio: 1.12,
    ),
    itemCount: _questionMathSymbols.length,
    itemBuilder: (context, index) {
      final symbol = _questionMathSymbols[index];
      return Material(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(9),
        child: InkWell(
          borderRadius: BorderRadius.circular(9),
          onTap: () => Navigator.of(context).pop(symbol),
          child: Center(child: Text(symbol,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w600))),
        ),
      );
    },
  );
}

class _TemplateList extends StatelessWidget {
  const _TemplateList({required this.items});
  final List<String> items;
  @override
  Widget build(BuildContext context) => ListView.separated(
    padding: const EdgeInsets.all(12),
    itemCount: items.length,
    separatorBuilder: (_, __) => const Divider(height: 1),
    itemBuilder: (context, index) => ListTile(
      title: Text(items[index], textAlign: TextAlign.right,
        style: const TextStyle(fontSize: 15)),
      trailing: const Icon(Icons.add_circle_outline),
      onTap: () => Navigator.of(context).pop(items[index]),
    ),
  );
}
