// ignore_for_file: deprecated_member_use
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class ExamToolResult {
  const ExamToolResult({this.text = '', this.imageBytes});
  final String text;
  final Uint8List? imageBytes;
}

class ExamToolsPage extends StatefulWidget {
  const ExamToolsPage({super.key});

  @override
  State<ExamToolsPage> createState() => _ExamToolsPageState();
}

class _ExamToolsPageState extends State<ExamToolsPage> {
  int _tool = 0;
  final _math = TextEditingController();
  final _chemistry = TextEditingController();
  final _rows = TextEditingController(text: '2');
  final _columns = TextEditingController(text: '2');
  final _matrixCells = <TextEditingController>[];
  final _canvasKey = GlobalKey();
  final _points = <Offset>[];
  bool _circle = false;

  @override
  void dispose() {
    _math.dispose();
    _chemistry.dispose();
    _rows.dispose();
    _columns.dispose();
    for (final cell in _matrixCells) {
      cell.dispose();
    }
    super.dispose();
  }

  void _insert(String value) {
    final selection = _math.selection;
    final start = selection.isValid ? selection.start : _math.text.length;
    final end = selection.isValid ? selection.end : _math.text.length;
    _math.value = TextEditingValue(
      text: _math.text.replaceRange(start, end, value),
      selection: TextSelection.collapsed(offset: start + value.length),
    );
  }

