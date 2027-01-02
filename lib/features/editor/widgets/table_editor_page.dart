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
  bool isEnglish = false,
  String? title,
  double fontSize = 15,
}) {
  return Navigator.of(context).push<ExamTableData>(
    MaterialPageRoute(
      builder: (_) => TableEditorPage(
        initial: initial,
        isEnglish: isEnglish,
        title: title,
        fontSize: fontSize,
      ),
    ),
  );
}

/// Dedicated editor for [ExamTableData] attachments.
///
/// Keeps all table chrome (dimension controls, column actions, header toggle,
/// selection scope, and formatting bar) fixed at the top in RTL while applying
/// the exam language direction ([isEnglish]) strictly to the scrollable table.
class TableEditorPage extends StatefulWidget {
  const TableEditorPage({
    super.key,
    this.initial,
    this.isEnglish = false,
    this.title,
    this.fontSize = 15,
  });

  final ExamTableData? initial;
  final bool isEnglish;
  final String? title;
  final double fontSize;

  @override
  State<TableEditorPage> createState() => _TableEditorPageState();
}

class _TableEditorPageState extends State<TableEditorPage>
    with WidgetsBindingObserver {
  static const int _minColumns = 2;
  static const int _maxColumns = 5;
  static const int _minRows = 1;
  static const double _minColumnWidth = 72;
  static const double _minTouchHeight = 40;
  // TextField keeps this much of its width for the caret.
  static const double _caretReserve = 3;

  final Map<TextEditingController, FocusNode> _focusNodes = {};
  final Map<TextEditingController, GlobalKey> _cellKeys = {};
  double _lastBottomInset = 0;

  late final int _initialColumns;
  late final int _initialRows;
  late final bool _initialHasHeaderRow;
  late final String _initialTextDirection;
  late final List<List<String>> _initialCells;
  late final List<List<int?>> _initialBackgrounds;
  late final List<List<bool>> _initialBold;
  late final List<List<bool>> _initialItalic;
  late final List<List<String?>> _initialAlignments;

  late int _columns;
  late int _rows;
  late bool _hasHeaderRow;
  late String _textDirection;
  late List<List<TextEditingController>> _controllers;
  late List<List<int?>> _cellBackgrounds;
  late List<List<bool>> _cellBold;
  late List<List<bool>> _cellItalic;
  late List<List<String?>> _cellAlignments;
  int _selectedRow = 0;
  int _selectedColumn = 0;
  String _selectionScope = 'cell';
  bool _isDirty = false;

  static const List<(int color, String label)> _backgroundOptions = [
    (0xFFFFF3CD, 'أصفر فاتح'),
    (0xFFDCEBFA, 'أزرق فاتح'),
    (0xFFDDF3E4, 'أخضر فاتح'),
    (0xFFFCE1E8, 'وردي فاتح'),
    (0xFFE9E0F7, 'بنفسجي فاتح'),
    (0xFFE5E7EB, 'رمادي فاتح'),
  ];

  TextDirection get _contentDirection =>
      _textDirection == 'ltr' ? TextDirection.ltr : TextDirection.rtl;

  int? get _selectedBackground =>
      _cellBackgrounds[_selectedRow][_selectedColumn];

  String get _effectiveSelectedAlignment =>
      _cellAlignments[_selectedRow][_selectedColumn] ??
      (_textDirection == 'ltr' ? 'left' : 'right');

  TextEditingController _createCellController([String text = '']) {
    final controller = TextEditingController(text: text);
    controller.addListener(_syncDirtyState);
    return controller;
  }

  void _disposeCellController(TextEditingController controller) {
    controller.removeListener(_syncDirtyState);
    controller.dispose();
    _focusNodes.remove(controller)?.dispose();
    _cellKeys.remove(controller);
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
            _cellItalic[r][c] != _initialItalic[r][c] ||
            _cellAlignments[r][c] != _initialAlignments[r][c]) {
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

  void _ensureSelectedCellVisible() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final controller = _controllers[_selectedRow][_selectedColumn];
      final cellContext = _cellKeys[controller]?.currentContext;
      if (cellContext != null && cellContext.mounted) {
        Scrollable.ensureVisible(
          cellContext,
          alignment: 0.5,
          duration: const Duration(milliseconds: 120),
        );
      }
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final initial = widget.initial;
    final resolvedDirection = widget.isEnglish ? 'ltr' : 'rtl';
    if (initial != null) {
      _initialColumns = initial.columns;
      _initialRows = initial.rows;
      _initialHasHeaderRow = initial.hasHeaderRow;
      _initialTextDirection = resolvedDirection;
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
      _initialAlignments = [
        for (var r = 0; r < initial.rows; r++)
          List<String?>.from(initial.cellAlignments[r]),
      ];
    } else {
      _initialColumns = 2;
      _initialRows = 2;
      _initialHasHeaderRow = true;
      _initialTextDirection = resolvedDirection;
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
      _initialAlignments = [
        for (var r = 0; r < _initialRows; r++)
          List<String?>.filled(_initialColumns, null),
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
    _cellAlignments = [
      for (final row in _initialAlignments) List<String?>.from(row),
    ];
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    if (!mounted) return;
    final view = View.maybeOf(context);
    if (view == null) return;
    final bottomInset = view.viewInsets.bottom / view.devicePixelRatio;
    if (bottomInset != _lastBottomInset) {
      _lastBottomInset = bottomInset;
      if (bottomInset > 0) {
        _ensureSelectedCellVisible();
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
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
      _cellBackgrounds.add(List<int?>.filled(_columns, null, growable: true));
      _cellBold.add(List<bool>.filled(_columns, false, growable: true));
      _cellItalic.add(List<bool>.filled(_columns, false, growable: true));
      _cellAlignments.add(List<String?>.filled(_columns, null, growable: true));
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
      _cellAlignments.removeLast();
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
        _cellAlignments[r].add(null);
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
        _cellAlignments[r].removeLast();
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
        _cellAlignments[r].insert(index, null);
      }
      _columns++;
      _selectedColumn = index;
      _isDirty = _hasUnsavedChanges;
    });
    _ensureSelectedCellVisible();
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
        _cellAlignments[r].removeAt(index);
      }
      _columns--;
      _selectedColumn = index.clamp(0, _columns - 1).toInt();
      _isDirty = _hasUnsavedChanges;
    });
    _ensureSelectedCellVisible();
  }

  ({Iterable<int> rows, Iterable<int> columns}) _selectionIndices() => (
    rows: _selectionScope == 'column' || _selectionScope == 'table'
        ? Iterable<int>.generate(_rows)
        : [_selectedRow],
    columns: _selectionScope == 'row' || _selectionScope == 'table'
        ? Iterable<int>.generate(_columns)
        : [_selectedColumn],
  );

  void _applyToSelection(void Function(int row, int column) apply) {
    final selection = _selectionIndices();
    setState(() {
      for (final row in selection.rows) {
        for (final column in selection.columns) {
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

  void _applyAlignment(String? alignment) {
    _applyToSelection((row, column) {
      _cellAlignments[row][column] = alignment;
    });
  }

  void _toggleTextStyle({required bool bold}) {
    final selection = _selectionIndices();
    var allEnabled = true;
    for (final row in selection.rows) {
      for (final column in selection.columns) {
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
      cellAlignments: _cellAlignments,
    );
  }

  BoxDecoration _toolbarCardDecoration() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(10),
    border: Border.all(color: const Color(0xFFE1E6EF)),
  );

  Widget _buildCounterCard(
    BuildContext context, {
    required String label,
    required int count,
    required VoidCallback? onAdd,
    required VoidCallback? onRemove,
    required Key addKey,
    required Key removeKey,
  }) {
    final iconColor = Theme.of(context).colorScheme.onSurfaceVariant;
    return Container(
      height: _minTouchHeight + 2,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: _toolbarCardDecoration(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                label,
                maxLines: 1,
                softWrap: false,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                key: removeKey,
                tooltip: 'حذف',
                color: iconColor,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(
                  width: 32,
                  height: _minTouchHeight,
                ),
                style: IconButton.styleFrom(
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  minimumSize: const Size(32, _minTouchHeight),
                  fixedSize: const Size(32, _minTouchHeight),
                ),
                onPressed: onRemove,
                icon: const Icon(Icons.remove, size: 18),
              ),
              ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 16),
                child: Text(
                  '$count',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                key: addKey,
                tooltip: 'إضافة',
                color: iconColor,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(
                  width: 32,
                  height: _minTouchHeight,
                ),
                style: IconButton.styleFrom(
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  minimumSize: const Size(32, _minTouchHeight),
                  fixedSize: const Size(32, _minTouchHeight),
                ),
                onPressed: onAdd,
                icon: const Icon(Icons.add, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColumnActionButton({
    required Key key,
    required IconData icon,
    required String label,
    required VoidCallback? onPressed,
  }) {
    return OutlinedButton(
      key: key,
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, _minTouchHeight),
        maximumSize: const Size(double.infinity, _minTouchHeight),
        padding: const EdgeInsets.symmetric(horizontal: 6),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        side: const BorderSide(color: Color(0xFFCBD5E1)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15),
            const SizedBox(width: 3),
            Text(
              label,
              maxLines: 1,
              softWrap: false,
              style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormatIconButton({
    required Key key,
    required String tooltip,
    required IconData icon,
    required bool isActive,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      key: key,
      tooltip: tooltip,
      onPressed: onPressed,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(
        width: _minTouchHeight,
        height: _minTouchHeight,
      ),
      style: IconButton.styleFrom(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: const Size(_minTouchHeight, _minTouchHeight),
        fixedSize: const Size(_minTouchHeight, _minTouchHeight),
        backgroundColor: isActive ? Colors.indigo.withValues(alpha: 0.12) : null,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      color: isActive ? Colors.indigo : Colors.blueGrey,
      icon: Icon(icon, size: 20),
    );
  }

  Widget _buildBackgroundPicker() {
    final selected = _selectedBackground;
    return PopupMenuButton<({int? color})>(
      key: const ValueKey('table-background-picker'),
      tooltip: 'لون الخلفية',
      padding: EdgeInsets.zero,
      position: PopupMenuPosition.under,
      onSelected: (choice) => _applyBackground(choice.color),
      itemBuilder: (context) => [
        PopupMenuItem<({int? color})>(
          key: const ValueKey('table-background-none'),
          value: (color: null),
          height: _minTouchHeight,
          child: Row(
            children: [
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF94A3B8)),
                ),
                child: const Icon(Icons.block, size: 12, color: Color(0xFF64748B)),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text('بلا', style: TextStyle(fontSize: 13)),
              ),
              if (selected == null)
                const Icon(Icons.check, size: 16, color: Colors.indigo),
            ],
          ),
        ),
        for (final option in _backgroundOptions)
          PopupMenuItem<({int? color})>(
            key: ValueKey('table-background-${option.$1}'),
            value: (color: option.$1),
            height: _minTouchHeight,
            child: Row(
              children: [
                Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: Color(option.$1),
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF94A3B8)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(option.$2, style: const TextStyle(fontSize: 13)),
                ),
                if (selected == option.$1)
                  const Icon(Icons.check, size: 16, color: Colors.indigo),
              ],
            ),
          ),
      ],
      child: SizedBox(
        width: _minTouchHeight,
        height: _minTouchHeight,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.format_color_fill,
              size: 20,
              color: selected == null ? Colors.blueGrey : Colors.indigo,
            ),
            Positioned(
              bottom: 6,
              child: Container(
                width: 18,
                height: 3.5,
                decoration: BoxDecoration(
                  color: selected == null ? Colors.transparent : Color(selected),
                  border: selected == null
                      ? Border.all(color: const Color(0xFF94A3B8), width: 0.7)
                      : Border.all(color: const Color(0xFF64748B), width: 0.5),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTableToolbar(BuildContext context) {
    final activeAlignment = _effectiveSelectedAlignment;
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 4, 10, 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Row 1: Two equal-width counter cards («الأعمدة − N +» & «الصفوف − N +»).
          Row(
            children: [
              Expanded(
                child: _buildCounterCard(
                  context,
                  label: 'الأعمدة',
                  count: _columns,
                  onAdd: _columns < _maxColumns ? _addColumn : null,
                  onRemove: _columns > _minColumns ? _removeColumn : null,
                  addKey: const ValueKey('table-page-add-column'),
                  removeKey: const ValueKey('table-page-remove-column'),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _buildCounterCard(
                  context,
                  label: 'الصفوف',
                  count: _rows,
                  onAdd: _addRow,
                  onRemove: _rows > _minRows ? _removeRow : null,
                  addKey: const ValueKey('table-page-add-row'),
                  removeKey: const ValueKey('table-page-remove-row'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          // Row 2: Insert column, delete column, header row switch.
          Container(
            height: _minTouchHeight + 4,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: _toolbarCardDecoration(),
            child: Row(
              children: [
                Expanded(
                  child: _buildColumnActionButton(
                    key: const ValueKey('table-insert-column-after'),
                    icon: Icons.add,
                    label: 'إدراج عمود',
                    onPressed: _columns < _maxColumns
                        ? _insertColumnAfterSelection
                        : null,
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: _buildColumnActionButton(
                    key: const ValueKey('table-delete-selected-column'),
                    icon: Icons.delete_outline,
                    label: 'حذف العمود',
                    onPressed: _columns > _minColumns
                        ? _removeSelectedColumn
                        : null,
                  ),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: SizedBox(
                    height: _minTouchHeight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'صف العنوان',
                              maxLines: 1,
                              softWrap: false,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 46,
                          height: _minTouchHeight,
                          child: FittedBox(
                            fit: BoxFit.contain,
                            child: Switch(
                              key: const ValueKey(
                                'table-page-header-row-switch',
                              ),
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                              value: _hasHeaderRow,
                              onChanged: (value) => setState(() {
                                _hasHeaderRow = value;
                                _isDirty = _hasUnsavedChanges;
                              }),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          // Row 3: Selection scope (خلية، صف، عمود، الجدول).
          Container(
            height: _minTouchHeight + 4,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: _toolbarCardDecoration(),
            child: Semantics(
              label: 'نطاق التحديد',
              container: true,
              child: Row(
                children: [
                  for (final (i, option) in const [
                    ('cell', 'خلية'),
                    ('row', 'صف'),
                    ('column', 'عمود'),
                    ('table', 'الجدول'),
                  ].indexed) ...[
                    if (i > 0) const SizedBox(width: 4),
                    Expanded(
                      child: SizedBox(
                        height: _minTouchHeight,
                        child: ChoiceChip(
                          key: ValueKey('table-selection-${option.$1}'),
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          labelPadding: const EdgeInsets.symmetric(
                            horizontal: 4,
                          ),
                          showCheckmark: false,
                          label: SizedBox(
                            width: double.infinity,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                option.$2,
                                maxLines: 1,
                                softWrap: false,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          selected: _selectionScope == option.$1,
                          onSelected: (_) =>
                              setState(() => _selectionScope = option.$1),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          // Row 4: Bold, italic, background color menu, align right/center/left.
          Container(
            height: _minTouchHeight + 2,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: _toolbarCardDecoration(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildFormatIconButton(
                  key: const ValueKey('table-format-bold'),
                  tooltip: 'عريض',
                  icon: Icons.format_bold,
                  isActive: _cellBold[_selectedRow][_selectedColumn],
                  onPressed: () => _toggleTextStyle(bold: true),
                ),
                _buildFormatIconButton(
                  key: const ValueKey('table-format-italic'),
                  tooltip: 'مائل',
                  icon: Icons.format_italic,
                  isActive: _cellItalic[_selectedRow][_selectedColumn],
                  onPressed: () => _toggleTextStyle(bold: false),
                ),
                _buildBackgroundPicker(),
                Container(
                  width: 1,
                  height: 22,
                  color: const Color(0xFFE1E6EF),
                ),
                _buildFormatIconButton(
                  key: const ValueKey('table-align-right'),
                  tooltip: 'محاذاة لليمين',
                  icon: Icons.format_align_right,
                  isActive: activeAlignment == 'right',
                  onPressed: () => _applyAlignment('right'),
                ),
                _buildFormatIconButton(
                  key: const ValueKey('table-align-center'),
                  tooltip: 'توسيط',
                  icon: Icons.format_align_center,
                  isActive: activeAlignment == 'center',
                  onPressed: () => _applyAlignment('center'),
                ),
                _buildFormatIconButton(
                  key: const ValueKey('table-align-left'),
                  tooltip: 'محاذاة لليسار',
                  icon: Icons.format_align_left,
                  isActive: activeAlignment == 'left',
                  onPressed: () => _applyAlignment('left'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableBody() {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 4, 10, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD9E1EC)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120D1B2A),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: LayoutBuilder(
          builder: (context, box) {
            final horizontalPadding = 10.0;
            final availableWidth =
                (box.maxWidth - horizontalPadding * 2).clamp(0.0, double.infinity);
            return SingleChildScrollView(
              padding: EdgeInsets.all(horizontalPadding),
              child: _buildTableSurface(availableWidth),
            );
          },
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

  void _selectCell(int r, int c) {
    setState(() {
      _selectedRow = r;
      _selectedColumn = c;
    });
    _ensureSelectedCellVisible();
  }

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
        cellAlignments: _cellAlignments,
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
        cellBuilder: (r, c, style, direction, align) {
          final controller = _controllers[r][c];
          return KeyedSubtree(
            key: _cellKeys.putIfAbsent(controller, GlobalKey.new),
            child: TextField(
              key: ValueKey('table-page-cell-$r-$c'),
              controller: controller,
              focusNode: _focusNodes.putIfAbsent(controller, FocusNode.new),
              textDirection: direction,
              textAlign: align,
              style: style,
              minLines: 1,
              maxLines: null,
              scrollPadding: const EdgeInsets.all(24),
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
          );
        },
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
