import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Widget-level Canvas prototype: one page-space rectangle, viewport scale/pan,
/// tap selection and drag. This is research code and is not product UI.
class CanvasGesturePrototype extends StatefulWidget {
  const CanvasGesturePrototype({super.key});
  @override
  State<CanvasGesturePrototype> createState() => _CanvasGesturePrototypeState();
}

class _CanvasGesturePrototypeState extends State<CanvasGesturePrototype> {
  static const zoom = 1.5;
  static const pan = Offset(20, 10);
  Rect element = const Rect.fromLTWH(40, 50, 80, 60);
  bool selected = false;
  Offset? dragStart;
  Offset dragDelta = Offset.zero;
  Offset pointerDelta = Offset.zero;
  Rect? elementAtDragStart;
  bool pointerDownCaptured = false;
  bool panStarted = false;
  bool panUpdated = false;

  Offset toPage(Offset viewport) => (viewport - pan) / zoom;
  bool hit(Offset viewport) => element.contains(toPage(viewport));

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (event) {
        // Preserve the original pointer-down point in page coordinates.
        final pagePosition = toPage(event.localPosition);
        dragStart = element.contains(pagePosition) ? pagePosition : null;
        pointerDownCaptured = dragStart != null;
        pointerDelta = Offset.zero;
      },
      onPointerMove: (event) {
        // Track movement before the pan recognizer wins the gesture arena.
        if (dragStart != null) pointerDelta += event.delta;
      },
      child: SizedBox(
        width: 300,
        height: 300,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (details) =>
              setState(() => selected = hit(details.localPosition)),
          onPanStart: (details) {
            if (dragStart != null) {
              panStarted = true;
              elementAtDragStart = element;
              // Flutter can consume the touch-slop movement to win the gesture
              // arena without emitting onPanUpdate. Listener captured those
              // pointer deltas before the recognizer won; convert them once.
              dragDelta = pointerDelta / zoom;
              setState(() {
                selected = true;
                element = elementAtDragStart!.shift(dragDelta);
              });
            } else {
              elementAtDragStart = null;
            }
          },
          onPanUpdate: (details) {
            if (dragStart == null || elementAtDragStart == null) return;
            // Add every subsequent incremental viewport delta in page units.
            panUpdated = true;
            dragDelta += details.delta / zoom;
            setState(() => element = elementAtDragStart!.shift(dragDelta));
          },
          onPanEnd: (_) {
            dragStart = null;
            dragDelta = Offset.zero;
            pointerDelta = Offset.zero;
            elementAtDragStart = null;
          },
          child: Stack(
            children: [
              CustomPaint(
                size: const Size(300, 300),
                painter: _PrototypePainter(
                  element: element,
                  zoom: zoom,
                  pan: pan,
                  selected: selected,
                ),
              ),
              Positioned(
                left: 4,
                top: 4,
                child: Text(
                  'selected:$selected;left:${element.left.toStringAsFixed(0)};top:${element.top.toStringAsFixed(0)};pointer:$pointerDownCaptured;pan:$panStarted;update:$panUpdated',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrototypePainter extends CustomPainter {
  const _PrototypePainter({
    required this.element,
    required this.zoom,
    required this.pan,
    required this.selected,
  });
  final Rect element;
  final double zoom;
  final Offset pan;
  final bool selected;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(pan.dx, pan.dy);
    canvas.scale(zoom);
    canvas.drawRect(
      const Rect.fromLTWH(0, 0, 160, 210),
      Paint()..color = Colors.white,
    );
    canvas.drawRect(
      element,
      Paint()
        ..color = Colors.blue.withOpacity(0.12)
        ..style = PaintingStyle.fill,
    );
    canvas.drawRect(
      element,
      Paint()
        ..color = selected ? Colors.blue : Colors.black54
        ..style = PaintingStyle.stroke
        ..strokeWidth = selected ? 2 / zoom : 1 / zoom,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_PrototypePainter oldDelegate) =>
      oldDelegate.element != element ||
      oldDelegate.zoom != zoom ||
      oldDelegate.pan != pan ||
      oldDelegate.selected != selected;
}

void main() {
  testWidgets('PoC-03: tap selects element after viewport inverse transform',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: Center(child: CanvasGesturePrototype())),
    ));
    // Page rect (40,50)-(120,110) becomes viewport (80,85)-(200,175).
    final origin = tester.getTopLeft(find.byType(CanvasGesturePrototype));
    await tester.tapAt(origin + const Offset(140, 130));
    await tester.pump();
    expect(find.textContaining('selected:true;left:40;top:50;'), findsOneWidget);
    expect(find.textContaining('pointer:true;'), findsOneWidget);
  });

  testWidgets('PoC-03: drag accumulates all movement in page coordinates',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: Center(child: CanvasGesturePrototype())),
    ));
    final origin = tester.getTopLeft(find.byType(CanvasGesturePrototype));
    final gesture = await tester.startGesture(origin + const Offset(140, 130));

    // The first movement crosses touch slop and starts the pan recognizer.
    // Its delta must be included even if Flutter emits no onPanUpdate for it.
    await gesture.moveBy(const Offset(30, 45));
    await tester.pump();
    var stateText = tester.widget<Text>(find.byType(Text)).data!;
    // ignore: avoid_print
    print('CANVAS_DRAG_AFTER_START: $stateText');
    expect(find.textContaining('selected:true;left:60;top:80;'), findsOneWidget,
        reason: 'Initial touch-slop movement must be applied: $stateText');
    expect(find.textContaining('pointer:true;'), findsOneWidget);
    expect(find.textContaining('pan:true;'), findsOneWidget);

    // A second movement must arrive through onPanUpdate and accumulate.
    await gesture.moveBy(const Offset(15, 15));
    await tester.pump();
    stateText = tester.widget<Text>(find.byType(Text)).data!;
    // ignore: avoid_print
    print('CANVAS_DRAG_AFTER_UPDATE: $stateText');
    // Total viewport delta (45,60) / zoom 1.5 = page delta (30,40).
    expect(find.textContaining('selected:true;left:70;top:90;'), findsOneWidget,
        reason: 'All drag deltas must be accumulated in page coordinates: $stateText');
    expect(find.textContaining('update:true'), findsOneWidget);

    await gesture.up();
    await tester.pump();
    expect(find.textContaining('selected:true;left:70;top:90;'), findsOneWidget);
  });
}
