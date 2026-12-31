// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';

import '../../../models/exam_table_data.dart';
import 'noon_content_editor_shell.dart';

/// Opens the dedicated full-screen table editor backed by [NoonContentEditorShell].
///
/// Columns are strictly bounded to 2..5 and rows to >= 1 to match [ExamTableData].
Future<ExamTableData?> openTableEditorPage(
  BuildContext context, {
  ExamTableData? initial,
  String defaultTextDirection = 'rtl',
  String? title,
}) {
  return Navigator.of(context).push<ExamTableData>(
    MaterialPageRoute(
      builder: (_) => TableEditorPage(
        initial: initial,
        defaultTextDirection: defaultTextDirection,
        title: title,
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
  });

  final ExamTableData? initial;
  final String defaultTextDirection;
  final String? title;

  @override
  State<TableEditorPage> createState() => _TableEditorPageState();
}

class _TableEditorPageState extends State<TableEditorPage> {
  static const int _minColumns = 2;
  static const int _maxColumns = 5;
  static const int _minRows = 1;

  late final int _initialColumns;
  late final int _initialRows;
  late final bool _initialHasHeaderRow;
  late final String _initialTextDirection;
  late final List<List<String>> _initialCells;

  late int _columns;
  late int _rows;
  late bool _hasHeaderRow;
  late String _textDirection;
  late List<List<TextEditingController>> _controllers;
  bool _isDirty = false;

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
        if (_controllers[r][c].text != _initialCells[r][c]) {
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
      _rows++;
      _isDirty = _hasUnsavedChanges;
    });
  }

  void _removeRow() {
    if (_rows <= _minRows) return;
    setState(() {
      final removed = _controllers.removeLast();
      for (final controller in removed) {
        _disposeCellController(controller);
      }
      _rows--;
      _isDirty = _hasUnsavedChanges;
    });
  }

  void _addColumn() {
    if (_columns >= _maxColumns) return;
    setState(() {
      for (final row in _controllers) {
        row.add(_createCellController());
      }
      _columns++;
      _isDirty = _hasUnsavedChanges;
    });
  }

  void _removeColumn() {
    if (_columns <= _minColumns) return;
    setState(() {
      for (final row in _controllers) {
        _disposeCellController(row.removeLast());
      }
      _columns--;
      _isDirty = _hasUnsavedChanges;
    });
  }

  void _saveTable() {
    final cells = <List<String>>[
      for (var r = 0; r < _rows; r++)
        [for (var c = 0; c < _columns; c++) _controllers[r][c].text],
    ];
    final table = ExamTableData(
      columns: _columns,
      rows: _rows,
      hasHeaderRow: _hasHeaderRow,
      cells: cells,
      textDirection: _textDirection,
    );
    Navigator.of(context).pop(table);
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

  Widget _buildTableBody() {
    final direction = _contentDirection;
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
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var r = 0; r < _rows; r++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var c = 0; c < _columns; c++)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: SizedBox(
                            width: 132,
                            child: TextField(
                              key: ValueKey('table-page-cell-$r-$c'),
                              controller: _controllers[r][c],
                              textDirection: direction,
                              minLines: 1,
                              maxLines: 4,
                              decoration: InputDecoration(
                                isDense: true,
                                filled: _hasHeaderRow && r == 0,
                                fillColor: const Color(0xFFE2E8F0),
                                labelText: _hasHeaderRow && r == 0
                                    ? 'عنوان ${c + 1}'
                                    : '(${r + 1}, ${c + 1})',
                                border: const OutlineInputBorder(),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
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
