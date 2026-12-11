import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;
// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_math_fork/flutter_math.dart';

class ExamToolResult {
  const ExamToolResult({this.text = '', this.imageBytes, this.kind, this.content});
  final String text;
  final Uint8List? imageBytes;
  final String? kind;
  final String? content;
}
class _Part {
  _Part(String formula, {String coefficient = '1'})
      : formula = TextEditingController(text: formula),
        coefficient = TextEditingController(text: coefficient);
  final TextEditingController formula;
  final TextEditingController coefficient;
  void dispose() { formula.dispose(); coefficient.dispose(); }
}
class _Shape {
  _Shape(this.kind, this.rect);
  final String kind;
  Rect rect;
  Map<String, Object?> toMap() => {'kind': kind, 'left': rect.left, 'top': rect.top, 'width': rect.width, 'height': rect.height};
}
class ExamToolsPage extends StatefulWidget {
  const ExamToolsPage({super.key, this.initialKind, this.initialContent});
  final String? initialKind;
  final String? initialContent;
  @override
  State<ExamToolsPage> createState() => _ExamToolsPageState();
}
class _ExamToolsPageState extends State<ExamToolsPage> {
  int tool = 0;
  final math = TextEditingController(text: r'\frac{x^2+1}{\sqrt{y}}=5');
  final mathKey = GlobalKey(), chemKey = GlobalKey(), matrixKey = GlobalKey(), geoKey = GlobalKey();
  final reactants = <_Part>[_Part('H2'), _Part('O2')];
  final products = <_Part>[_Part('H2O')];
  String arrow = r'\rightarrow';
  final rows = TextEditingController(text: '2'), cols = TextEditingController(text: '2');
  final cells = <TextEditingController>[];
  int rowCount = 0, colCount = 0;
  final shapes = <_Shape>[];
  String shapeMode = 'line', action = '';
  int? selected;
  Offset? start, last;

