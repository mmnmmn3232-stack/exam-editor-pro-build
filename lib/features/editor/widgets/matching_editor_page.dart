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
      'أكمل عناوين العمودين وأدخل عنصراً واحداً على الأقل، دون فقرات فارغة.';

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
  late final double? _initialGapMm;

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

  /// Null only in a new question whose slider was not touched: the gap then
  /// stays in the middle of its range.
  double? _gapMm;
  bool _draggingGap = false;
  String? _error;
  bool _isDirty = false;

  /// Id of the cell being typed in; every other cell is drawn as on the board.
  String? _active;
  FocusNode _cellFocus = FocusNode();

  TextDirection get _contentDirection =>
      widget.isEnglish ? TextDirection.ltr : TextDirection.rtl;

  bool get _hasItems => [..._itemsA, ..._itemsB]
      .any((c) => c.text.trim().isNotEmpty);

  bool get _isValid =>
      _headerA.text.trim().isNotEmpty &&
      _headerB.text.trim().isNotEmpty &&
      _hasItems &&
      !_paragraphsBelow.any((c) => c.text.trim().isEmpty);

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
        _gapMm != _initialGapMm ||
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
    // The editor works on whole rows, so the shorter column is padded.
    final itemsA = initial?.itemsA ?? const [''];
    final itemsB = initial?.itemsB ?? const [''];
    var count = itemsA.length > itemsB.length ? itemsA.length : itemsB.length;
    if (count == 0) count = 1;
    List<String> padded(List<String> items) =>
        [...items, ...List.filled(count - items.length, '')];
    List<MatchingCellSpacing> paddedSpacing(List<MatchingCellSpacing>? list) => [
          ...?list,
          ...List.filled(
            count - (list?.length ?? 0),
            const MatchingCellSpacing(),
          ),
        ];
    _initialItemsA = padded(itemsA);
    _initialItemsB = padded(itemsB);
    // A saved question without the field has adjacent columns.
    _initialGapMm = initial == null ? null : initial.columnGapMm ?? 0;
    _gapMm = _initialGapMm;
    _initialNumberingA = initial?.numberingA ?? MatchingNumbering.digit;
    _initialNumberingB = initial?.numberingB ?? MatchingNumbering.arabicLetter;
    _initialHeaderColorA = initial?.headerColorA;
    _initialHeaderColorB = initial?.headerColorB;
    _initialHeaderSpacingA = initial?.headerSpacingA ?? const MatchingCellSpacing();
    _initialHeaderSpacingB = initial?.headerSpacingB ?? const MatchingCellSpacing();
    _initialCellSpacingA = paddedSpacing(initial?.cellSpacingA);
    _initialCellSpacingB = paddedSpacing(initial?.cellSpacingB);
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

  /// Inserts one empty row (an item in each column) at [index].
  void _insertRow(int index) {
    setState(() {
      _active = null;
      _itemsA.insert(index, _createController(''));
      _itemsB.insert(index, _createController(''));
      _cellSpacingA.insert(index, const MatchingCellSpacing());
      _cellSpacingB.insert(index, const MatchingCellSpacing());
      _error = null;
      _isDirty = _hasUnsavedChanges;
    });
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

  /// Removes an item with its counterpart. The last row is only cleared.
  void _removeRow(int index) {
    if (_itemsA.length == 1) {
      setState(() => _active = null);
      _itemsA.first.clear();
      _itemsB.first.clear();
      return;
    }
    setState(() {
      _active = null;
      final a = _itemsA.removeAt(index);
      final b = _itemsB.removeAt(index);
      _cellSpacingA.removeAt(index);
      _cellSpacingB.removeAt(index);
      _error = null;
      _isDirty = _hasUnsavedChanges;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _disposeController(a);
        _disposeController(b);
      });
    });
  }

  void _saveMatching() {
    if (!_isValid) {
      setState(() => _error = _validationMessage);
      return;
    }
    // Rows that are empty in both columns are dropped wherever they are.
    final kept = [
      for (var i = 0; i < _itemsA.length; i++)
        if (_itemsA[i].text.trim().isNotEmpty ||
            _itemsB[i].text.trim().isNotEmpty)
          i,
    ];
    final data = MatchingQuestionData(
      headerA: _headerA.text.trim(),
      headerB: _headerB.text.trim(),
      itemsA: [for (final i in kept) _itemsA[i].text.trim()],
      itemsB: [for (final i in kept) _itemsB[i].text.trim()],
      numberingA: _numberingA,
      numberingB: _numberingB,
      headerColorA: _headerColorA,
      headerColorB: _headerColorB,
      headerSpacingA: _headerSpacingA,
      headerSpacingB: _headerSpacingB,
      cellSpacingA: [for (final i in kept) _cellSpacingA[i]],
      cellSpacingB: [for (final i in kept) _cellSpacingB[i]],
      paragraphsBelow: _paragraphsBelow.map((c) => c.text.trim()).toList(),
    );
    // Measured on the saved text, so a new question lands mid-range.
    Navigator.of(context).pop(
      data.copyWith(columnGapMm: _gapMm ?? _maxGapMm(_plan(data)) / 2),
    );
  }

  String _numberingLabel(MatchingNumbering value) => switch (value) {
    MatchingNumbering.digit => '1، 2، 3',
    MatchingNumbering.arabicLetter => 'أ، ب، ج',
    MatchingNumbering.latinLetter => 'a، b، c',
  };

  /// Current content as the table draws it, including half-typed cells.
  MatchingQuestionData _previewData() {
    String item(TextEditingController c) =>
        c.text.trim().isEmpty ? '' : c.text;
    final data = MatchingQuestionData(
      headerA: _headerA.text,
      headerB: _headerB.text,
      itemsA: _itemsA.map(item).toList(),
      itemsB: _itemsB.map(item).toList(),
      numberingA: _numberingA,
      numberingB: _numberingB,
      headerColorA: _headerColorA,
      headerColorB: _headerColorB,
      headerSpacingA: _headerSpacingA,
      headerSpacingB: _headerSpacingB,
      cellSpacingA: _cellSpacingA,
      cellSpacingB: _cellSpacingB,
      paragraphsBelow: _paragraphsBelow
          .map((c) => c.text.trim().isEmpty ? '\u200B' : c.text)
          .toList(),
      columnGapMm: _gapMm,
    );
    if (_gapMm != null) return data;
    return data.copyWith(columnGapMm: _maxGapMm(_plan(data)) / 2);
  }

  PageContentConstraints get _boardConstraints =>
      questionContentConstraintsForWidth(
        contentWidth: MatchingEditorPage.boardTableWidth,
        fullPageUsableHeight: 10000,
      );

  MatchingLayoutPlan _plan(MatchingQuestionData data) =>
      calculateMatchingLayoutPlan(
        data: data,
        width: MatchingEditorPage.boardTableWidth,
        constraints: _boardConstraints,
        fontSize: widget.fontSize,
        measureText: buildQuestionTextMeasureCallback(
          textDirection: _contentDirection,
          textAlign: TextAlign.center,
        ),
      );

  double _maxGapMm(MatchingLayoutPlan plan) =>
      plan.maxColumnGap / layoutUnitsPerMm;

  Widget _buildGapBar() {
    final data = _previewData();
    final max = _maxGapMm(_plan(data));
    final requested = data.columnGapMm ?? 0;
    final value = requested > max ? max : requested;
    const color = Color(0xFF475569);
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 0),
      child: SizedBox(
        height: 40,
        child: Row(
          children: [
            const Icon(Icons.close_fullscreen, size: 18, color: color),
            Expanded(
              child: Slider(
                key: const ValueKey('matching-page-gap'),
                value: value,
                max: max,
                onChangeStart: (_) => setState(() => _draggingGap = true),
                onChangeEnd: (_) => setState(() => _draggingGap = false),
                onChanged: (next) => setState(() {
                  _gapMm = next;
                  _isDirty = _hasUnsavedChanges;
                }),
              ),
            ),
            const Icon(Icons.open_in_full, size: 18, color: color),
            if (_draggingGap)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 8),
                child: Text(
                  '${value.round()} مم',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _field(String key, TextEditingController controller, TextStyle style) {
    return TextField(
      key: ValueKey(key),
      controller: controller,
      focusNode: _cellFocus,
      textDirection: _contentDirection,
      textAlign: TextAlign.center,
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

    if (parts[0] == 'box') {
      return GestureDetector(
        key: ValueKey('matching-page-box-${parts[1]}'),
        behavior: HitTestBehavior.opaque,
        onTap: () => _chooseNumbering(columnA),
        onLongPress: () => _chooseHeaderColor(columnA),
        child: const SizedBox(
          width: double.infinity,
          child: Icon(
            Icons.arrow_drop_down,
            size: 16,
            color: Color(0xFF475569),
          ),
        ),
      );
    }
    if (parts[0] == 'num') {
      final index = int.parse(parts[2]);
      return GestureDetector(
        key: ValueKey('matching-page-number-${parts[1]}-$index'),
        behavior: HitTestBehavior.opaque,
        onTap: () => _showRowActions(index),
        child: SizedBox(width: double.infinity, child: child),
      );
    }

    if (_active == id) {
      final controller = switch (parts[0]) {
        'header' => columnA ? _headerA : _headerB,
        'paragraph' => _paragraphsBelow[int.parse(parts[1])],
        _ => (columnA ? _itemsA : _itemsB)[int.parse(parts[2])],
      };
      return _field('matching-page-$id', controller, style);
    }

    return GestureDetector(
      key: ValueKey('matching-page-cell-$id'),
      behavior: HitTestBehavior.opaque,
      onTap: () => _edit(id),
      child: SizedBox(width: double.infinity, child: child),
    );
  }

  Future<void> _chooseNumbering(bool columnA) async {
    final suffix = columnA ? 'a' : 'b';
    final current = columnA ? _numberingA : _numberingB;
    final value = await showDialog<MatchingNumbering>(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: SimpleDialog(
          title: Text(columnA ? 'ترقيم العمود أ' : 'ترقيم العمود ب'),
          children: [
            for (final option in MatchingNumbering.values)
              ListTile(
                key: ValueKey(
                  'matching-page-numbering-$suffix-${option.name}',
                ),
                title: Text(_numberingLabel(option)),
                trailing:
                    option == current ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(dialogContext, option),
              ),
          ],
        ),
      ),
    );
    if (value == null || !mounted) return;
    setState(() {
      if (columnA) {
        _numberingA = value;
      } else {
        _numberingB = value;
      }
      _isDirty = _hasUnsavedChanges;
    });
  }

  Future<void> _chooseHeaderColor(bool columnA) async {
    final result =
        await _showHeaderColorDialog(columnA ? _headerColorA : _headerColorB);
    if (!result.$1 || !mounted) return;
    setState(() {
      if (columnA) {
        _headerColorA = result.$2;
      } else {
        _headerColorB = result.$2;
      }
      _isDirty = _hasUnsavedChanges;
    });
  }

  Future<void> _showRowActions(int index) async {
    final action = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                key: const ValueKey('matching-page-row-insert'),
                leading: const Icon(Icons.add),
                title: const Text('إضافة صف بعده'),
                onTap: () => Navigator.pop(sheetContext, 'insert'),
              ),
              const Divider(height: 1),
              ListTile(
                key: const ValueKey('matching-page-row-delete'),
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: const Text(
                  'حذف الصف',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () => Navigator.pop(sheetContext, 'delete'),
              ),
            ],
          ),
        ),
      ),
    );
    if (!mounted) return;
    if (action == 'insert') _insertRow(index + 1);
    if (action == 'delete') _removeRow(index);
  }

  Widget _buildMatchingTable() {
    final data = _previewData();
    final style = TextStyle(
      color: Colors.black,
      fontSize: widget.fontSize,
      height: 1.45,
      fontWeight: FontWeight.normal,
    );
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(4),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.topCenter,
        child: MatchingQuestionView(
          matching: data,
          matchingPlan: _plan(data),
          constraints: _boardConstraints,
          textStyle: style,
          borderColor: const Color(0xFF475569),
          headerColor: const Color(0xFFE2E8F0),
          textDirection: _contentDirection,
          cellBuilder: _cellContent,
          numberBlankItems: true,
        ),
      ),
    );
  }

  /// Removal of the paragraph being edited, kept outside the table.
  Widget _activeControls() {
    final parts = _active?.split('-');
    if (parts == null || parts[0] != 'paragraph') {
      return const SizedBox.shrink();
    }
    final index = int.parse(parts[1]);
    return TextButton.icon(
      key: ValueKey('matching-page-paragraph-remove-$index'),
      onPressed: () => _removeParagraph(index),
      icon: const Icon(Icons.remove_circle_outline),
      label: Text('حذف الفقرة ${index + 1}'),
    );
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
    final pageTitle = widget.title ?? 'تحرير صل';
    return NoonContentEditorShell(
      title: pageTitle,
      centerTitle: true,
      contentDirection: _contentDirection,
      isDirty: _isDirty,
      errorText: _error,
      confirmSave: _isValid,
      saveConfirmMessage: 'هل تريد حفظ التعديلات على سؤال صل؟',
      onSave: _saveMatching,
      toolbar: _buildGapBar(),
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
            FilledButton.tonalIcon(
              key: const ValueKey('matching-page-row-add'),
              onPressed: () => _insertRow(_itemsA.length),
              icon: const Icon(Icons.add),
              label: const Text('إضافة صف'),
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
