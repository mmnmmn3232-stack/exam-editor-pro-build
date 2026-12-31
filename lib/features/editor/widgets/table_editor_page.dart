// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';

import '../../../models/exam_table_data.dart';
import '../../../models/question_layout_plan.dart';
import 'exam_table_surface.dart';
import 'noon_content_editor_shell.dart';
import 'question_content_view.dart';

/// Opens the dedicated full-screen table editor backed by [NoonContentEditorShell].
///
/// Columns are strictly bounded to 2..5 and rows to >= 1 to match [ExamTableData].
Future<ExamTableData?> openTableEditorPage(
  BuildContext context, {
  ExamTableData? initial,
  String defaultTextDirection = 'rtl',
  String? title,
  double fontSize = 15,
}) {
  return Navigator.of(context).push<ExamTableData>(
    MaterialPageRoute(
      builder: (_) => TableEditorPage(
        initial: initial,
        defaultTextDirection: defaultTextDirection,
        title: title,
        fontSize: fontSize,
      ),
    ),
  );
}

/// Dedicated editor for [ExamTableData] attachments.
///
/// Keeps all table chrome (dimension controls, header toggle, direction selector,
/// and shell dialogs) in RTL while applying the table's text direction strictly
/// to the grid body and cells.
class TableEditorPage extends StatefulWidget {
  const TableEditorPage({
    super.key,
    this.initial,
    this.defaultTextDirection = 'rtl',
    this.title,
    this.fontSize = 15,
  });

  final ExamTableData? initial;
  final String defaultTextDirection;
  final String? title;
  final double fontSize;

  @override
  State<TableEditorPage> createState() => _TableEditorPageState();
}

class _TableEditorPageState extends State<TableEditorPage> {
  static const int _minColumns = 2;
  static const int _maxColumns = 5;
  static const int _minRows = 1;
  static const double _minColumnWidth = 72;
  // TextField keeps this much of its width for the caret.
  static const double _caretReserve = 3;

  final Map<TextEditingController, FocusNode> _focusNodes = {};

  late final int _initialColumns;
  late final int _initialRows;
  late final bool _initialHasHeaderRow;
  late final String _initialTextDirection;
  late final List<List<String>> _initialCells;
  late final List<List<int?>> _initialBackgrounds;
  late final List<List<bool>> _initialBold;
  late final List<List<bool>> _initialItalic;

  late int _columns;
  late int _rows;
  late bool _hasHeaderRow;
  late String _textDirection;
  late List<List<TextEditingController>> _controllers;
  late List<List<int?>> _cellBackgrounds;
  late List<List<bool>> _cellBold;
  late List<List<bool>> _cellItalic;
  int _selectedRow = 0;
  int _selectedColumn = 0;
  String _selectionScope = 'cell';
  bool _isDirty = false;

  static const List<int> _backgroundPalette = [
    0xFFFFF3CD, 0xFFDCEBFA, 0xFFDDF3E4,
    0xFFFCE1E8, 0xFFE9E0F7, 0xFFE5E7EB,
  ];

  TextDirection get _contentDirection =>
      _textDirection == 'ltr' ? TextDirection.ltr : TextDirection.rtl;

  TextEditingController _createCellController([String text = '']) {
    final controller = TextEditingController(text: text);
    controller.addListener(_syncDirtyState);
    return controller;
  }

  void _disposeCellController(TextEditingController controller) {
    controller.removeListener(_syncDirtyState);
    controller.dispose();
    _focusNodes.remove(controller)?.dispose();
  }

  bool get _hasUnsavedChanges {
    if (_columns != _initialColumns ||
        _rows != _initialRows ||
        _hasHeaderRow != _initialHasHeaderRow ||
        _textDirection != _initialTextDirection) {
      return true;
    }
    for (var r = 0; r < _rows; r++) {
      for (var c = 0; c < _columns; c++) {
        if (_controllers[r][c].text != _initialCells[r][c] ||
            _cellBackgrounds[r][c] != _initialBackgrounds[r][c] ||
            _cellBold[r][c] != _initialBold[r][c] ||
            _cellItalic[r][c] != _initialItalic[r][c]) {
          return true;
        }
      }
    }
    return false;
  }

