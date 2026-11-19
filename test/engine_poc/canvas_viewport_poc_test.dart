import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const double minZoom = 0.5;
const double maxZoom = 4.0;

double clampZoom(double zoom) => zoom.clamp(minZoom, maxZoom).toDouble();

ui.Offset viewportToPage(ui.Offset viewport, double zoom, ui.Offset pan) =>
    (viewport - pan) / zoom;

ui.Offset pageToViewport(ui.Offset page, double zoom, ui.Offset pan) =>
    page * zoom + pan;

/// Minimal scale-gesture prototype: pan and zoom live in viewport state.
/// No production editor or document model is modified.
class CanvasViewportPrototype extends StatefulWidget {
  const CanvasViewportPrototype({super.key});
  @override
  State<CanvasViewportPrototype> createState() => _CanvasViewportPrototypeState();
}

class _CanvasViewportPrototypeState extends State<CanvasViewportPrototype> {
  double zoom = 1;
  ui.Offset pan = ui.Offset.zero;
  double zoomAtGestureStart = 1;
  ui.Offset panAtGestureStart = ui.Offset.zero;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 300,
        height: 300,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onScaleStart: (_) {
            zoomAtGestureStart = zoom;
            panAtGestureStart = pan;
          },
          onScaleUpdate: (details) {
            setState(() {
              zoom = clampZoom(zoomAtGestureStart * details.scale);
              // focalPointDelta is incremental; accumulate it across updates.
              pan += details.focalPointDelta;
            });
          },
          child: Stack(children: [
            CustomPaint(
              size: const Size(300, 300),
              painter: _ViewportPainter(zoom, pan),
            ),
            Positioned(
              left: 4,
              top: 4,
              child: Text('zoom:${zoom.toStringAsFixed(2)};pan:${pan.dx.toStringAsFixed(0)},${pan.dy.toStringAsFixed(0)}'),
            ),
          ]),
        ),
      );
}

class _ViewportPainter extends CustomPainter {
  _ViewportPainter(this.zoom, this.pan);
  final double zoom;
  final ui.Offset pan;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(pan.dx, pan.dy);
    canvas.scale(zoom);
    canvas.drawRect(
      const ui.Rect.fromLTWH(20, 20, 120, 160),
      Paint()..color = Colors.blue.withOpacity(.12),
    );
    canvas.drawRect(
      const ui.Rect.fromLTWH(20, 20, 120, 160),
      Paint()
        ..color = Colors.blue
        ..style = PaintingStyle.stroke,
    );
    canvas.restore();
  }
  @override
  bool shouldRepaint(_ViewportPainter old) => old.zoom != zoom || old.pan != pan;
}

void main() {
  test('PoC-03: page/viewport mapping stays inverse after pan and zoom', () {
    const pagePoint = ui.Offset(86, 124);
    const zoom = 2.35;
    const pan = ui.Offset(-32, 47);
    expect(viewportToPage(pageToViewport(pagePoint, zoom, pan), zoom, pan).dx,
        closeTo(pagePoint.dx, 1e-9));
    expect(viewportToPage(pageToViewport(pagePoint, zoom, pan), zoom, pan).dy,
        closeTo(pagePoint.dy, 1e-9));
  });

  test('PoC-03: zoom clamps to supported viewport range', () {
    expect(clampZoom(0.1), minZoom);
    expect(clampZoom(9), maxZoom);
    expect(clampZoom(1.75), 1.75);
  });

  testWidgets('PoC-03: one-pointer drag pans viewport', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: Center(child: CanvasViewportPrototype())),
    ));
    final origin = tester.getTopLeft(find.byType(CanvasViewportPrototype));
    final gesture = await tester.startGesture(origin + const Offset(150, 150));
    await gesture.moveBy(const Offset(35, 22));
    await gesture.up();
    await tester.pump();
    expect(find.text('zoom:1.00;pan:35,22'), findsOneWidget);
  });

  testWidgets('PoC-03: two-pointer pinch changes zoom', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: Center(child: CanvasViewportPrototype())),
    ));
    final origin = tester.getTopLeft(find.byType(CanvasViewportPrototype));
    final first = await tester.startGesture(origin + const Offset(100, 100), pointer: 1);
    final second = await tester.startGesture(origin + const Offset(200, 100), pointer: 2);
    await tester.pump();
    await first.moveTo(origin + const Offset(70, 100));
    await second.moveTo(origin + const Offset(230, 100));
    await tester.pump();
    await first.up();
    await second.up();
    await tester.pump();
    expect(find.text('zoom:1.60;pan:0,0'), findsOneWidget);
  });
}