  void _resizeMatrix() {
    final rows = int.tryParse(_rows.text) ?? 2;
    final columns = int.tryParse(_columns.text) ?? 2;
    if (rows < 1 || columns < 1 || rows > 8 || columns > 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اختر عددًا بين 1 و8 للصفوف والأعمدة')),
      );
      return;
    }
    for (final cell in _matrixCells) {
      cell.dispose();
    }
    _matrixCells
      ..clear()
      ..addAll(List.generate(rows * columns, (_) => TextEditingController()));
    setState(() {});
  }

  String _matrixText() {
    final rows = int.tryParse(_rows.text) ?? 2;
    final columns = int.tryParse(_columns.text) ?? 2;
    if (rows < 1 || columns < 1 || rows > 8 || columns > 8 ||
        _matrixCells.length != rows * columns) {
      return '';
    }
    return List.generate(rows, (r) {
      return List.generate(columns, (c) => _matrixCells[r * columns + c].text)
          .join('   ');
    }).join('\n').split('\n').map((line) => '│ $line │').join('\n');
  }

  Future<void> _finishGeometry() async {
    final boundary = _canvasKey.currentContext?.findRenderObject()
        as RenderRepaintBoundary?;
    if (boundary == null || _points.length < 2) return;
    final image = await boundary.toImage(pixelRatio: 3);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    if (!mounted || data == null) return;
    Navigator.of(context).pop(ExamToolResult(
      text: 'رسم هندسي',
      imageBytes: data.buffer.asUint8List(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('أدوات تحرير الأسئلة'),
          actions: [
            TextButton(
              onPressed: _tool == 0
                  ? () => Navigator.pop(context, ExamToolResult(text: _math.text))
                  : _tool == 1
                      ? () => Navigator.pop(context, ExamToolResult(text: _chemistry.text))
                      : _tool == 2
                          ? _finishGeometry
                          : () => Navigator.pop(context, ExamToolResult(text: _matrixText())),
              child: const Text('إدراج', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 0, label: Text('رياضيات'), icon: Icon(Icons.functions)),
                  ButtonSegment(value: 1, label: Text('كيمياء'), icon: Icon(Icons.science_outlined)),
                  ButtonSegment(value: 2, label: Text('هندسة'), icon: Icon(Icons.architecture)),
                  ButtonSegment(value: 3, label: Text('مصفوفة'), icon: Icon(Icons.grid_on)),
                ],
                selected: {_tool},
                onSelectionChanged: (value) => setState(() => _tool = value.first),
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: _tool,
                children: [
                  _buildMath(),
                  _buildChemistry(),
                  _buildGeometry(),
                  _buildMatrix(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMath() {
    const symbols = ['√()', '∛()', '²', '³', 'ⁿ', '½', '¼', 'π', '∞', '±', '÷', '×', '≤', '≥', '≠', '∑', '∫', 'θ', 'Δ', '∠'];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('اكتب التعبير الرياضي، ثم ضع المؤشر في الموضع المطلوب لإدراج الرمز.'),
        const SizedBox(height: 12),
        TextField(
          controller: _math,
          minLines: 4,
          maxLines: 8,
          textDirection: TextDirection.ltr,
          style: const TextStyle(fontSize: 20),
          decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'مثال: x² + √(25) = 5'),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: symbols.map((symbol) => OutlinedButton(
            onPressed: () => _insert(symbol),
            child: Text(symbol, style: const TextStyle(fontSize: 19)),
          )).toList(),
        ),
        const SizedBox(height: 12),
        const Text('ملاحظة: الرموز تُدرج كنص قابل للتحرير داخل السؤال.'),
      ],
    );
  }

  Widget _buildChemistry() {
    const formulas = ['H₂O', 'CO₂', 'O₂', 'H₂', 'NaCl', 'H₂SO₄', 'CaCO₃', 'NH₃', 'CH₄', '→', '⇌', '↑', '↓', '⁺', '⁻'];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('محرر الصيغ والمعادلات الكيميائية'),
        const SizedBox(height: 12),
        TextField(
          controller: _chemistry,
          minLines: 4,
          maxLines: 8,
          textDirection: TextDirection.ltr,
          style: const TextStyle(fontSize: 21),
          decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'مثال: 2H₂ + O₂ → 2H₂O'),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: formulas.map((formula) => OutlinedButton(
            onPressed: () {
              final value = _chemistry.value;
              final start = value.selection.isValid ? value.selection.start : value.text.length;
              final end = value.selection.isValid ? value.selection.end : value.text.length;
              _chemistry.value = TextEditingValue(
                text: value.text.replaceRange(start, end, formula),
                selection: TextSelection.collapsed(offset: start + formula.length),
              );
            },
            child: Text(formula, style: const TextStyle(fontSize: 18)),
          )).toList(),
        ),
      ],
    );
  }

  Widget _buildGeometry() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(label: const Text('خطوط'), selected: !_circle, onSelected: (_) => setState(() => _circle = false)),
              ChoiceChip(label: const Text('دائرة'), selected: _circle, onSelected: (_) => setState(() => _circle = true)),
              ActionChip(label: const Text('مسح'), onPressed: () => setState(_points.clear)),
            ],
          ),
          const SizedBox(height: 12),
          const Text('المس أو اسحب على مساحة الرسم لإنشاء شكل هندسي.'),
          const SizedBox(height: 12),
          Expanded(
            child: RepaintBoundary(
              key: _canvasKey,
              child: GestureDetector(
                onPanUpdate: (details) {
                  final box = _canvasKey.currentContext?.findRenderObject() as RenderBox?;
                  if (box == null) return;
                  final local = box.globalToLocal(details.globalPosition);
                  setState(() => _points.add(local));
                },
                onPanEnd: (_) => setState(() {}),
                child: CustomPaint(
                  painter: _GeometryPainter(points: _points, circle: _circle),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMatrix() {
    final rows = int.tryParse(_rows.text) ?? 2;
    final columns = int.tryParse(_columns.text) ?? 2;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(child: TextField(controller: _rows, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'الصفوف'))),
            const SizedBox(width: 12),
            Expanded(child: TextField(controller: _columns, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'الأعمدة'))),
            const SizedBox(width: 8),
            FilledButton(onPressed: _resizeMatrix, child: const Text('إنشاء')),
          ],
        ),
        const SizedBox(height: 18),
        if (_matrixCells.isNotEmpty && _matrixCells.length == rows * columns)
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('[', style: TextStyle(fontSize: 54)),
                Flexible(
                  child: Table(
                    defaultColumnWidth: const IntrinsicColumnWidth(),
                    children: List.generate(rows, (r) => TableRow(
                      children: List.generate(columns, (c) => Padding(
                        padding: const EdgeInsets.all(3),
                        child: SizedBox(
                          width: 52,
                          child: TextField(
                            controller: _matrixCells[r * columns + c],
                            textAlign: TextAlign.center,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                            decoration: const InputDecoration(isDense: true, border: OutlineInputBorder(), contentPadding: EdgeInsets.all(7)),
                          ),
                        ),
                      )),
                    )),
                  ),
                ),
                const Text(']', style: TextStyle(fontSize: 54)),
              ],
            ),
          ),
        if (_matrixCells.isEmpty || _matrixCells.length != rows * columns)
          const Padding(padding: EdgeInsets.all(24), child: Text('حدد أبعاد المصفوفة ثم اضغط إنشاء لتحديث الخلايا قبل الإدراج.')),
      ],
    );
  }
}

class _GeometryPainter extends CustomPainter {
  _GeometryPainter({required this.points, required this.circle});
  final List<Offset> points;
  final bool circle;

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()..color = Colors.blueGrey.withValues(alpha: .13)..strokeWidth = .6;
    for (double x = 0; x < size.width; x += 24) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y < size.height; y += 24) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    final axis = Paint()..color = Colors.blueGrey..strokeWidth = 1.2;
    canvas.drawLine(Offset(0, size.height / 2), Offset(size.width, size.height / 2), axis);
    canvas.drawLine(Offset(size.width / 2, 0), Offset(size.width / 2, size.height), axis);
    final shape = Paint()..color = Colors.indigo..strokeWidth = 2.5..style = PaintingStyle.stroke;
    if (points.length > 1) {
      if (circle) {
        final radius = (points.last - points.first).distance;
        canvas.drawCircle(points.first, radius, shape);
      } else {
        final path = Path()..moveTo(points.first.dx, points.first.dy);
        for (final point in points.skip(1)) {
          path.lineTo(point.dx, point.dy);
        }
        canvas.drawPath(path, shape);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _GeometryPainter oldDelegate) =>
      oldDelegate.points != points || oldDelegate.circle != circle;
}
