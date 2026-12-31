// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';

import '../../../models/matching_question_data.dart';
import '../../../models/question_layout_plan.dart';
import 'question_content_view.dart';
import 'noon_content_editor_shell.dart';
import 'matching_question_view.dart';

/// Opens the dedicated full-screen matching question editor backed by
/// [NoonContentEditorShell].
Future<MatchingQuestionData?> openMatchingEditorPage(
  BuildContext context, {
  MatchingQuestionData? initial,
  bool isEnglish = false,
  String? title,
  double fontSize = 15,
}) {
  return Navigator.of(context).push<MatchingQuestionData>(
    MaterialPageRoute(
      builder: (_) => MatchingEditorPage(
        initial: initial,
        isEnglish: isEnglish,
        title: title,
        fontSize: fontSize,
      ),
    ),
  );
}

/// Dedicated editor for [MatchingQuestionData] attachments.
///
/// Keeps shell chrome (app bar, error banner, summary toolbar, and confirmation
/// dialogs) in RTL while applying document language direction strictly to the
/// editable column content.
class MatchingEditorPage extends StatefulWidget {
  const MatchingEditorPage({
    super.key,
    this.initial,
    this.isEnglish = false,
    this.title,
    this.fontSize = 15,
  });

  final MatchingQuestionData? initial;
  final bool isEnglish;
  final String? title;
  final double fontSize;

  /// Width of a full-width attachment on the exam board (question 475 minus
  /// 14 padding per side). The editor lays out at this width, then scales.
  static const double boardTableWidth = 447;

  @override
  State<MatchingEditorPage> createState() => _MatchingEditorPageState();
}

class _MatchingEditorPageState extends State<MatchingEditorPage> {
  static const String _validationMessage =
      'أكمل عناوين العمودين وجميع العناصر قبل الحفظ. لا يُسمح بترك عنصر فارغ.';

  late final String _initialHeaderA;
  late final String _initialHeaderB;
  late final List<String> _initialItemsA;
  late final List<String> _initialItemsB;
  late final MatchingNumbering _initialNumberingA;
  late final MatchingNumbering _initialNumberingB;
  late final int? _initialHeaderColorA;
  late final int? _initialHeaderColorB;
  late final MatchingCellSpacing _initialHeaderSpacingA;
  late final MatchingCellSpacing _initialHeaderSpacingB;
  late final List<MatchingCellSpacing> _initialCellSpacingA;
  late final List<MatchingCellSpacing> _initialCellSpacingB;
  late final List<String> _initialParagraphsBelow;

  late final TextEditingController _headerA;
  late final TextEditingController _headerB;
  late final List<TextEditingController> _itemsA;
  late final List<TextEditingController> _itemsB;
  late final List<TextEditingController> _paragraphsBelow;
  late List<MatchingCellSpacing> _cellSpacingA;
  late List<MatchingCellSpacing> _cellSpacingB;
  late MatchingCellSpacing _headerSpacingA;
  late MatchingCellSpacing _headerSpacingB;
  int? _headerColorA;
  int? _headerColorB;
  late MatchingNumbering _numberingA;
  late MatchingNumbering _numberingB;
  String? _error;
  bool _isDirty = false;

  /// Id of the cell being typed in; every other cell is drawn as on the board.
  String? _active;
  FocusNode _cellFocus = FocusNode();

  TextDirection get _contentDirection =>
      widget.isEnglish ? TextDirection.ltr : TextDirection.rtl;

  bool get _isValid {
    if (_headerA.text.trim().isEmpty || _headerB.text.trim().isEmpty) {
      return false;
    }
    if (_itemsA.isEmpty || _itemsB.isEmpty) {
      return false;
    }
    return !_itemsA.any((c) => c.text.trim().isEmpty) &&
        !_itemsB.any((c) => c.text.trim().isEmpty) &&
        !_paragraphsBelow.any((c) => c.text.trim().isEmpty);
  }

