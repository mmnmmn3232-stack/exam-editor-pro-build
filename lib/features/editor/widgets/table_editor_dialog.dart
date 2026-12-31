// ignore_for_file: deprecated_member_use
import 'package:material_ui/material_ui.dart';

import '../../../models/exam_table_data.dart';

/// Opens a dialog to create or edit an [ExamTableData] attachment.
/// Columns are strictly bounded to 2..5 and rows to >= 1.
Future<ExamTableData?> showTableEditorDialog(
  BuildContext context, {
  ExamTableData? initial,
  String defaultTextDirection = 'rtl',
}) {
  return showDialog<ExamTableData>(
    context: context,
    barrierDismissible: false,
    builder: (_) => TableEditorDialog(
      initial: initial,
      defaultTextDirection: defaultTextDirection,
    ),
  );
}

class TableEditorDialog extends StatefulWidget {
  const TableEditorDialog({
    super.key,
    this.initial,
    this.defaultTextDirection = 'rtl',
  });

  final ExamTableData? initial;
  final String defaultTextDirection;

  @override
  State<TableEditorDialog> createState() => _TableEditorDialogState();
}

class _TableEditorDialogState extends State<TableEditorDialog> {
  static const int _minColumns = 2;
  static const int _maxColumns = 5;
  static const int _minRows = 1;

  late int _columns;
  late int _rows;
  late bool _hasHeaderRow;
  late String _textDirection;
  late List<List<TextEditingController>> _controllers;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    if (initial != null) {
      _columns = initial.columns;
      _rows = initial.rows;
      _hasHeaderRow = initial.hasHeaderRow;
      _textDirection = initial.textDirection;
      _controllers = [
        for (var r = 0; r < _rows; r++)
          [
            for (var c = 0; c < _columns; c++)
              TextEditingController(text: initial.cells[r][c]),
          ],
      ];
    } else {
      _columns = 2;
      _rows = 2;
      _hasHeaderRow = true;
      _textDirection = widget.defaultTextDirection == 'ltr' ? 'ltr' : 'rtl';
      _controllers = [
        for (var r = 0; r < _rows; r++)
          [
            for (var c = 0; c < _columns; c++) TextEditingController(),
          ],
      ];
    }
  }

  @override
  void dispose() {
    for (final row in _controllers) {
      for (final controller in row) {
        controller.dispose();
      }
    }
    super.dispose();
  }

  void _addRow() {
    setState(() {
      _controllers.add(
        List.generate(_columns, (_) => TextEditingController()),
      );
      _rows++;
    });
  }

  void _removeRow() {
    if (_rows <= _minRows) return;
    setState(() {
      final removed = _controllers.removeLast();
      for (final controller in removed) {
        controller.dispose();
      }
      _rows--;
    });
  }

  void _addColumn() {
    if (_columns >= _maxColumns) return;
    setState(() {
      for (final row in _controllers) {
        row.add(TextEditingController());
      }
      _columns++;
    });
  }

  void _removeColumn() {
    if (_columns <= _minColumns) return;
    setState(() {
      for (final row in _controllers) {
        row.removeLast().dispose();
      }
      _columns--;
    });
  }

  void _save() {
    final cells = <List<String>>[
      for (var r = 0; r < _rows; r++)
        [
          for (var c = 0; c < _columns; c++) _controllers[r][c].text,
        ],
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

  @override
  Widget build(BuildContext context) {
    final direction =
        _textDirection == 'ltr' ? TextDirection.ltr : TextDirection.rtl;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        title: Text(widget.initial == null ? 'إضافة جدول' : 'تحرير الجدول'),
        contentPadding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        content: SizedBox(
          width: 480,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _counterChip(
                      label: 'الأعمدة: $_columns',
                      onAdd: _columns < _maxColumns ? _addColumn : null,
                      onRemove: _columns > _minColumns ? _removeColumn : null,
                      addKey: const ValueKey('table-add-column'),
                      removeKey: const ValueKey('table-remove-column'),
                    ),
                    _counterChip(
                      label: 'الصفوف: $_rows',
                      onAdd: _addRow,
                      onRemove: _rows > _minRows ? _removeRow : null,
                      addKey: const ValueKey('table-add-row'),
                      removeKey: const ValueKey('table-remove-row'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  key: const ValueKey('table-header-row-switch'),
                  contentPadding: EdgeInsets.zero,
                  title: const Text('صف عنوان'),
                  value: _hasHeaderRow,
                  onChanged: (value) => setState(() => _hasHeaderRow = value),
                ),
                const SizedBox(height: 4),
                SegmentedButton<String>(
                  key: const ValueKey('table-direction-selector'),
                  segments: const [
                    ButtonSegment(value: 'rtl', label: Text('يمين → يسار')),
                    ButtonSegment(value: 'ltr', label: Text('يسار → يمين')),
                  ],
                  selected: {_textDirection},
                  onSelectionChanged: (selection) {
                    if (selection.isEmpty) return;
                    setState(() => _textDirection = selection.first);
                  },
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Directionality(
                    textDirection: direction,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (var r = 0; r < _rows; r++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                for (var c = 0; c < _columns; c++)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                    ),
                                    child: SizedBox(
                                      width: 112,
                                      child: TextField(
                                        key: ValueKey('table-cell-$r-$c'),
                                        controller: _controllers[r][c],
                                        textDirection: direction,
                                        maxLines: 3,
                                        minLines: 1,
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
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            key: const ValueKey('table-save-button'),
            onPressed: _save,
            child: const Text('حفظ الجدول'),
          ),
        ],
      ),
    );
  }

  Widget _counterChip({
    required String label,
    required VoidCallback? onAdd,
    required VoidCallback? onRemove,
    required Key addKey,
    required Key removeKey,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            key: removeKey,
            tooltip: 'حذف',
            onPressed: onRemove,
            icon: const Icon(Icons.remove, size: 18),
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
          ),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          IconButton(
            key: addKey,
            tooltip: 'إضافة',
            onPressed: onAdd,
            icon: const Icon(Icons.add, size: 18),
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
          ),
        ],
      ),
    );
  }
}
