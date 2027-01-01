import 'package:flutter/foundation.dart';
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

class _MatchingEditorPageState extends State<MatchingEditorPage>
    with WidgetsBindingObserver {
  static const double _binGutter = 40;

  static const String _validationMessage =
      'أكمل عناوين العمودين وأدخل عنصراً واحداً على الأقل.';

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

  final _messenger = GlobalKey<ScaffoldMessengerState>();

  /// One stable key per cell, used to scroll to a newly added one.
  final Map<String, GlobalKey> _cellKeys = {};

  /// Cell kept in view until the user scrolls; survives the keyboard opening.
  String? _scrollTarget;

  TextDirection get _contentDirection =>
      widget.isEnglish ? TextDirection.ltr : TextDirection.rtl;

  bool get _hasItems => [..._itemsA, ..._itemsB]
      .any((c) => c.text.trim().isNotEmpty);

  bool get _isValid =>
      _headerA.text.trim().isNotEmpty &&
      _headerB.text.trim().isNotEmpty &&
      _hasItems;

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
        !_sameSpacing(_headerSpacingB, _initialHeaderSpacingB)) {
      return true;
    }
    // Empty paragraphs and rows are not saved, so they are not changes.
    List<String> filled(Iterable<String> texts) =>
        [for (final t in texts) if (t.trim().isNotEmpty) t.trim()];
    if (!listEquals(
      filled(_paragraphsBelow.map((c) => c.text)),
      filled(_initialParagraphsBelow),
    )) {
      return true;
    }
    final now = _filledRows(
      _itemsA.map((c) => c.text).toList(),
      _itemsB.map((c) => c.text).toList(),
    );
    final before = _filledRows(_initialItemsA, _initialItemsB);
    if (now.length != before.length) return true;
    for (var k = 0; k < now.length; k++) {
      final i = now[k], j = before[k];
      if (_itemsA[i].text.trim() != _initialItemsA[j].trim() ||
          _itemsB[i].text.trim() != _initialItemsB[j].trim() ||
          !_sameSpacing(_cellSpacingA[i], _initialCellSpacingA[j]) ||
          !_sameSpacing(_cellSpacingB[i], _initialCellSpacingB[j])) {
        return true;
      }
    }
    return false;
  }

  /// Indices of the rows with text in at least one column.
  List<int> _filledRows(List<String> a, List<String> b) => [
        for (var i = 0; i < a.length; i++)
          if (a[i].trim().isNotEmpty || b[i].trim().isNotEmpty) i,
      ];

  bool _sameSpacing(MatchingCellSpacing a, MatchingCellSpacing b) =>
      a.top == b.top && a.right == b.right &&
      a.bottom == b.bottom && a.left == b.left;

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
    WidgetsBinding.instance.addObserver(this);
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
    WidgetsBinding.instance.removeObserver(this);
    _cellFocus.dispose();
    _disposeController(_headerA);
    _disposeController(_headerB);
    for (final controller in [..._itemsA, ..._itemsB, ..._paragraphsBelow]) {
      _disposeController(controller);
    }
    super.dispose();
  }

  @override
  void didChangeMetrics() => _scrollToTarget();

  void _scrollToTarget() {
    if (_scrollTarget == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final target = _cellKeys[_scrollTarget]?.currentContext;
      if (!mounted || target == null) return;
      Scrollable.ensureVisible(
        target,
        alignment: 0.5,
        duration: const Duration(milliseconds: 200),
      );
    });
  }

  void _showUndo(String message, VoidCallback undo) {
    _messenger.currentState
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            textDirection: TextDirection.rtl,
            style: const TextStyle(color: Colors.white),
          ),
          persist: false,
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF1F2937),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          action: SnackBarAction(
            label: 'تراجع',
            textColor: const Color(0xFF93C5FD),
            onPressed: () {
              if (mounted) undo();
            },
          ),
        ),
      );
  }

  /// Inserts one empty row (an item in each column) at [index].
  void _insertRow(int index) {
    setState(() {
      _active = null;
      _itemsA.insert(index, _createController(''));
      _itemsB.insert(index, _createController(''));
      _cellSpacingA.insert(index, const MatchingCellSpacing());
      _cellSpacingB.insert(index, const MatchingCellSpacing());
      _scrollTarget = 'item-a-$index';
      _error = null;
      _isDirty = _hasUnsavedChanges;
    });
    _scrollToTarget();
  }

  void _edit(String id) {
    if (_active != id) {
      // A fresh node per cell: a node that already has focus would not notify
      // the new field, and the keyboard would not reopen.
      final previous = _cellFocus;
      _cellFocus = FocusNode();
      WidgetsBinding.instance.addPostFrameCallback((_) => previous.dispose());
    }
    setState(() {
      _active = id;
      if (_scrollTarget != id) _scrollTarget = null;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _cellFocus.requestFocus();
    });
  }

  /// Removes an item with its counterpart. The last row is only cleared.
  void _removeRow(int index) {
    final textA = _itemsA[index].text;
    final textB = _itemsB[index].text;
    final spacingA = _cellSpacingA[index];
    final spacingB = _cellSpacingB[index];
    final only = _itemsA.length == 1;
    setState(() {
      _active = null;
      _scrollTarget = null;
      if (only) {
        _itemsA.first.clear();
        _itemsB.first.clear();
      } else {
        final a = _itemsA.removeAt(index);
        final b = _itemsB.removeAt(index);
        _cellSpacingA.removeAt(index);
        _cellSpacingB.removeAt(index);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _disposeController(a);
          _disposeController(b);
        });
      }
      _error = null;
      _isDirty = _hasUnsavedChanges;
    });
    _showUndo('تم حذف الصف', () {
      setState(() {
        _active = null;
        // A cleared last row is filled again, unless typed in since.
        if (only && _itemsA.first.text.isEmpty && _itemsB.first.text.isEmpty) {
          _itemsA.first.text = textA;
          _itemsB.first.text = textB;
          _cellSpacingA[0] = spacingA;
          _cellSpacingB[0] = spacingB;
        } else {
          final at = index.clamp(0, _itemsA.length).toInt();
          _itemsA.insert(at, _createController(textA));
          _itemsB.insert(at, _createController(textB));
          _cellSpacingA.insert(at, spacingA);
          _cellSpacingB.insert(at, spacingB);
        }
        _isDirty = _hasUnsavedChanges;
      });
    });
  }

  void _saveMatching() {
    if (!_isValid) {
      setState(() => _error = _validationMessage);
      return;
    }
    // Rows that are empty in both columns are dropped wherever they are.
    final kept = _filledRows(
      _itemsA.map((c) => c.text).toList(),
      _itemsB.map((c) => c.text).toList(),
    );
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
      paragraphsBelow: [
        for (final c in _paragraphsBelow)
          if (c.text.trim().isNotEmpty) c.text.trim(),
      ],
      columnGapMm: _gapMm,
    );
    // Measured on the saved text, so a new question lands mid-range.
    Navigator.of(context).pop(
      data.copyWith(
        columnGapMm: _gapMm ?? _plan(data).columnGap / layoutUnitsPerMm,
      ),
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
    return MatchingQuestionData(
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
        centerUnsetGap: true,
        measureText: buildQuestionTextMeasureCallback(
          textDirection: _contentDirection,
          textAlign: TextAlign.center,
        ),
      );

  static final ButtonStyle _toolStyle = IconButton.styleFrom(
    backgroundColor: const Color(0xFFD6E3FA),
    foregroundColor: const Color(0xFF1F2937),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  );

  /// Add row on the right, gap slider in the middle, add paragraph on the left.
  Widget _buildToolbar(MatchingLayoutPlan plan) {
    final min = plan.minColumnGap / layoutUnitsPerMm;
    final max = plan.maxColumnGap / layoutUnitsPerMm;
    final value = (plan.columnGap / layoutUnitsPerMm).clamp(min, max).toDouble();
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 4, 6, 0),
      child: Row(
        children: [
          IconButton.filledTonal(
            key: const ValueKey('matching-page-row-add'),
            tooltip: 'إضافة صف',
            style: _toolStyle,
            onPressed: () => _insertRow(_itemsA.length),
            icon: const Icon(Icons.add),
          ),
          Expanded(
            child: Slider(
              key: const ValueKey('matching-page-gap'),
              min: min,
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
          if (_draggingGap)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 8),
              child: Text(
                '${value.round()} مم',
                style: const TextStyle(fontSize: 12),
              ),
            ),
          IconButton.filledTonal(
            key: const ValueKey('matching-page-paragraph-add'),
            tooltip: 'إضافة فقرة',
            style: _toolStyle,
            onPressed: _addParagraph,
            icon: const Icon(Icons.playlist_add),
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
    var content = _cellBody(id, child, style);
    final parts = id.split('-');
    if (parts[0] == 'paragraph') {
      final index = int.parse(parts[1]);
      // The bin sits in a gutter outside the paragraph's own width, so that
      // the text wraps as it does on paper.
      content = Row(
        children: [
          Expanded(child: content),
          SizedBox(
            width: _binGutter,
            child: IconButton(
              key: ValueKey('matching-page-paragraph-remove-$index'),
              tooltip: 'حذف الفقرة',
              visualDensity: VisualDensity.compact,
              onPressed: () => _removeParagraph(index),
              icon: const Icon(Icons.delete_outline, color: Colors.red),
            ),
          ),
        ],
      );
    }
    return KeyedSubtree(
      key: _cellKeys.putIfAbsent(id, GlobalKey.new),
      child: content,
    );
  }

  Widget _cellBody(String id, Widget child, TextStyle style) {
    final parts = id.split('-');
    final columnA = parts[1] == 'a';

    if (parts[0] == 'box') {
      return GestureDetector(
        key: ValueKey('matching-page-box-${parts[1]}'),
        behavior: HitTestBehavior.opaque,
        onTap: () => _chooseNumbering(columnA),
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

  /// Small centred window: numbering of the column and its header colour.
  Future<void> _chooseNumbering(bool columnA) async {
    const colors = <int>[
      0xFFFFF3C4, 0xFFDCEBFA, 0xFFDDF3E4, 0xFFFCE0E8, 0xFFFFFFFF,
    ];
    final suffix = columnA ? 'a' : 'b';
    final current = columnA ? _numberingA : _numberingB;
    final currentColor = columnA ? _headerColorA : _headerColorB;
    final result = await showDialog<(MatchingNumbering, int?)>(
      context: context,
      builder: (dialogContext) => _smallDialog(
        columnA ? 'ترقيم العمود أ' : 'ترقيم العمود ب',
        [
          for (final option in MatchingNumbering.values)
            _dialogButton(
              key: 'matching-page-numbering-$suffix-${option.name}',
              label: _numberingLabel(option),
              selected: option == current,
              onPressed: () =>
                  Navigator.pop(dialogContext, (option, currentColor)),
            ),
          const SizedBox(height: 8),
          const Text('لون العنوان', textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final color in colors)
                InkWell(
                  // Tapping the chosen colour again removes it.
                  onTap: () => Navigator.pop(
                    dialogContext,
                    (current, currentColor == color ? null : color),
                  ),
                  child: Container(
                    key: ValueKey('matching-header-color-$color'),
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Color(color),
                      border: Border.all(
                        color: currentColor == color
                            ? Colors.black
                            : const Color(0xFF64748B),
                        width: currentColor == color ? 3 : 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
    if (result == null || !mounted) return;
    setState(() {
      if (columnA) {
        _numberingA = result.$1;
        _headerColorA = result.$2;
      } else {
        _numberingB = result.$1;
        _headerColorB = result.$2;
      }
      _isDirty = _hasUnsavedChanges;
    });
  }

  Widget _smallDialog(String title, List<Widget> children) => Directionality(
        textDirection: TextDirection.rtl,
        child: Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: SizedBox(
            width: 272,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...children,
                ],
              ),
            ),
          ),
        ),
      );

  Widget _dialogButton({
    required String key,
    required String label,
    required VoidCallback onPressed,
    bool selected = false,
    Color color = const Color(0xFF111827),
  }) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: TextButton(
          key: ValueKey(key),
          style: TextButton.styleFrom(
            backgroundColor:
                selected ? const Color(0xFFD6E3FA) : const Color(0xFFF1F4F9),
            foregroundColor: color,
            minimumSize: const Size.fromHeight(42),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: onPressed,
          child: selected
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check, size: 18, color: color),
                    const SizedBox(width: 6),
                    Text(label, textAlign: TextAlign.center),
                  ],
                )
              : Text(label, textAlign: TextAlign.center),
        ),
      );

  Future<void> _showRowActions(int index) async {
    final action = await showDialog<String>(
      context: context,
      builder: (dialogContext) => _smallDialog('الصف ${index + 1}', [
        _dialogButton(
          key: 'matching-page-row-insert',
          label: 'إضافة صف بعده',
          onPressed: () => Navigator.pop(dialogContext, 'insert'),
        ),
        _dialogButton(
          key: 'matching-page-row-delete',
          label: 'حذف الصف',
          color: const Color(0xFFB91C1C),
          onPressed: () => Navigator.pop(dialogContext, 'delete'),
        ),
      ]),
    );
    if (!mounted) return;
    if (action == 'insert') _insertRow(index + 1);
    if (action == 'delete') _removeRow(index);
  }

  Widget _buildMatchingTable(
    MatchingQuestionData data,
    MatchingLayoutPlan plan,
  ) {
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
          matchingPlan: plan,
          constraints: _boardConstraints,
          textStyle: style,
          borderColor: const Color(0xFF475569),
          headerColor: const Color(0xFFE2E8F0),
          textDirection: _contentDirection,
          cellBuilder: _cellContent,
          paragraphGutter: _binGutter,
          numberBlankItems: true,
        ),
      ),
    );
  }

  void _addParagraph() {
    final index = _paragraphsBelow.length;
    setState(() {
      _paragraphsBelow.add(_createController(''));
      _scrollTarget = 'paragraph-$index';
      _isDirty = _hasUnsavedChanges;
    });
    _edit('paragraph-$index');
    _scrollToTarget();
  }

  void _removeParagraph(int index) {
    final text = _paragraphsBelow[index].text;
    setState(() {
      _active = null;
      _scrollTarget = null;
      final removed = _paragraphsBelow.removeAt(index);
      WidgetsBinding.instance
          .addPostFrameCallback((_) => _disposeController(removed));
      _isDirty = _hasUnsavedChanges;
    });
    if (text.trim().isEmpty) return;
    _showUndo('تم حذف الفقرة', () {
      setState(() {
        _active = null;
        final at = index.clamp(0, _paragraphsBelow.length).toInt();
        _paragraphsBelow.insert(at, _createController(text));
        _isDirty = _hasUnsavedChanges;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final pageTitle = widget.title ?? 'تحرير صل';
    // Measured once and shared by the toolbar and the table.
    final data = _previewData();
    final plan = _plan(data);
    return ScaffoldMessenger(
      key: _messenger,
      child: NoonContentEditorShell(
        title: pageTitle,
        centerTitle: true,
        contentDirection: _contentDirection,
        isDirty: _isDirty,
        errorText: _error,
        confirmSave: _isValid,
        saveConfirmMessage: 'هل تريد حفظ التعديلات على سؤال صل؟',
        onSave: _saveMatching,
        toolbar: _buildToolbar(plan),
        body: NotificationListener<ScrollStartNotification>(
          onNotification: (notification) {
            if (notification.dragDetails != null) _scrollTarget = null;
            return false;
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
            child: _buildMatchingTable(data, plan),
          ),
        ),
      ),
    );
  }
}
