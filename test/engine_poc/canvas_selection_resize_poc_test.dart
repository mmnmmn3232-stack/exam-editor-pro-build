import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Isolated Canvas interaction prototype. Not production editor code.
class POCElement {
  POCElement(this.id, this.rect);
  final String id;
  ui.Rect rect;
}

ui.Rect clampRectToPage(ui.Rect rect, ui.Rect page) {
  final left = rect.left.clamp(page.left, page.right - rect.width).toDouble();
  final top = rect.top.clamp(page.top, page.bottom - rect.height).toDouble();
  return rect.shift(ui.Offset(left - rect.left, top - rect.top));
}

ui.Rect resizeFromBottomRight(ui.Rect original, ui.Offset delta,
    {double minSize = 20}) {
  return ui.Rect.fromLTWH(
    original.left,
    original.top,
    (original.width + delta.dx).clamp(minSize, 10000).toDouble(),
    (original.height + delta.dy).clamp(minSize, 10000).toDouble(),
  );
}

double snapValue(double value, double grid) =>
    (value / grid).roundToDouble() * grid;

class CanvasSelectionPrototype extends StatefulWidget {
  const CanvasSelectionPrototype({super.key});
  @override
  State<CanvasSelectionPrototype> createState() =>
      _CanvasSelectionPrototypeState();
}

class _CanvasSelectionPrototypeState extends State<CanvasSelectionPrototype> {
  final elements = [
    POCElement('A', const ui.Rect.fromLTWH(30, 30, 90, 80)),
    POCElement('B', const ui.Rect.fromLTWH(60, 60, 100, 90)),
    POCElement('C', const ui.Rect.fromLTWH(80, 75, 80, 70)),
  ];
  final selected = <String>{};
  String? active;

  void setMultiSelection() => setState(() {
        selected
          ..clear()
          ..addAll(['A', 'B']);
        active = 'B';
      });

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 240,
        height: 240,
        child: Stack(children: [
          CustomPaint(
            size: const Size(240, 240),
            painter: _SelectionPainter(elements, selected),
          ),
          Positioned(
            left: 4,
            top: 4,
            child: Text('selected:${(selected.toList()..sort())};active:$active'),
          ),
          Positioned(
            left: 4,
            top: 30,
            child: TextButton(
              onPressed: setMultiSelection,
              child: const Text('multi-select'),
            ),
          ),
        ]),
      );
}

class _SelectionPainter extends CustomPainter {
  _SelectionPainter(this.elements, Set<String> selected) : selected = Set.of(selected);
  final List<POCElement> elements;
  final Set<String> selected;
  @override
  void paint(Canvas canvas, Size size) {
    for (final e in elements) {
      canvas.drawRect(e.rect, Paint()..color = Colors.grey.withOpacity(.2));
      canvas.drawRect(
        e.rect,
        Paint()
          ..color = selected.contains(e.id) ? Colors.blue : Colors.black
          ..style = PaintingStyle.stroke,
      );
    }
  }
  @override
  bool shouldRepaint(_SelectionPainter old) =>
      old.elements != elements || old.selected != selected;
}

class _CanvasHitTestFixture {
  final elements = [
    POCElement('A', const ui.Rect.fromLTWH(30, 30, 90, 80)),
    POCElement('B', const ui.Rect.fromLTWH(60, 60, 100, 90)),
    POCElement('C', const ui.Rect.fromLTWH(80, 75, 80, 70)),
  ];
  String? hit(ui.Offset p) {
    for (final e in elements.reversed) {
      if (e.rect.contains(p)) return e.id;
    }
    return null;
  }
}

void main() {
  test('PoC-03: overlapping hit-test resolves topmost element (reverse Z)', () {
    final fixture = _CanvasHitTestFixture();
    expect(fixture.hit(const ui.Offset(90, 90)), 'C');
    expect(fixture.hit(const ui.Offset(65, 65)), 'B');
    expect(fixture.hit(const ui.Offset(35, 35)), 'A');
  });

  test('PoC-03: snapping helper rounds to nearest grid interval', () {
    expect(snapValue(13, 10), 10);
    expect(snapValue(16, 10), 20);
    expect(snapValue(-14, 10), -10);
  });

  test('PoC-03: resize delta changes dimensions without moving origin', () {
    const original = ui.Rect.fromLTWH(60, 60, 100, 90);
    final resized = resizeFromBottomRight(original, const ui.Offset(25, 15));
    expect(resized.left, original.left);
    expect(resized.top, original.top);
    expect(resized.width, 125);
    expect(resized.height, 105);
  });

  test('PoC-03: resize enforces minimum width and height', () {
    const original = ui.Rect.fromLTWH(10, 10, 50, 40);
    final resized = resizeFromBottomRight(original, const ui.Offset(-90, -90));
    expect(resized.width, 20);
    expect(resized.height, 20);
  });

  test('PoC-03: page bounds clamp preserves element dimensions', () {
    const page = ui.Rect.fromLTWH(0, 0, 240, 240);
    const original = ui.Rect.fromLTWH(220, 225, 50, 30);
    final bounded = clampRectToPage(original, page);
    expect(bounded.right, 240);
    expect(bounded.bottom, 240);
    expect(bounded.width, original.width);
    expect(bounded.height, original.height);
  });

  testWidgets('PoC-03: multi-select fixture reports two selected IDs',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: CanvasSelectionPrototype()),
    ));
    await tester.tap(find.text('multi-select'));
    await tester.pump();
    expect(find.text('selected:[A, B];active:B'), findsOneWidget);
  });
}
