// ignore_for_file: deprecated_member_use
import 'package:material_ui/material_ui.dart';

import '../../../models/matching_question_data.dart';

Future<MatchingQuestionData?> showMatchingEditorDialog(
  BuildContext context, {
  MatchingQuestionData? initial,
  bool isEnglish = false,
}) {
  return showDialog<MatchingQuestionData>(
    context: context,
    builder: (_) => _MatchingEditorDialog(
      initial: initial,
      isEnglish: isEnglish,
    ),
  );
}

class _MatchingEditorDialog extends StatefulWidget {
  const _MatchingEditorDialog({this.initial, required this.isEnglish});

  final MatchingQuestionData? initial;
  final bool isEnglish;

  @override
  State<_MatchingEditorDialog> createState() => _MatchingEditorDialogState();
}

class _MatchingEditorDialogState extends State<_MatchingEditorDialog> {
  late final TextEditingController _headerA;
  late final TextEditingController _headerB;
  late final List<TextEditingController> _itemsA;
  late final List<TextEditingController> _itemsB;
  late MatchingNumbering _numberingA;
  late MatchingNumbering _numberingB;
  String? _error;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _headerA = TextEditingController(
      text: initial?.headerA ?? (widget.isEnglish ? 'Column A' : 'العمود أ'),
    );
    _headerB = TextEditingController(
      text: initial?.headerB ?? (widget.isEnglish ? 'Column B' : 'العمود ب'),
    );
    _itemsA = (initial?.itemsA ?? const ['']).map((value) => TextEditingController(text: value)).toList();
    _itemsB = (initial?.itemsB ?? const ['']).map((value) => TextEditingController(text: value)).toList();
    _numberingA = initial?.numberingA ?? MatchingNumbering.digit;
    _numberingB = initial?.numberingB ?? MatchingNumbering.arabicLetter;
  }

  @override
  void dispose() {
    _headerA.dispose();
    _headerB.dispose();
    for (final controller in [..._itemsA, ..._itemsB]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _add(List<TextEditingController> items) {
    setState(() {
      items.add(TextEditingController());
      _error = null;
    });
  }

  void _remove(List<TextEditingController> items, int index) {
    setState(() {
      items.removeAt(index).dispose();
      _error = null;
    });
  }

  void _save() {
    final a = _itemsA.map((c) => c.text.trim()).toList(growable: false);
    final b = _itemsB.map((c) => c.text.trim()).toList(growable: false);
    if (_headerA.text.trim().isEmpty || _headerB.text.trim().isEmpty ||
        a.isEmpty || b.isEmpty || a.any((x) => x.isEmpty) || b.any((x) => x.isEmpty)) {
      setState(() => _error = 'أكمل عناوين العمودين وجميع العناصر قبل الحفظ. لا يُسمح بترك عنصر فارغ.');
      return;
    }
    Navigator.of(context).pop(MatchingQuestionData(
      headerA: _headerA.text.trim(),
      headerB: _headerB.text.trim(),
      itemsA: a,
      itemsB: b,
      numberingA: _numberingA,
      numberingB: _numberingB,
    ));
  }

  String _numberingLabel(MatchingNumbering value) => switch (value) {
    MatchingNumbering.digit => '1، 2، 3',
    MatchingNumbering.arabicLetter => 'أ، ب، ج',
    MatchingNumbering.latinLetter => 'a، b، c',
  };

  Widget _columnEditor({
    required String title,
    required TextEditingController header,
    required List<TextEditingController> items,
    required bool columnA,
    required MatchingNumbering numbering,
    required ValueChanged<MatchingNumbering> onNumberingChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFCBD5E1)),
        borderRadius: BorderRadius.circular(10),
        color: const Color(0xFFF8FAFC),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          TextField(
            key: ValueKey('matching-header-${columnA ? 'a' : 'b'}'),
            controller: header,
            decoration: const InputDecoration(labelText: 'عنوان العمود', border: OutlineInputBorder(), isDense: true),
          ),
          const SizedBox(height: 6),
          DropdownButtonFormField<MatchingNumbering>(
            key: ValueKey('matching-numbering-${columnA ? 'a' : 'b'}'),
            value: numbering,
            decoration: const InputDecoration(labelText: 'نمط الترقيم', border: OutlineInputBorder(), isDense: true),
            items: MatchingNumbering.values.map((v) => DropdownMenuItem(value: v, child: Text(_numberingLabel(v)))).toList(),
            onChanged: (value) { if (value != null) onNumberingChanged(value); },
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < items.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  SizedBox(
                    width: 34,
                    child: Text(
                      _liveLabel(i, columnA, numbering),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      key: ValueKey('matching-item-${columnA ? 'a' : 'b'}-$i'),
                      controller: items[i],
                      textDirection: widget.isEnglish ? TextDirection.ltr : TextDirection.rtl,
                      decoration: InputDecoration(
                        labelText: 'العنصر ${i + 1}',
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                  IconButton(
                    key: ValueKey('matching-remove-${columnA ? 'a' : 'b'}-$i'),
                    tooltip: 'حذف العنصر',
                    onPressed: () => _remove(items, i),
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                ],
              ),
            ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              key: ValueKey('matching-add-${columnA ? 'a' : 'b'}'),
              onPressed: () => _add(items),
              icon: const Icon(Icons.add),
              label: const Text('إضافة عنصر'),
            ),
          ),
        ],
      ),
    );
  }

  String _liveLabel(int index, bool columnA, MatchingNumbering numbering) {
    final data = MatchingQuestionData(
      headerA: 'A',
      headerB: 'B',
      itemsA: List.filled(index + 1, 'x'),
      itemsB: List.filled(index + 1, 'x'),
      numberingA: columnA ? numbering : MatchingNumbering.digit,
      numberingB: columnA ? MatchingNumbering.digit : numbering,
    );
    return data.labelForIndex(index, columnA: columnA);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        title: Text(widget.isEnglish ? 'Matching question' : 'تحرير سؤال صل'),
        content: SizedBox(
          width: 520,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _columnEditor(
                  title: widget.isEnglish ? 'Column A' : 'العمود الأول (أ)',
                  header: _headerA,
                  items: _itemsA,
                  columnA: true,
                  numbering: _numberingA,
                  onNumberingChanged: (v) => setState(() => _numberingA = v),
                ),
                const SizedBox(height: 10),
                _columnEditor(
                  title: widget.isEnglish ? 'Column B' : 'العمود الثاني (ب)',
                  header: _headerB,
                  items: _itemsB,
                  columnA: false,
                  numbering: _numberingB,
                  onNumberingChanged: (v) => setState(() => _numberingB = v),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 8),
                  Text(_error!, key: const ValueKey('matching-validation-error'), style: const TextStyle(color: Color(0xFFB91C1C))),
                ],
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            key: const ValueKey('matching-cancel-button'),
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            key: const ValueKey('matching-save-button'),
            onPressed: _save,
            child: const Text('حفظ سؤال صل'),
          ),
        ],
      ),
    );
  }
}