  @override
  void initState() {
    super.initState();
    if (widget.initialKind == 'math') {
      tool = 0;
      math.text = widget.initialContent ?? math.text;
    } else if (widget.initialKind == 'chemistry') {
      tool = 1;
      try {
        final data = jsonDecode(widget.initialContent ?? '{}') as Map<String, dynamic>;
        for (final part in [...reactants, ...products]) { part.dispose(); }
        reactants..clear()..addAll((data['reactants'] as List<dynamic>? ?? const []).map((v) {
          final item = v as Map<String, dynamic>;
          return _Part(item['formula']?.toString() ?? '', coefficient: item['coefficient']?.toString() ?? '1');
        }));
        products..clear()..addAll((data['products'] as List<dynamic>? ?? const []).map((v) {
          final item = v as Map<String, dynamic>;
          return _Part(item['formula']?.toString() ?? '', coefficient: item['coefficient']?.toString() ?? '1');
        }));
        if (reactants.isEmpty) reactants.add(_Part(''));
        if (products.isEmpty) products.add(_Part(''));
        arrow = data['arrow']?.toString() ?? r'\rightarrow';
      } catch (_) { /* Keep the default editable equation for legacy content. */ }
    } else if (widget.initialKind == 'geometry') {
      tool = 2;
      try {
        final data = jsonDecode(widget.initialContent ?? '{}') as Map<String, dynamic>;
        for (final raw in (data['shapes'] as List<dynamic>? ?? const [])) {
          final item = raw as Map<String, dynamic>;
          shapes.add(_Shape(item['kind']?.toString() ?? 'line', Rect.fromLTWH(
            (item['left'] as num).toDouble(), (item['top'] as num).toDouble(),
            (item['width'] as num).toDouble(), (item['height'] as num).toDouble())));
        }
      } catch (_) { shapes.clear(); }
    } else if (widget.initialKind == 'matrix') {
      tool = 3;
      try {
        final data = jsonDecode(widget.initialContent ?? '{}') as Map<String, dynamic>;
        rows.text = (data['rows'] ?? 2).toString();
        cols.text = (data['columns'] ?? 2).toString();
        resizeMatrix();
        final values = data['cells'] as List<dynamic>? ?? const [];
        for (var i = 0; i < cells.length && i < values.length; i++) { cells[i].text = values[i].toString(); }
      } catch (_) { resizeMatrix(); }
    } else {
      resizeMatrix();
    }
  }
  @override
  void dispose() {
    math.dispose(); rows.dispose(); cols.dispose();
    for (final c in cells) { c.dispose(); }
    for (final p in [...reactants, ...products]) { p.dispose(); }
    super.dispose();
  }
  Future<Uint8List?> capture(GlobalKey key) async {
    await WidgetsBinding.instance.endOfFrame;
    final boundary = key.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null || boundary.size.isEmpty) return null;
    final image = await boundary.toImage(pixelRatio: 3);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    return data?.buffer.asUint8List();
  }
  Future<void> insert(GlobalKey key, String label) async {
    final bytes = await capture(key);
    if (!mounted || bytes == null) return;
    Navigator.pop(context, ExamToolResult(text: label, imageBytes: bytes));
  }
  void finishMath() {
    if (math.text.trim().isEmpty) return;
    Navigator.pop(context, ExamToolResult(kind: 'math', content: math.text.trim()));
  }
  void finishChemistry() {
    final payload = jsonEncode({
      'reactants': reactants.map((p) => {'formula': p.formula.text.trim(), 'coefficient': p.coefficient.text.trim()}).toList(),
      'products': products.map((p) => {'formula': p.formula.text.trim(), 'coefficient': p.coefficient.text.trim()}).toList(),
      'arrow': arrow,
    });
    Navigator.pop(context, ExamToolResult(kind: 'chemistry', content: payload));
  }
  void finishMatrix() {
    final payload = jsonEncode({'rows': rowCount, 'columns': colCount, 'cells': cells.map((cell) => cell.text).toList()});
    Navigator.pop(context, ExamToolResult(kind: 'matrix', content: payload));
  }
  void resizeMatrix() {
    final r = int.tryParse(rows.text) ?? 2, c = int.tryParse(cols.text) ?? 2;
    if (r < 1 || c < 1 || r > 8 || c > 8) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('اختر أبعادًا بين 1 و8')));
      return;
    }
    for (final cell in cells) { cell.dispose(); }
    cells..clear()..addAll(List.generate(r * c, (_) => TextEditingController()));
    setState(() { rowCount = r; colCount = c; });
  }
  void addPart(bool left) => setState(() => (left ? reactants : products).add(_Part('')));
  void removePart(bool left, _Part part) {
    final list = left ? reactants : products;
    if (list.length == 1) return;
    setState(() => list.remove(part)); part.dispose();
  }
  Widget formula(String value) {
    const sub = '₀₁₂₃₄₅₆₇₈₉', sup = '⁰¹²³⁴⁵⁶⁷⁸⁹⁺⁻';
    final out = StringBuffer();
    for (var i = 0; i < value.length; i++) {
      final n = int.tryParse(value[i]);
      if (n != null) { out.write(sub[n]); }
      else if (i == value.length - 1 && value[i] == '+') { out.write(sup[10]); }
      else if (i == value.length - 1 && value[i] == '-') { out.write(sup[11]); }
      else { out.write(value[i]); }
    }
    return Text(out.toString(), textDirection: TextDirection.ltr,
      style: const TextStyle(fontSize: 24, color: Colors.black));
  }
  Widget equation() {
    final parts = <Widget>[];
    for (var i = 0; i < reactants.length; i++) {
      if (i > 0) parts.add(const Text(' + ', style: TextStyle(fontSize: 23, color: Colors.black)));
      parts.add(formula('${reactants[i].coefficient.text == '1' ? '' : reactants[i].coefficient.text}${reactants[i].formula.text}'));
    }
    parts.add(Padding(padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Math.tex(arrow, textStyle: const TextStyle(fontSize: 26))));
    for (var i = 0; i < products.length; i++) {
      if (i > 0) parts.add(const Text(' + ', style: TextStyle(fontSize: 23, color: Colors.black)));
      parts.add(formula('${products[i].coefficient.text == '1' ? '' : products[i].coefficient.text}${products[i].formula.text}'));
    }
    return Container(color: Colors.white, padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(scrollDirection: Axis.horizontal,
        child: Row(mainAxisSize: MainAxisSize.min, children: parts)));
  }
  Widget partEditor(_Part part, bool left) => Card(child: Padding(
    padding: const EdgeInsets.all(8),
    child: Row(children: [
      SizedBox(width: 54, child: TextField(controller: part.coefficient, keyboardType: TextInputType.number,
        decoration: const InputDecoration(labelText: 'المعامل', border: OutlineInputBorder(), isDense: true),
        onChanged: (_) => setState(() {}))),
      const SizedBox(width: 8),
      Expanded(child: TextField(controller: part.formula, textDirection: TextDirection.ltr,
        decoration: const InputDecoration(labelText: 'الصيغة (مثل H2SO4 أو SO4-)', border: OutlineInputBorder()),
        onChanged: (_) => setState(() {}))),
      IconButton(onPressed: () => removePart(left, part), icon: const Icon(Icons.delete_outline)),
    ])));
  Rect normalized(Offset a, Offset b) => Rect.fromLTRB(
    a.dx < b.dx ? a.dx : b.dx, a.dy < b.dy ? a.dy : b.dy,
    a.dx > b.dx ? a.dx : b.dx, a.dy > b.dy ? a.dy : b.dy);
  void geoStart(Offset p) {
    start = p; last = p; action = '';
    if (selected != null && (shapes[selected!].rect.bottomRight - p).distance < 24) {
      action = 'resize'; return;
    }
    for (var i = shapes.length - 1; i >= 0; i--) {
      if (shapes[i].rect.inflate(8).contains(p)) {
        selected = i; action = 'move'; setState(() {}); return;
      }
    }
    shapes.add(_Shape(shapeMode, Rect.fromLTWH(p.dx, p.dy, 1, 1)));
    selected = shapes.length - 1; action = 'draw'; setState(() {});
  }
  void geoUpdate(Offset p) {
    if (start == null || selected == null) return;
    final s = shapes[selected!];
    if (action == 'draw') { s.rect = normalized(start!, p); }
    else if (action == 'move' && last != null) { s.rect = s.rect.shift(p - last!); }
    else if (action == 'resize') {
      s.rect = Rect.fromLTRB(s.rect.left, s.rect.top,
        p.dx < s.rect.left + 12 ? s.rect.left + 12 : p.dx,
        p.dy < s.rect.top + 12 ? s.rect.top + 12 : p.dy);
    }
    last = p; setState(() {});
  }
  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: const Text('أدوات تحرير الأسئلة'), actions: [
        TextButton(onPressed: () => tool == 0 ? finishMath()
          : tool == 1 ? finishChemistry()
          : tool == 2 ? finishGeometry() : finishMatrix(),
          child: const Text('إدراج')),
      ]),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(10), child: SegmentedButton<int>(
          segments: const [
            ButtonSegment(value: 0, label: Text('رياضيات'), icon: Icon(Icons.functions)),
            ButtonSegment(value: 1, label: Text('كيمياء'), icon: Icon(Icons.science)),
            ButtonSegment(value: 2, label: Text('هندسة'), icon: Icon(Icons.architecture)),
            ButtonSegment(value: 3, label: Text('مصفوفة'), icon: Icon(Icons.grid_on)),
          ], selected: {tool}, onSelectionChanged: (v) => setState(() => tool = v.first))),
        Expanded(child: IndexedStack(index: tool, children: [mathView(), chemistryView(), geometryView(), matrixView()])),
      ]),
    ));
  Widget mathView() {
    const templates = [r'\frac{a}{b}', r'\sqrt{x}', r'x^{2}', r'x_{1}', r'\sum_{i=1}^{n}', r'\int_a^b', r'\pi', r'\theta', r'\leq', r'\geq', r'\neq', r'\angle'];
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('اكتب التعبير بصيغة LaTeX وشاهد المعاينة الرياضية قبل الإدراج.'),
      TextField(controller: math, minLines: 3, maxLines: 5, textDirection: TextDirection.ltr,
        onChanged: (_) => setState(() {}), decoration: const InputDecoration(labelText: 'LaTeX', border: OutlineInputBorder())),
      Wrap(spacing: 6, children: templates.map((s) => OutlinedButton(
        onPressed: () { final i = math.selection.isValid ? math.selection.start : math.text.length;
          math.text = math.text.replaceRange(i, math.selection.isValid ? math.selection.end : i, s);
          math.selection = TextSelection.collapsed(offset: i + s.length); setState(() {}); },
        child: Text(s, textDirection: TextDirection.ltr))).toList()),
      const SizedBox(height: 14), const Text('المعاينة'),
      RepaintBoundary(key: mathKey, child: Container(width: double.infinity, color: Colors.white,
        padding: const EdgeInsets.all(22), constraints: const BoxConstraints(minHeight: 110),
        alignment: Alignment.center, child: Math.tex(math.text.isEmpty ? r'\ ' : math.text,
          textStyle: const TextStyle(fontSize: 27, color: Colors.black),
          onErrorFallback: (e) => Text('صيغة غير صحيحة: $e', style: const TextStyle(color: Colors.red))))),
    ]);
  }
  Widget chemistryView() => ListView(padding: const EdgeInsets.all(14), children: [
    const Text('أدخل كل مادة في خانة مستقلة. تُنسّق الأرقام السفلية والشحنات والأسهم في المعاينة.'),
    const Text('المتفاعلات', style: TextStyle(fontWeight: FontWeight.bold)),
    ...reactants.map((p) => partEditor(p, true)),
    TextButton.icon(onPressed: () => addPart(true), icon: const Icon(Icons.add), label: const Text('إضافة متفاعل')),
    DropdownButtonFormField<String>(initialValue: arrow, decoration: const InputDecoration(labelText: 'السهم'),
      items: const [
        DropdownMenuItem(value: r'\rightarrow', child: Text('تفاعل →')),
        DropdownMenuItem(value: r'\rightleftharpoons', child: Text('اتزان ⇌')),
        DropdownMenuItem(value: r'\longrightarrow', child: Text('سهم طويل ⟶')),
      ], onChanged: (v) => setState(() => arrow = v ?? r'\rightarrow')),
    const SizedBox(height: 12), const Text('النواتج', style: TextStyle(fontWeight: FontWeight.bold)),
    ...products.map((p) => partEditor(p, false)),
    TextButton.icon(onPressed: () => addPart(false), icon: const Icon(Icons.add), label: const Text('إضافة ناتج')),
    const Text('معاينة المعادلة'),
    RepaintBoundary(key: chemKey, child: equation()),
  ]);
  Widget geometryView() => Padding(padding: const EdgeInsets.all(12), child: Column(children: [
    Wrap(spacing: 6, children: [
      for (final entry in {'خط':'line','مستطيل':'rect','دائرة':'circle','مثلث':'triangle'}.entries)
        ChoiceChip(label: Text(entry.key), selected: shapeMode == entry.value,
          onSelected: (_) => setState(() => shapeMode = entry.value)),
      OutlinedButton(onPressed: () => setState(() { shapes.clear(); selected = null; }), child: const Text('مسح')),
      OutlinedButton(onPressed: selected == null ? null : () => setState(() { shapes.removeAt(selected!); selected = null; }),
        child: const Text('حذف المحدد')),
    ]),
    const Text('اسحب لإنشاء شكل، واسحب الشكل لتحريكه، ومقبض الزاوية لتغيير أبعاده.', textAlign: TextAlign.center),
    Expanded(child: RepaintBoundary(key: geoKey, child: LayoutBuilder(builder: (context, box) =>
      GestureDetector(behavior: HitTestBehavior.opaque,
        onPanStart: (d) => geoStart(d.localPosition), onPanUpdate: (d) => geoUpdate(d.localPosition),
        onPanEnd: (_) { start = null; last = null; action = ''; },
        child: CustomPaint(size: Size(box.maxWidth, box.maxHeight),
          painter: _Painter(shapes, selected)))))),
  ]));
  void finishGeometry() {
    if (shapes.isEmpty) return;
    final box = geoKey.currentContext?.findRenderObject() as RenderBox?;
    final size = box?.size ?? const Size(400, 260);
    final payload = jsonEncode({'canvas_width': size.width, 'canvas_height': size.height,
      'shapes': shapes.map((shape) => shape.toMap()).toList()});
    Navigator.pop(context, ExamToolResult(kind: 'geometry', content: payload));
  }
  Widget matrixView() {
    final matrixTable = Table(
      defaultColumnWidth: const IntrinsicColumnWidth(),
      children: List.generate(rowCount, (r) {
        return TableRow(
          children: List.generate(colCount, (col) {
            return Padding(
              padding: const EdgeInsets.all(3),
              child: SizedBox(
                width: 52,
                child: TextField(
                  controller: cells[r * colCount + col],
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.ltr,
                  decoration: const InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 8),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            );
          }),
        );
      }),
    );
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(children: [
          Expanded(child: TextField(
            controller: rows,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'الصفوف'),
          )),
          const SizedBox(width: 8),
          Expanded(child: TextField(
            controller: cols,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'الأعمدة'),
          )),
          FilledButton(onPressed: resizeMatrix, child: const Text('تطبيق')),
        ]),
        const SizedBox(height: 14),
        RepaintBoundary(
          key: matrixKey,
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.all(18),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('[', style: TextStyle(fontSize: 70, color: Colors.black)),
                Flexible(child: matrixTable),
                const Text(']', style: TextStyle(fontSize: 70, color: Colors.black)),
              ],
            ),
          ),
        ),
        const Text('تُدرج المصفوفة كعنصر مستقل؛ ويمكن تعديل قيم خلاياه لاحقاً.'),
      ],
    );
  }
}
class _Painter extends CustomPainter {
  _Painter(this.shapes, this.selected);
  final List<_Shape> shapes; final int? selected;
  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()..color = Colors.blueGrey.withValues(alpha: .14)..strokeWidth = .6;
    for (double x = 0; x < size.width; x += 24) { canvas.drawLine(Offset(x,0), Offset(x,size.height), grid); }
    for (double y = 0; y < size.height; y += 24) { canvas.drawLine(Offset(0,y), Offset(size.width,y), grid); }
    for (var i=0; i<shapes.length; i++) {
      final s=shapes[i], r=s.rect;
      final p=Paint()..color=Colors.black..style=PaintingStyle.stroke..strokeWidth=2.2;
      if (s.kind=='line') { canvas.drawLine(r.topLeft,r.bottomRight,p); }
      else if (s.kind=='circle') { canvas.drawOval(r,p); }
      else if (s.kind=='triangle') {
        final path=Path()..moveTo(r.center.dx,r.top)..lineTo(r.right,r.bottom)..lineTo(r.left,r.bottom)..close();
        canvas.drawPath(path,p);
      } else { canvas.drawRect(r,p); }
      if (i==selected) {
        canvas.drawRect(r.inflate(3), Paint()..color=Colors.blue..style=PaintingStyle.stroke..strokeWidth=1.4);
        canvas.drawCircle(r.bottomRight,6,Paint()..color=Colors.blue);
      }
    }
  }
  @override
  bool shouldRepaint(covariant _Painter old) => true;
}