  // Matching data is normalized with trim() when saved. Compare against the
  // same normalized representation so whitespace-only edits do not mark the
  // editor dirty when they cannot change the persisted result.
  bool get _hasUnsavedChanges {
    if (_headerA.text.trim() != _initialHeaderA.trim() ||
        _headerB.text.trim() != _initialHeaderB.trim() ||
        _numberingA != _initialNumberingA ||
        _numberingB != _initialNumberingB ||
        _headerColorA != _initialHeaderColorA ||
        _headerColorB != _initialHeaderColorB ||
        !_sameSpacing(_headerSpacingA, _initialHeaderSpacingA) ||
        !_sameSpacing(_headerSpacingB, _initialHeaderSpacingB) ||
        !_sameSpacingList(_cellSpacingA, _initialCellSpacingA) ||
        !_sameSpacingList(_cellSpacingB, _initialCellSpacingB) ||
        _paragraphsBelow.length != _initialParagraphsBelow.length ||
        _paragraphsBelow.asMap().entries.any((entry) =>
            entry.value.text.trim() != _initialParagraphsBelow[entry.key].trim()) ||
        _itemsA.length != _initialItemsA.length ||
        _itemsB.length != _initialItemsB.length) {
      return true;
    }
    for (var i = 0; i < _itemsA.length; i++) {
      if (_itemsA[i].text.trim() != _initialItemsA[i].trim()) return true;
    }
    for (var i = 0; i < _itemsB.length; i++) {
      if (_itemsB[i].text.trim() != _initialItemsB[i].trim()) return true;
    }
    return false;
  }

  bool _sameSpacing(MatchingCellSpacing a, MatchingCellSpacing b) =>
      a.top == b.top && a.right == b.right &&
      a.bottom == b.bottom && a.left == b.left;

  bool _sameSpacingList(List<MatchingCellSpacing> a, List<MatchingCellSpacing> b) =>
      a.length == b.length &&
      List.generate(a.length, (i) => _sameSpacing(a[i], b[i])).every((x) => x);

  TextEditingController _createController(String text) {
    final controller = TextEditingController(text: text);
    controller.addListener(_onFieldChanged);
    return controller;
  }

  void _disposeController(TextEditingController controller) {
    controller.removeListener(_onFieldChanged);
    controller.dispose();
  }

  void _onFieldChanged() {
    if (!mounted) return;
    // The table is measured from the text, so every change needs a rebuild.
    setState(() {
      _isDirty = _hasUnsavedChanges;
      if (_error != null && _isValid) _error = null;
    });
  }

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _initialHeaderA =
        initial?.headerA ?? (widget.isEnglish ? 'Column A' : 'العمود أ');
    _initialHeaderB =
        initial?.headerB ?? (widget.isEnglish ? 'Column B' : 'العمود ب');
    _initialItemsA = List<String>.from(initial?.itemsA ?? const ['']);
    _initialItemsB = List<String>.from(initial?.itemsB ?? const ['']);
    _initialNumberingA = initial?.numberingA ?? MatchingNumbering.digit;
    _initialNumberingB = initial?.numberingB ?? MatchingNumbering.arabicLetter;
    _initialHeaderColorA = initial?.headerColorA;
    _initialHeaderColorB = initial?.headerColorB;
    _initialHeaderSpacingA = initial?.headerSpacingA ?? const MatchingCellSpacing();
    _initialHeaderSpacingB = initial?.headerSpacingB ?? const MatchingCellSpacing();
    _initialCellSpacingA = List.of(initial?.cellSpacingA ?? List.filled(_initialItemsA.length, const MatchingCellSpacing()));
    _initialCellSpacingB = List.of(initial?.cellSpacingB ?? List.filled(_initialItemsB.length, const MatchingCellSpacing()));
    _initialParagraphsBelow = List.of(initial?.paragraphsBelow ?? const <String>[]);

    _headerColorA = _initialHeaderColorA;
    _headerColorB = _initialHeaderColorB;
    _headerSpacingA = _initialHeaderSpacingA;
    _headerSpacingB = _initialHeaderSpacingB;
    _cellSpacingA = List.of(_initialCellSpacingA);
    _cellSpacingB = List.of(_initialCellSpacingB);