  void _syncDirtyState() {
    final nextDirty = _hasUnsavedChanges;
    if (nextDirty == _isDirty || !mounted) return;
    setState(() => _isDirty = nextDirty);
  }

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    if (initial != null) {
      _initialColumns = initial.columns;
      _initialRows = initial.rows;
      _initialHasHeaderRow = initial.hasHeaderRow;
      _initialTextDirection = initial.textDirection;
      _initialCells = [
        for (var r = 0; r < initial.rows; r++)
          List<String>.from(initial.cells[r]),
      ];
      _initialBackgrounds = [
        for (var r = 0; r < initial.rows; r++)
          List<int?>.from(initial.cellBackgrounds[r]),
      ];
      _initialBold = [
        for (var r = 0; r < initial.rows; r++)
          List<bool>.from(initial.cellBold[r]),
      ];
      _initialItalic = [
        for (var r = 0; r < initial.rows; r++)
          List<bool>.from(initial.cellItalic[r]),
      ];
    } else {
      _initialColumns = 2;
      _initialRows = 2;
      _initialHasHeaderRow = true;
      _initialTextDirection = widget.defaultTextDirection == 'ltr'
          ? 'ltr'
          : 'rtl';
      _initialCells = [
        for (var r = 0; r < _initialRows; r++)
          List<String>.filled(_initialColumns, ''),
      ];
      _initialBackgrounds = [
        for (var r = 0; r < _initialRows; r++)
          List<int?>.filled(_initialColumns, null),
      ];
      _initialBold = [
        for (var r = 0; r < _initialRows; r++)
          List<bool>.filled(_initialColumns, false),
      ];
      _initialItalic = [
        for (var r = 0; r < _initialRows; r++)
          List<bool>.filled(_initialColumns, false),
      ];
    }

