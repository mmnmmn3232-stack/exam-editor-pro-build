// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';

import '../../../models/matching_question_data.dart';
import '../../../models/question_layout_plan.dart';
import 'question_content_view.dart';
import 'noon_content_editor_shell.dart';
import 'matching_table_surface.dart';
import 'matching_table_cell.dart';

/// Opens the dedicated full-screen matching question editor backed by
/// [NoonContentEditorShell].
Future<MatchingQuestionData?> openMatchingEditorPage(
  BuildContext context, {
  MatchingQuestionData? initial,
  bool isEnglish = false,
  String? title,
}) {
  return Navigator.of(context).push<MatchingQuestionData>(
    MaterialPageRoute(
      builder: (_) => MatchingEditorPage(
        initial: initial,
        isEnglish: isEnglish,
        title: title,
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
  });

  final MatchingQuestionData? initial;
  final bool isEnglish;
  final String? title;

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
    final nextDirty = _hasUnsavedChanges;
    final nextValid = _isValid;
    final shouldClearError = _error != null && nextValid;
    final dirtyChanged = nextDirty != _isDirty;
    if (!dirtyChanged && !shouldClearError && nextValid == _lastValid) {
      return;
    }
    _lastValid = nextValid;
    setState(() {
      _isDirty = nextDirty;
      if (shouldClearError) _error = null;
    });
  }

  late bool _lastValid;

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
    _lastValid = _isValid;
  }

  @override
  void dispose() {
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
      _lastValid = _isValid;
    });
  }

  void _removeItem(List<TextEditingController> items, int index) {
    setState(() {
      _disposeController(items.removeAt(index));
      if (identical(items, _itemsA)) {
        _cellSpacingA.removeAt(index);
      } else {
        _cellSpacingB.removeAt(index);
      }
      _error = null;
      _isDirty = _hasUnsavedChanges;
      _lastValid = _isValid;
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

  Widget _matchingHeaderCell({
    required TextEditingController header,
    required bool columnA,
    required MatchingNumbering numbering,
    required ValueChanged<MatchingNumbering> onNumberingChanged,
    required MatchingCellSpacing headerSpacing,
    required ValueChanged<MatchingCellSpacing> onHeaderSpacingChanged,
    required int? headerColor,
    required ValueChanged<int?> onHeaderColorChanged,
    required double plannedHeight,
  }) {
    final suffix = columnA ? 'a' : 'b';
    return MatchingTableCell(
      spacing: headerSpacing,
      minHeight: (plannedHeight - headerSpacing.top - headerSpacing.bottom - 0.9)
          .clamp(0.0, double.infinity).toDouble(),
      contentPadding: const EdgeInsets.all(4),
      backgroundColor: headerColor == null
          ? const Color(0xFFE2E8F0)
          : Color(headerColor),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              key: ValueKey('matching-page-header-$suffix'),
              controller: header,
              textDirection: _contentDirection,
              textAlign: TextAlign.center,
              minLines: 1,
              maxLines: null,
              decoration: const InputDecoration(
                labelText: 'عنوان العمود',
                border: InputBorder.none,
                isDense: true,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: DropdownButtonFormField<MatchingNumbering>(
                    key: ValueKey('matching-page-numbering-$suffix'),
                    initialValue: numbering,
                    isDense: true,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'الترقيم',
                      border: OutlineInputBorder(),
                      isDense: true,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                    ),
                    items: MatchingNumbering.values
                        .map((v) => DropdownMenuItem(
                              value: v,
                              child: Text(
                                _numberingLabel(v),
                                style: const TextStyle(fontSize: 11),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) onNumberingChanged(value);
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      key: ValueKey('matching-page-header-color-$suffix'),
                      tooltip: 'خلفية العنوان',
                      visualDensity: VisualDensity.compact,
                      constraints:
                          const BoxConstraints.tightFor(width: 32, height: 32),
                      padding: EdgeInsets.zero,
                      onPressed: () async {
                        final value = await _showHeaderColorDialog(headerColor);
                        if (value.$1) onHeaderColorChanged(value.$2);
                      },
                      icon: Icon(
                        Icons.format_color_fill,
                        size: 18,
                        color: headerColor == null ? null : Color(headerColor),
                      ),
                    ),
                    IconButton(
                      key: ValueKey('matching-page-header-spacing-$suffix'),
                      tooltip: 'تباعد العنوان',
                      visualDensity: VisualDensity.compact,
                      constraints:
                          const BoxConstraints.tightFor(width: 32, height: 32),
                      padding: EdgeInsets.zero,
                      onPressed: () async {
                        final value = await _showSpacingDialog(headerSpacing);
                        if (value != null) onHeaderSpacingChanged(value);
                      },
                      icon: const Icon(Icons.space_bar, size: 18),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
    );
  }

  Widget _matchingItemCell({
    required List<TextEditingController> items,
    required List<MatchingCellSpacing> cellSpacing,
    required bool columnA,
    required int index,
    required MatchingNumbering numbering,
    required double plannedHeight,
  }) {
    final suffix = columnA ? 'a' : 'b';
    if (index >= items.length) {
      return MatchingTableCell(
        minHeight: plannedHeight,
        contentPadding: const EdgeInsets.all(4),
        backgroundColor: const Color(0xFFF8FAFC),
        alignment: Alignment.center,
        child: TextButton.icon(
            key: ValueKey('matching-page-add-missing-$suffix'),
            onPressed: () => _addItem(items),
            icon: const Icon(Icons.add, size: 17),
            label: const Text('إضافة عنصر', textAlign: TextAlign.center),
          ),
      );
    }
    return MatchingTableCell(
      spacing: cellSpacing[index],
      minHeight: (plannedHeight - cellSpacing[index].top - cellSpacing[index].bottom - 0.9)
          .clamp(0.0, double.infinity).toDouble(),
      contentPadding: const EdgeInsets.all(4),
      child: Row(
          children: [
            SizedBox(
              width: 22,
              child: Text(
                _liveLabel(index, columnA, numbering),
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),
            ),
            Expanded(
              child: TextField(
                key: ValueKey('matching-page-item-$suffix-$index'),
                controller: items[index],
                textDirection: _contentDirection,
                minLines: 1,
                maxLines: null,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                ),
              ),
            ),
            IconButton(
              key: ValueKey('matching-page-cell-spacing-$suffix-$index'),
              tooltip: 'تباعد الخلية',
              visualDensity: VisualDensity.compact,
              constraints:
                  const BoxConstraints.tightFor(width: 28, height: 30),
              padding: EdgeInsets.zero,
              onPressed: () async {
                final value = await _showSpacingDialog(cellSpacing[index]);
                if (value != null) {
                  setState(() {
                    cellSpacing[index] = value;
                    _isDirty = _hasUnsavedChanges;
                  });
                }
              },
              icon: const Icon(Icons.space_bar, size: 16),
            ),
            IconButton(
              key: ValueKey('matching-page-remove-$suffix-$index'),
              tooltip: 'حذف العنصر',
              visualDensity: VisualDensity.compact,
              constraints:
                  const BoxConstraints.tightFor(width: 28, height: 30),
              padding: EdgeInsets.zero,
              onPressed: () => _removeItem(items, index),
              icon: const Icon(Icons.remove_circle_outline, size: 16),
            ),
          ],
        ),
    );
  }

  Widget _buildMatchingTable() {
    final rowCount = _itemsA.length > _itemsB.length
        ? _itemsA.length
        : _itemsB.length;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final layoutConstraints = questionContentConstraintsForWidth(
          contentWidth: width,
          fullPageUsableHeight: 10000,
        );
        final layoutData = MatchingQuestionData(
          headerA: _headerA.text.isEmpty ? '\u200B' : _headerA.text,
          headerB: _headerB.text.isEmpty ? '\u200B' : _headerB.text,
          itemsA: _itemsA.map((x) => x.text.isEmpty ? '\u200B' : x.text).toList(),
          itemsB: _itemsB.map((x) => x.text.isEmpty ? '\u200B' : x.text).toList(),
          numberingA: _numberingA,
          numberingB: _numberingB,
          headerColorA: _headerColorA,
          headerColorB: _headerColorB,
          headerSpacingA: _headerSpacingA,
          headerSpacingB: _headerSpacingB,
          cellSpacingA: _cellSpacingA,
          cellSpacingB: _cellSpacingB,
          paragraphsBelow: _paragraphsBelow
              .map((x) => x.text.isEmpty ? '\u200B' : x.text)
              .toList(),
        );
        final matchingPlan = calculateMatchingLayoutPlan(
          data: layoutData,
          width: width,
          constraints: layoutConstraints,
          fontSize: 15,
          measureText: buildQuestionTextMeasureCallback(
            textDirection: _contentDirection,
            textAlign: TextAlign.start,
          ),
        );
        final cellPadding = layoutConstraints.cellPadding;
        return SizedBox(
          width: matchingPlan.totalWidth,
          child: MatchingTableSurface(
            textDirection: _contentDirection,
            columnWidths: {
              0: FixedColumnWidth(matchingPlan.colAWidth + cellPadding * 2),
              1: FixedColumnWidth(matchingPlan.colBWidth + cellPadding * 2),
            },
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            border: TableBorder.all(
              color: Color(0xFF475569),
              width: 0.9,
            ),
            children: [
            TableRow(
              decoration: const BoxDecoration(color: Color(0xFFE2E8F0)),
              children: [
                _matchingHeaderCell(
                  header: _headerA,
                  columnA: true,
                  numbering: _numberingA,
                  onNumberingChanged: (v) => setState(() {
                    _numberingA = v;
                    _isDirty = _hasUnsavedChanges;
                  }),
                  headerSpacing: _headerSpacingA,
                  onHeaderSpacingChanged: (v) => setState(() {
                    _headerSpacingA = v;
                    _isDirty = _hasUnsavedChanges;
                  }),
                  headerColor: _headerColorA,
                  plannedHeight: matchingPlan.headerHeight,
                  onHeaderColorChanged: (v) => setState(() {
                    _headerColorA = v;
                    _isDirty = _hasUnsavedChanges;
                  }),
                ),
                _matchingHeaderCell(
                  header: _headerB,
                  columnA: false,
                  numbering: _numberingB,
                  onNumberingChanged: (v) => setState(() {
                    _numberingB = v;
                    _isDirty = _hasUnsavedChanges;
                  }),
                  headerSpacing: _headerSpacingB,
                  onHeaderSpacingChanged: (v) => setState(() {
                    _headerSpacingB = v;
                    _isDirty = _hasUnsavedChanges;
                  }),
                  headerColor: _headerColorB,
                  plannedHeight: matchingPlan.headerHeight,
                  onHeaderColorChanged: (v) => setState(() {
                    _headerColorB = v;
                    _isDirty = _hasUnsavedChanges;
                  }),
                ),
              ],
            ),
            for (var i = 0; i < rowCount; i++)
              TableRow(
                children: [
                  _matchingItemCell(
                    items: _itemsA,
                    cellSpacing: _cellSpacingA,
                    columnA: true,
                    index: i,
                    numbering: _numberingA,
                    plannedHeight: matchingPlan.rowHeights[i],
                  ),
                  _matchingItemCell(
                    items: _itemsB,
                    cellSpacing: _cellSpacingB,
                    columnA: false,
                    index: i,
                    numbering: _numberingB,
                    plannedHeight: matchingPlan.rowHeights[i],
                  ),
                ],
              ),
            TableRow(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  alignment: Alignment.center,
                  child: TextButton.icon(
                    key: const ValueKey('matching-page-add-a'),
                    onPressed: () => _addItem(_itemsA),
                    icon: const Icon(Icons.add, size: 17),
                    label: const Text('إضافة عنصر'),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  alignment: Alignment.center,
                  child: TextButton.icon(
                    key: const ValueKey('matching-page-add-b'),
                    onPressed: () => _addItem(_itemsB),
                    icon: const Icon(Icons.add, size: 17),
                    label: const Text('إضافة عنصر'),
                  ),
                ),
              ],
            ),
            ],
          ),
        );
      },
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
      _lastValid = _isValid;
    });
  }

  void _removeParagraph(int index) {
    setState(() {
      _disposeController(_paragraphsBelow.removeAt(index));
      _isDirty = _hasUnsavedChanges;
      _lastValid = _isValid;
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
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFD9E1EC)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'فقرات أسفل جدول التوصيل',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  for (var i = 0; i < _paragraphsBelow.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              key: ValueKey('matching-page-paragraph-$i'),
                              controller: _paragraphsBelow[i],
                              textDirection: _contentDirection,
                              minLines: 1,
                              maxLines: 4,
                              decoration: InputDecoration(
                                labelText: 'الفقرة ${i + 1}',
                                border: const OutlineInputBorder(),
                              ),
                            ),
                          ),
                          IconButton(
                            key: ValueKey('matching-page-paragraph-remove-$i'),
                            tooltip: 'حذف الفقرة',
                            onPressed: () => _removeParagraph(i),
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                        ],
                      ),
                    ),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      key: const ValueKey('matching-page-paragraph-add'),
                      onPressed: _addParagraph,
                      icon: const Icon(Icons.add),
                      label: const Text('إضافة فقرة أسفل الجدول'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