    _headerA = _createController(_initialHeaderA);
    _headerB = _createController(_initialHeaderB);
    _itemsA = _initialItemsA.map(_createController).toList();
    _itemsB = _initialItemsB.map(_createController).toList();
    _paragraphsBelow = _initialParagraphsBelow.map(_createController).toList();
    _numberingA = _initialNumberingA;
    _numberingB = _initialNumberingB;
  }

  @override
  void dispose() {
    _cellFocus.dispose();
    _disposeController(_headerA);
    _disposeController(_headerB);
    for (final controller in [..._itemsA, ..._itemsB, ..._paragraphsBelow]) {
      _disposeController(controller);
    }
    super.dispose();
  }

  void _addItem(List<TextEditingController> items) {
    setState(() {
      items.add(_createController(''));
      if (identical(items, _itemsA)) {
        _cellSpacingA.add(const MatchingCellSpacing());
      } else {
        _cellSpacingB.add(const MatchingCellSpacing());
      }
      _error = null;
      _isDirty = _hasUnsavedChanges;
    });
    final column = identical(items, _itemsA) ? 'a' : 'b';
    _edit('item-$column-${items.length - 1}');
  }

  void _edit(String id) {
    if (_active != id) {
      // A fresh node per cell: a node that already has focus would not notify
      // the new field, and the keyboard would not reopen.
      final previous = _cellFocus;
      _cellFocus = FocusNode();
      WidgetsBinding.instance.addPostFrameCallback((_) => previous.dispose());
    }
    setState(() => _active = id);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _cellFocus.requestFocus();
    });
  }

  void _removeItem(List<TextEditingController> items, int index) {
    setState(() {
      _active = null;
      _disposeController(items.removeAt(index));
      if (identical(items, _itemsA)) {
        _cellSpacingA.removeAt(index);
      } else {
        _cellSpacingB.removeAt(index);
      }
      _error = null;
      _isDirty = _hasUnsavedChanges;
    });
  }

  void _saveMatching() {
    final a = _itemsA.map((c) => c.text.trim()).toList(growable: false);
    final b = _itemsB.map((c) => c.text.trim()).toList(growable: false);
    if (_headerA.text.trim().isEmpty ||
        _headerB.text.trim().isEmpty ||
        a.isEmpty ||
        b.isEmpty ||
        a.any((x) => x.isEmpty) ||
        b.any((x) => x.isEmpty)) {
      setState(() => _error = _validationMessage);
      return;
    }
    Navigator.of(context).pop(
      MatchingQuestionData(
        headerA: _headerA.text.trim(),
        headerB: _headerB.text.trim(),
        itemsA: a,
        itemsB: b,
        numberingA: _numberingA,
        numberingB: _numberingB,
        headerColorA: _headerColorA,
        headerColorB: _headerColorB,
        headerSpacingA: _headerSpacingA,
        headerSpacingB: _headerSpacingB,
        cellSpacingA: _cellSpacingA,
        cellSpacingB: _cellSpacingB,
        paragraphsBelow: _paragraphsBelow.map((c) => c.text.trim()).toList(),
      ),
    );
  }

  String _numberingLabel(MatchingNumbering value) => switch (value) {
    MatchingNumbering.digit => '1، 2، 3',
    MatchingNumbering.arabicLetter => 'أ، ب، ج',
    MatchingNumbering.latinLetter => 'a، b، c',
  };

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

  Widget _buildMatchingToolbar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 8, 14, 4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE1E6EF)),
      ),
      child: Wrap(
        spacing: 10,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          _summaryActionChip(
            label: 'العمود أ: ${_itemsA.length}',
            tooltip: 'إضافة عنصر إلى العمود أ',
            buttonKey: const ValueKey('matching-page-quick-add-a'),
            onAdd: () => _addItem(_itemsA),
          ),
          _summaryActionChip(
            label: 'العمود ب: ${_itemsB.length}',
            tooltip: 'إضافة عنصر إلى العمود ب',
            buttonKey: const ValueKey('matching-page-quick-add-b'),
            onAdd: () => _addItem(_itemsB),
          ),
        ],
      ),
    );
  }

  Widget _summaryActionChip({
    required String label,
    required String tooltip,
    required Key buttonKey,
    required VoidCallback onAdd,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
          const SizedBox(width: 4),
          IconButton(
            key: buttonKey,
            tooltip: tooltip,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 30, height: 30),
            onPressed: onAdd,
            icon: const Icon(Icons.add, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _field(String key, TextEditingController controller, TextStyle style) {
    return TextField(
      key: ValueKey(key),
      controller: controller,
      focusNode: _cellFocus,
      textDirection: _contentDirection,
      textAlign: TextAlign.start,
      style: style,
      minLines: 1,
      maxLines: null,
      decoration: const InputDecoration(
        isCollapsed: true,
        filled: false,
        contentPadding: EdgeInsets.zero,
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
      ),
    );
  }

  Widget _cellContent(String id, Widget child, TextStyle style) {
    final parts = id.split('-');
    final columnA = parts[1] == 'a';
    final items = columnA ? _itemsA : _itemsB;
    final index = parts[0] == 'item' ? int.parse(parts[2]) : null;
    final missing = index != null && index >= items.length;

    if (_active == id && !missing) {
      if (parts[0] == 'header') {
        return _field(
          'matching-page-$id',
          columnA ? _headerA : _headerB,
          style,
        );
      }
      if (parts[0] == 'paragraph') {
        return _field(
          'matching-page-$id',
          _paragraphsBelow[int.parse(parts[1])],
          style,
        );
      }
      final label =
          _liveLabel(index!, columnA, columnA ? _numberingA : _numberingB);
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label. ', style: style),
          Expanded(
            child: _field('matching-page-$id', items[index], style),
          ),
        ],
      );
    }

    return GestureDetector(
      key: ValueKey(
        missing
            ? 'matching-page-add-missing-${parts[1]}'
            : 'matching-page-cell-$id',
      ),
      behavior: HitTestBehavior.opaque,
      onTap: () => missing ? _addItem(items) : _edit(id),
      child: SizedBox(width: double.infinity, child: child),
    );
  }

  Widget _buildMatchingTable() {
    String visible(TextEditingController c) =>
        c.text.isEmpty ? '\u200B' : c.text;
    final data = MatchingQuestionData(
      headerA: visible(_headerA),
      headerB: visible(_headerB),
      itemsA: _itemsA.map(visible).toList(),
      itemsB: _itemsB.map(visible).toList(),
      numberingA: _numberingA,
      numberingB: _numberingB,
      headerColorA: _headerColorA,
      headerColorB: _headerColorB,
      headerSpacingA: _headerSpacingA,
      headerSpacingB: _headerSpacingB,
      cellSpacingA: _cellSpacingA,
      cellSpacingB: _cellSpacingB,
      paragraphsBelow: _paragraphsBelow.map(visible).toList(),
    );
    const width = MatchingEditorPage.boardTableWidth;
    final constraints = questionContentConstraintsForWidth(
      contentWidth: width,
      fullPageUsableHeight: 10000,
    );
    final style = TextStyle(
      color: Colors.black,
      fontSize: widget.fontSize,
      height: 1.45,
      fontWeight: FontWeight.normal,
    );
    final plan = calculateMatchingLayoutPlan(
      data: data,
      width: width,
      constraints: constraints,
      fontSize: widget.fontSize,
      measureText: buildQuestionTextMeasureCallback(
        textDirection: _contentDirection,
        textAlign: TextAlign.start,
      ),
    );
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(4),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.topCenter,
        child: MatchingQuestionView(
          matching: data,
          matchingPlan: plan,
          constraints: constraints,
          textStyle: style,
          borderColor: const Color(0xFF475569),
          headerColor: const Color(0xFFE2E8F0),
          textDirection: _contentDirection,
          cellBuilder: _cellContent,
        ),
      ),
    );
  }

  Widget _columnControls(bool columnA) {
    final suffix = columnA ? 'a' : 'b';
    final items = columnA ? _itemsA : _itemsB;
    final numbering = columnA ? _numberingA : _numberingB;
    final spacing = columnA ? _headerSpacingA : _headerSpacingB;
    final color = columnA ? _headerColorA : _headerColorB;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<MatchingNumbering>(
          key: ValueKey('matching-page-numbering-$suffix'),
          initialValue: numbering,
          isDense: true,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: columnA ? 'ترقيم العمود أ' : 'ترقيم العمود ب',
            border: const OutlineInputBorder(),
            isDense: true,
          ),
          items: MatchingNumbering.values
              .map((v) => DropdownMenuItem(
                    value: v,
                    child: Text(_numberingLabel(v)),
                  ))
              .toList(),
          onChanged: (value) {
            if (value == null) return;
            setState(() {
              if (columnA) {
                _numberingA = value;
              } else {
                _numberingB = value;
              }
              _isDirty = _hasUnsavedChanges;
            });
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              key: ValueKey('matching-page-header-color-$suffix'),
              tooltip: 'خلفية العنوان',
              onPressed: () async {
                final value = await _showHeaderColorDialog(color);
                if (!value.$1 || !mounted) return;
                setState(() {
                  if (columnA) {
                    _headerColorA = value.$2;
                  } else {
                    _headerColorB = value.$2;
                  }
                  _isDirty = _hasUnsavedChanges;
                });
              },
              icon: Icon(
                Icons.format_color_fill,
                color: color == null ? null : Color(color),
              ),
            ),
            IconButton(
              key: ValueKey('matching-page-header-spacing-$suffix'),
              tooltip: 'تباعد العنوان',
              onPressed: () async {
                final value = await _showSpacingDialog(spacing);
                if (value == null || !mounted) return;
                setState(() {
                  if (columnA) {
                    _headerSpacingA = value;
                  } else {
                    _headerSpacingB = value;
                  }
                  _isDirty = _hasUnsavedChanges;
                });
              },
              icon: const Icon(Icons.space_bar),
            ),
          ],
        ),
        TextButton.icon(
          key: ValueKey('matching-page-add-$suffix'),
          onPressed: () => _addItem(items),
          icon: const Icon(Icons.add, size: 17),
          label: const Text('إضافة عنصر'),
        ),
      ],
    );
  }

  /// Actions for the cell being edited. Kept outside the table so that they
  /// never change its layout.
  Widget _activeControls() {
    final parts = _active?.split('-');
    if (parts == null || parts[0] == 'header') return const SizedBox.shrink();
    if (parts[0] == 'paragraph') {
      final index = int.parse(parts[1]);
      return TextButton.icon(
        key: ValueKey('matching-page-paragraph-remove-$index'),
        onPressed: () => _removeParagraph(index),
        icon: const Icon(Icons.remove_circle_outline),
        label: Text('حذف الفقرة ${index + 1}'),
      );
    }
    final suffix = parts[1];
    final index = int.parse(parts[2]);
    final items = suffix == 'a' ? _itemsA : _itemsB;
    final spacing = suffix == 'a' ? _cellSpacingA : _cellSpacingB;
    if (index >= items.length) return const SizedBox.shrink();
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      children: [
        TextButton.icon(
          key: ValueKey('matching-page-cell-spacing-$suffix-$index'),
          onPressed: () async {
            final value = await _showSpacingDialog(spacing[index]);
            if (value == null || !mounted) return;
            setState(() {
              spacing[index] = value;
              _isDirty = _hasUnsavedChanges;
            });
          },
          icon: const Icon(Icons.space_bar, size: 16),
          label: const Text('تباعد الخلية'),
        ),
        TextButton.icon(
          key: ValueKey('matching-page-remove-$suffix-$index'),
          onPressed: () => _removeItem(items, index),
          icon: const Icon(Icons.remove_circle_outline, size: 16),
          label: const Text('حذف العنصر'),
        ),
      ],
    );
  }

  Future<MatchingCellSpacing?> _showSpacingDialog(
    MatchingCellSpacing initial,
  ) async {
    final fields = <String, TextEditingController>{
      'top': TextEditingController(text: initial.top.toString()),
      'right': TextEditingController(text: initial.right.toString()),
      'bottom': TextEditingController(text: initial.bottom.toString()),
      'left': TextEditingController(text: initial.left.toString()),
    };
    try {
      return await showDialog<MatchingCellSpacing>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('التباعد الخارجي للخلية (بكسل منطقي)'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final side in ['top', 'right', 'bottom', 'left'])
                  TextField(
                    controller: fields[side],
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: switch (side) {
                        'top' => 'أعلى',
                        'right' => 'يمين',
                        'bottom' => 'أسفل',
                        _ => 'يسار',
                      },
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('إلغاء'),
            ),
            TextButton(
              key: const ValueKey('matching-spacing-apply'),
              onPressed: () {
                final parsed = fields.map((key, controller) =>
                    MapEntry(key, double.tryParse(controller.text.trim())));
                if (parsed.values.any((v) => v == null || !v.isFinite || v < 0)) return;
                Navigator.pop(
                  dialogContext,
                  MatchingCellSpacing(
                    top: parsed['top']!,
                    right: parsed['right']!,
                    bottom: parsed['bottom']!,
                    left: parsed['left']!,
                  ),
                );
              },
              child: const Text('تطبيق'),
            ),
          ],
        ),
      );
    } finally {
      for (final controller in fields.values) {
        controller.dispose();
      }
    }
  }

  Future<(bool, int?)> _showHeaderColorDialog(int? current) async {
    const colors = <int>[
      0xFFFFF3C4, 0xFFDCEBFA, 0xFFDDF3E4, 0xFFFCE0E8,
      0xFFE9DDF8, 0xFFE5E7EB, 0xFFFFFFFF,
    ];
    final result = await showDialog<(bool, int?)>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('خلفية خلية العنوان'),
        content: Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final color in colors)
              InkWell(
                onTap: () => Navigator.pop(dialogContext, (true, color)),
                child: Container(
                  key: ValueKey('matching-header-color-$color'),
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Color(color),
                    border: Border.all(
                      color: current == color ? Colors.black : const Color(0xFF9CA3AF),
                      width: current == color ? 3 : 1,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, (true, null)),
            child: const Text('إزالة اللون'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, (false, current)),
            child: const Text('إلغاء'),
          ),
        ],
      ),
    );
    return result ?? (false, current);
  }

  void _addParagraph() {
    setState(() {
      _paragraphsBelow.add(_createController(''));
      _isDirty = _hasUnsavedChanges;
    });
    _edit('paragraph-${_paragraphsBelow.length - 1}');
  }

  void _removeParagraph(int index) {
    setState(() {
      _active = null;
      _disposeController(_paragraphsBelow.removeAt(index));
      _isDirty = _hasUnsavedChanges;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pageTitle =
        widget.title ??
        (widget.initial == null ? 'إضافة سؤال صل' : 'تحرير سؤال صل');
    return NoonContentEditorShell(
      title: pageTitle,
      contentDirection: _contentDirection,
      isDirty: _isDirty,
      errorText: _error,
      confirmSave: _isValid,
      saveConfirmMessage: 'هل تريد حفظ التعديلات على سؤال صل؟',
      onSave: _saveMatching,
      toolbar: _buildMatchingToolbar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildMatchingTable(),
            const SizedBox(height: 4),
            const Text(
              'اضغط أي خلية للكتابة فيها',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
            ),
            _activeControls(),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _columnControls(true)),
                const SizedBox(width: 10),
                Expanded(child: _columnControls(false)),
              ],
            ),
            TextButton.icon(
              key: const ValueKey('matching-page-paragraph-add'),
              onPressed: _addParagraph,
              icon: const Icon(Icons.add),
              label: const Text('إضافة فقرة أسفل الجدول'),
            ),
          ],
        ),
      ),
    );
  }
}