    _columns = _initialColumns;
    _rows = _initialRows;
    _hasHeaderRow = _initialHasHeaderRow;
    _textDirection = _initialTextDirection;
    _controllers = [
      for (var r = 0; r < _rows; r++)
        [
          for (var c = 0; c < _columns; c++)
            _createCellController(_initialCells[r][c]),
        ],
    ];
    _cellBackgrounds = [
      for (final row in _initialBackgrounds) List<int?>.from(row),
    ];
    _cellBold = [for (final row in _initialBold) List<bool>.from(row)];
    _cellItalic = [for (final row in _initialItalic) List<bool>.from(row)];
  }

  @override
  void dispose() {
    for (final row in _controllers) {
      for (final controller in row) {
        _disposeCellController(controller);
      }
    }
    super.dispose();
  }

  void _addRow() {
    setState(() {
      _controllers.add(List.generate(_columns, (_) => _createCellController()));
      _cellBackgrounds.add(List<int?>.filled(_columns, null));
      _cellBold.add(List<bool>.filled(_columns, false));
      _cellItalic.add(List<bool>.filled(_columns, false));
      _rows++;
      _isDirty = _hasUnsavedChanges;
    });
  }

  void _removeRow() {
    if (_rows <= _minRows) return;
    setState(() {
      final removed = _controllers.removeLast();
      _cellBackgrounds.removeLast();
      _cellBold.removeLast();
      _cellItalic.removeLast();
      for (final controller in removed) {
        _disposeCellController(controller);
      }
      _rows--;
      _selectedRow = _selectedRow.clamp(0, _rows - 1).toInt();
      _isDirty = _hasUnsavedChanges;
    });
  }

  void _addColumn() {
    if (_columns >= _maxColumns) return;
    setState(() {
      for (var r = 0; r < _controllers.length; r++) {
        _controllers[r].add(_createCellController());
        _cellBackgrounds[r].add(null);
        _cellBold[r].add(false);
        _cellItalic[r].add(false);
      }
      _columns++;
      _isDirty = _hasUnsavedChanges;
    });
  }

  void _removeColumn() {
    if (_columns <= _minColumns) return;
    setState(() {
      for (var r = 0; r < _controllers.length; r++) {
        _disposeCellController(_controllers[r].removeLast());
        _cellBackgrounds[r].removeLast();
        _cellBold[r].removeLast();
        _cellItalic[r].removeLast();
      }
      _columns--;
      _selectedColumn = _selectedColumn.clamp(0, _columns - 1).toInt();
      _isDirty = _hasUnsavedChanges;
    });
  }

  void _insertColumnAfterSelection() {
    if (_columns >= _maxColumns) return;
    final index = _selectedColumn + 1;
    setState(() {
      for (var r = 0; r < _rows; r++) {
        _controllers[r].insert(index, _createCellController());
        _cellBackgrounds[r].insert(index, null);
        _cellBold[r].insert(index, false);
        _cellItalic[r].insert(index, false);
      }
      _columns++;
      _selectedColumn = index;
      _isDirty = _hasUnsavedChanges;
    });
  }

  void _removeSelectedColumn() {
    if (_columns <= _minColumns) return;
    final index = _selectedColumn.clamp(0, _columns - 1).toInt();
    setState(() {
      for (var r = 0; r < _rows; r++) {
        _disposeCellController(_controllers[r].removeAt(index));
        _cellBackgrounds[r].removeAt(index);
        _cellBold[r].removeAt(index);
        _cellItalic[r].removeAt(index);
      }
      _columns--;
      _selectedColumn = index.clamp(0, _columns - 1).toInt();
      _isDirty = _hasUnsavedChanges;
    });
  }

  void _applyToSelection(void Function(int row, int column) apply) {
    final rows = _selectionScope == 'column' || _selectionScope == 'table'
        ? Iterable<int>.generate(_rows)
        : [_selectedRow];
    final columns = _selectionScope == 'row' || _selectionScope == 'table'
        ? Iterable<int>.generate(_columns)
        : [_selectedColumn];
    setState(() {
      for (final row in rows) {
        for (final column in columns) {
          apply(row, column);
        }
      }
      _isDirty = _hasUnsavedChanges;
    });
  }

  void _applyBackground(int? color) {
    _applyToSelection((row, column) {
      _cellBackgrounds[row][column] = color;
    });
  }

  void _toggleTextStyle({required bool bold}) {
    var allEnabled = true;
    final rows = _selectionScope == 'row' || _selectionScope == 'table'
        ? Iterable<int>.generate(_rows)
        : [_selectedRow];
    final columns = _selectionScope == 'column' || _selectionScope == 'table'
        ? Iterable<int>.generate(_columns)
        : [_selectedColumn];
    for (final row in rows) {
      for (final column in columns) {
        final enabled = bold
            ? _cellBold[row][column]
            : _cellItalic[row][column];
        if (!enabled) allEnabled = false;
      }
    }
    _applyToSelection((row, column) {
      if (bold) {
        _cellBold[row][column] = !allEnabled;
      } else {
        _cellItalic[row][column] = !allEnabled;
      }
    });
  }

  void _saveTable() {
    Navigator.of(context).pop(_currentTable());
  }

  ExamTableData _currentTable() {
    final cells = <List<String>>[
      for (var r = 0; r < _rows; r++)
        [for (var c = 0; c < _columns; c++) _controllers[r][c].text],
    ];
    return ExamTableData(
      columns: _columns,
      rows: _rows,
      hasHeaderRow: _hasHeaderRow,
      cells: cells,
      textDirection: _textDirection,
      cellBackgrounds: _cellBackgrounds,
      cellBold: _cellBold,
      cellItalic: _cellItalic,
    );
  }

  Widget _buildCounterChip(
    BuildContext context, {
    required String label,
    required VoidCallback? onAdd,
    required VoidCallback? onRemove,
    required Key addKey,
    required Key removeKey,
  }) {
    final iconColor = Theme.of(context).colorScheme.onSurfaceVariant;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            key: removeKey,
            tooltip: 'حذف',
            color: iconColor,
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 32, height: 32),
            onPressed: onRemove,
            icon: const Icon(Icons.remove, size: 18),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              label,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
          IconButton(
            key: addKey,
            tooltip: 'إضافة',
            color: iconColor,
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 32, height: 32),
            onPressed: onAdd,
            icon: const Icon(Icons.add, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _buildTableToolbar(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin: const EdgeInsets.fromLTRB(14, 8, 14, 8),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE1E6EF)),
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.start,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _buildCounterChip(
                context,
                label: 'الأعمدة: $_columns',
                onAdd: _columns < _maxColumns ? _addColumn : null,
                onRemove: _columns > _minColumns ? _removeColumn : null,
                addKey: const ValueKey('table-page-add-column'),
                removeKey: const ValueKey('table-page-remove-column'),
              ),
              _buildCounterChip(
                context,
                label: 'الصفوف: $_rows',
                onAdd: _addRow,
                onRemove: _rows > _minRows ? _removeRow : null,
                addKey: const ValueKey('table-page-add-row'),
                removeKey: const ValueKey('table-page-remove-row'),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 14),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE1E6EF)),
          ),
          child: Wrap(
            spacing: 12,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'صف عنوان',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(width: 6),
                  Switch(
                    key: const ValueKey('table-page-header-row-switch'),
                    value: _hasHeaderRow,
                    onChanged: (value) => setState(() {
                      _hasHeaderRow = value;
                      _isDirty = _hasUnsavedChanges;
                    }),
                  ),
                ],
              ),
              SegmentedButton<String>(
                key: const ValueKey('table-page-direction-selector'),
                segments: const [
                  ButtonSegment(value: 'rtl', label: Text('يمين → يسار')),
                  ButtonSegment(value: 'ltr', label: Text('يسار → يمين')),
                ],
                selected: {_textDirection},
                onSelectionChanged: (selection) {
                  if (selection.isEmpty) return;
                  setState(() {
                    _textDirection = selection.first;
                    _isDirty = _hasUnsavedChanges;
                  });
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSelectionAndFormattingToolbar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 8, 14, 0),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE1E6EF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('نطاق التحديد', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final option in const [
                ('cell', 'خلية'), ('row', 'صف'),
                ('column', 'عمود'), ('table', 'الجدول'),
              ])
                ChoiceChip(
                  key: ValueKey('table-selection-${option.$1}'),
                  label: Text(option.$2),
                  selected: _selectionScope == option.$1,
                  onSelected: (_) => setState(() => _selectionScope = option.$1),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text('الخلفية:'),
              ChoiceChip(
                key: const ValueKey('table-background-none'),
                label: const Text('بلا'),
                selected: _selectedBackground == null,
                onSelected: (_) => _applyBackground(null),
              ),
              for (final color in _backgroundPalette)
                ChoiceChip(
                  key: ValueKey('table-background-$color'),
                  label: const Text(' '),
                  avatar: CircleAvatar(backgroundColor: Color(color), radius: 9),
                  selected: _selectedBackground == color,
                  onSelected: (_) => _applyBackground(color),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            children: [
              FilterChip(
                key: const ValueKey('table-format-bold'),
                label: const Text('عريض'),
                selected: _cellBold[_selectedRow][_selectedColumn],
                onSelected: (_) => _toggleTextStyle(bold: true),
              ),
              FilterChip(
                key: const ValueKey('table-format-italic'),
                label: const Text('مائل'),
                selected: _cellItalic[_selectedRow][_selectedColumn],
                onSelected: (_) => _toggleTextStyle(bold: false),
              ),
              OutlinedButton.icon(
                key: const ValueKey('table-insert-column-after'),
                onPressed: _columns < _maxColumns ? _insertColumnAfterSelection : null,
                icon: const Icon(Icons.add),
                label: const Text('إدراج عمود بعد المحدد'),
              ),
              OutlinedButton.icon(
                key: const ValueKey('table-delete-selected-column'),
                onPressed: _columns > _minColumns ? _removeSelectedColumn : null,
                icon: const Icon(Icons.delete_outline),
                label: const Text('حذف العمود المحدد'),
              ),
            ],
          ),
          Text(
            'التحديد الحالي: صف ${_selectedRow + 1}، عمود ${_selectedColumn + 1}',
            key: const ValueKey('table-selection-position'),
            style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }

  int? get _selectedBackground =>
      _cellBackgrounds[_selectedRow][_selectedColumn];

  Widget _buildTableBody() {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 8, 14, 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD9E1EC)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120D1B2A),
            blurRadius: 18,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildSelectionAndFormattingToolbar(),
            const SizedBox(height: 10),
            LayoutBuilder(builder: (context, box) => _buildTableSurface(box.maxWidth)),
          ],
        ),
      ),
    );
  }

  bool _isCellSelected(int r, int c) => switch (_selectionScope) {
        'table' => true,
        'row' => _selectedRow == r,
        'column' => _selectedColumn == c,
        _ => _selectedRow == r && _selectedColumn == c,
      };

  void _selectCell(int r, int c) => setState(() {
        _selectedRow = r;
        _selectedColumn = c;
      });

  Widget _buildTableSurface(double availableWidth) {
    final minWidth = _columns * _minColumnWidth;
    final width = availableWidth < minWidth ? minWidth : availableWidth;
    final constraints = questionContentConstraintsForWidth(
      contentWidth: width,
      fullPageUsableHeight: 505,
    );
    final table = _currentTable();
    final measure = buildQuestionTextMeasureCallback(
      textDirection: _contentDirection,
      textAlign: _textDirection == 'ltr' ? TextAlign.left : TextAlign.right,
    );
    final plan = calculateTableLayout(
      table: table,
      width: width,
      constraints: constraints,
      fontSize: widget.fontSize,
      measureText: (text, maxWidth, fontSize,
              {required isBold, required isItalic}) =>
          measure(text, maxWidth - _caretReserve, fontSize,
              isBold: isBold, isItalic: isItalic),
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ExamTableSurface(
        rows: _rows,
        columns: _columns,
        hasHeaderRow: _hasHeaderRow,
        tableTextDirection: _textDirection,
        cellBackgrounds: _cellBackgrounds,
        cellBold: _cellBold,
        cellItalic: _cellItalic,
        columnWidths: plan.columnWidths,
        rowHeights: plan.rowHeights,
        totalWidth: plan.totalWidth,
        cellPadding: constraints.cellPadding,
        borderWidth: constraints.borderWidth,
        borderColor: const Color(0xFF475569),
        headerColor: const Color(0xFFE2E8F0),
        textStyle: TextStyle(
          fontSize: widget.fontSize,
          height: 1.45,
          color: const Color(0xFF0F172A),
        ),
        isSelected: _isCellSelected,
        selectionColor: Theme.of(context).colorScheme.primary,
        onCellTap: (r, c) {
          _selectCell(r, c);
          _focusNodes[_controllers[r][c]]?.requestFocus();
        },
        cellBuilder: (r, c, style, direction, align) => TextField(
          key: ValueKey('table-page-cell-$r-$c'),
          controller: _controllers[r][c],
          focusNode:
              _focusNodes.putIfAbsent(_controllers[r][c], FocusNode.new),
          textDirection: direction,
          textAlign: align,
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
          onTap: () => _selectCell(r, c),
          onChanged: (_) => setState(() {}),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pageTitle =
        widget.title ??
        (widget.initial == null ? 'إضافة جدول' : 'تحرير الجدول');
    return NoonContentEditorShell(
      title: pageTitle,
      contentDirection: _contentDirection,
      isDirty: _isDirty,
      saveConfirmMessage: 'هل تريد حفظ التعديلات على الجدول؟',
      onSave: _saveTable,
      toolbar: _buildTableToolbar(context),
      body: _buildTableBody(),
    );
  }
}
