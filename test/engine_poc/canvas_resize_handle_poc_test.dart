import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

ui.Rect resizeFromBottomRight(ui.Rect start, ui.Offset delta,
    {double minWidth = 20, double minHeight = 20, ui.Rect? page}) {
  var width = (start.width + delta.dx).clamp(minWidth, 10000).toDouble();
  var height = (start.height + delta.dy).clamp(minHeight, 10000).toDouble();
  if (page != null) {
    width = width.clamp(minWidth, page.right - start.left).toDouble();
    height = height.clamp(minHeight, page.bottom - start.top).toDouble();
  }
  return ui.Rect.fromLTWH(start.left, start.top, width, height);
}

/// Actual handle drag gesture prototype, isolated from production editor.
class CanvasResizeHandlePrototype extends StatefulWidget {
  const CanvasResizeHandlePrototype({super.key});
  @override
  State<CanvasResizeHandlePrototype> createState() =>
      _CanvasResizeHandlePrototypeState();
}

class _CanvasResizeHandlePrototypeState extends State<CanvasResizeHandlePrototype> {
  static const page = ui.Rect.fromLTWH(0, 0, 240, 240);
  ui.Rect element = const ui.Rect.fromLTWH(60, 60, 100, 90);
  ui.Offset? dragOrigin;
  ui.Rect? resizeOrigin;

  void onStart(DragStartDetails details) {
    dragOrigin = details.localPosition;
    resizeOrigin = element;
  }

  void onUpdate(DragUpdateDetails details) {
    if (dragOrigin == null || resizeOrigin == null) return;
    setState(() {
      element = resizeFromBottomRight(
        resizeOrigin!,
        details.localPosition - dragOrigin!,
        page: page,
      );
    });
  }

  void onEnd(DragEndDetails details) {
    dragOrigin = null;
    resizeOrigin = null;
  }

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 240,
        height: 240,
        child: Stack(children: [
          CustomPaint(
            size: const Size(240, 240),
            painter: _ResizePainter(element),
          ),
          Positioned(
            left: element.right - 7,
            top: element.bottom - 7,
            child: GestureDetector(
              key: const ValueKey('resize-handle'),
              onPanStart: onStart,
              onPanUpdate: onUpdate,
              onPanEnd: onEnd,
              child: const SizedBox(
                width: 14,
                height: 14,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    border: Border.fromBorderSide(BorderSide(color: Colors.white)),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 4,
            top: 4,
            child: Text('size:${element.width.toStringAsFixed(0)},${element.height.toStringAsFixed(0)};right:${element.right.toStringAsFixed(0)};bottom:${element.bottom.toStringAsFixed(0)}'),
          ),
        ]),
      );
}

class _ResizePainter extends CustomPainter {
  _ResizePainter(this.rect);
  final ui.Rect rect;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(rect, Paint()..color = Colors.blue.withOpacity(.12));
    final stroke = Paint()..color = Colors.blue;
    stroke.style = PaintingStyle.stroke;
    canvas.drawRect(rect, stroke);
  }
  @override
  bool shouldRepaint(_ResizePainter old) => old.rect != rect;
}

void main() {
  testWidgets('PoC-03: dragging resize handle changes width and height',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: CanvasResizeHandlePrototype()),
    ));
    final handle = find.byKey(const ValueKey('resize-handle'));
    final start = tester.getCenter(handle);
    final gesture = await tester.startGesture(start);
    await gesture.moveBy(const ui.Offset(30, 20));
    await tester.pump();
    await gesture.up();
    await tester.pump();
    expect(find.text('size:130,110;right:190;bottom:170'), findsOneWidget);
  });

  testWidgets('PoC-03: handle resize is constrained by page edges',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: CanvasResizeHandlePrototype()),
    ));
    final handle = find.byKey(const ValueKey('resize-handle'));
    final start = tester.getCenter(handle);
    final gesture = await tester.startGesture(start);
    await gesture.moveBy(const ui.Offset(100, 100));
    await tester.pump();
    await gesture.up();
    await tester.pump();
    expect(find.text('size:180,180;right:240;bottom:240'), findsOneWidget);
  });
}
