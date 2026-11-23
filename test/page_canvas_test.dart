// ignore_for_file: deprecated_member_use

import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/canvas/canvas_viewport_controller.dart';
import 'package:professional_exam_editor/features/editor/canvas/page_canvas.dart';

Widget buildCanvas({
  required CanvasViewportController controller,
  required ValueChanged<String?> onSelection,
  required void Function(String, ui.Rect) onPreview,
  required void Function(String, ui.Rect) onCommit,
  String? selectedId,
  ui.Rect element = const ui.Rect.fromLTWH(20, 30, 80, 60),
}) {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: SizedBox(
          width: 300,
          height: 300,
          child: PageCanvas(
            pageSize: const ui.Size(200, 200),
            elements: [CanvasElementGeometry(id: 'text-1', rect: element)],
            selectedElementId: selectedId,
            controller: controller,
            fitToViewport: false,
            onSelectionChanged: onSelection,
            onTransformPreview: onPreview,
            onTransformCommit: onCommit,
            child: const ColoredBox(color: Colors.white),
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('tap selects the topmost element using page coordinates', (tester) async {
    final controller = CanvasViewportController();
    String? selected;
    await tester.pumpWidget(buildCanvas(
      controller: controller,
      onSelection: (id) => selected = id,
      onPreview: (_, __) {},
      onCommit: (_, __) {},
    ));

    final origin = tester.getTopLeft(find.byType(PageCanvas));
    await tester.tapAt(origin + const ui.Offset(40, 50));
    await tester.pump();

    expect(selected, 'text-1');
  });

  testWidgets('drag previews and commits movement in page units', (tester) async {
    final controller = CanvasViewportController();
    String? selected;
    ui.Rect? preview;
    ui.Rect? committed;
    await tester.pumpWidget(buildCanvas(
      controller: controller,
      selectedId: 'text-1',
      onSelection: (id) => selected = id,
      onPreview: (_, rect) => preview = rect,
      onCommit: (_, rect) => committed = rect,
    ));

    final origin = tester.getTopLeft(find.byType(PageCanvas));
    final gesture = await tester.startGesture(origin + const ui.Offset(50, 50));
    await gesture.moveBy(const ui.Offset(20, 10));
    await tester.pump();
    await gesture.moveBy(const ui.Offset(10, 10));
    await tester.pump();
    await gesture.up();
    await tester.pump();

    expect(selected, 'text-1');
    expect(preview, isNotNull);
    expect(committed, isNotNull);
    expect(committed!.left, closeTo(50, 1));
    expect(committed!.top, closeTo(50, 1));
  });

  testWidgets('bottom-right handle resizes while preserving top-left anchor', (tester) async {
    final controller = CanvasViewportController();
    ui.Rect? committed;
    await tester.pumpWidget(buildCanvas(
      controller: controller,
      selectedId: 'text-1',
      onSelection: (_) {},
      onPreview: (_, __) {},
      onCommit: (_, rect) => committed = rect,
    ));

    final origin = tester.getTopLeft(find.byType(PageCanvas));
    final gesture = await tester.startGesture(origin + const ui.Offset(100, 90));
    await gesture.moveBy(const ui.Offset(20, 15));
    await tester.pump();
    await gesture.up();
    await tester.pump();

    expect(committed, isNotNull);
    expect(committed!.left, 20);
    expect(committed!.top, 30);
    expect(committed!.width, closeTo(100, 1));
    expect(committed!.height, closeTo(75, 1));
  });

  testWidgets('empty-page drag pans only the viewport camera', (tester) async {
    final controller = CanvasViewportController();
    await tester.pumpWidget(buildCanvas(
      controller: controller,
      onSelection: (_) {},
      onPreview: (_, __) {},
      onCommit: (_, __) {},
    ));

    final origin = tester.getTopLeft(find.byType(PageCanvas));
    final gesture = await tester.startGesture(origin + const ui.Offset(180, 180));
    await gesture.moveBy(const ui.Offset(30, 20));
    await tester.pump();
    await gesture.up();
    await tester.pump();

    expect(controller.translation, const ui.Offset(30, 20));
  });

  testWidgets('move is clamped to the finite page without changing element size', (tester) async {
    final controller = CanvasViewportController();
    ui.Rect? committed;
    const original = ui.Rect.fromLTWH(150, 150, 40, 40);
    await tester.pumpWidget(buildCanvas(
      controller: controller,
      selectedId: 'text-1',
      onSelection: (_) {},
      onPreview: (_, __) {},
      onCommit: (_, rect) => committed = rect,
      element: original,
    ));

    final origin = tester.getTopLeft(find.byType(PageCanvas));
    final gesture = await tester.startGesture(origin + const ui.Offset(160, 160));
    await gesture.moveBy(const ui.Offset(100, 100));
    await tester.pump();
    await gesture.up();
    await tester.pump();

    expect(committed, isNotNull);
    expect(committed!.right, 200);
    expect(committed!.bottom, 200);
    expect(committed!.size, original.size);
  });

  testWidgets('resize is clamped to page edges and keeps its top-left anchor', (tester) async {
    final controller = CanvasViewportController();
    ui.Rect? committed;
    const original = ui.Rect.fromLTWH(100, 100, 80, 80);
    await tester.pumpWidget(buildCanvas(
      controller: controller,
      selectedId: 'text-1',
      onSelection: (_) {},
      onPreview: (_, __) {},
      onCommit: (_, rect) => committed = rect,
      element: original,
    ));

    final origin = tester.getTopLeft(find.byType(PageCanvas));
    final gesture = await tester.startGesture(origin + const ui.Offset(180, 180));
    await gesture.moveBy(const ui.Offset(100, 100));
    await tester.pump();
    await gesture.up();
    await tester.pump();

    expect(committed, isNotNull);
    expect(committed!.left, original.left);
    expect(committed!.top, original.top);
    expect(committed!.right, 200);
    expect(committed!.bottom, 200);
  });

  testWidgets('text-editing mode delegates taps to the child engine', (tester) async {
    var childTapped = false;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 300,
          height: 300,
          child: PageCanvas(
            pageSize: const ui.Size(200, 200),
            elements: const [],
            fitToViewport: false,
            interactionMode: CanvasInteractionMode.textEditing,
            child: GestureDetector(
              onTap: () => childTapped = true,
              child: const ColoredBox(color: Colors.white),
            ),
          ),
        ),
      ),
    ));

    await tester.tapAt(tester.getCenter(find.byType(PageCanvas)));
    await tester.pump();

    expect(childTapped, isTrue);
  });

  testWidgets('two-finger pinch changes camera without mutating element geometry', (tester) async {
    final controller = CanvasViewportController();
    final original = const ui.Rect.fromLTWH(20, 30, 80, 60);
    await tester.pumpWidget(buildCanvas(
      controller: controller,
      selectedId: null,
      onSelection: (_) {},
      onPreview: (_, __) {},
      onCommit: (_, __) {},
      element: original,
    ));

    const focal = ui.Offset(150, 100);
    final pageAnchor = controller.toPage(focal);
    final origin = tester.getTopLeft(find.byType(PageCanvas));
    final first = await tester.startGesture(origin + const ui.Offset(100, 100), pointer: 1);
    final second = await tester.startGesture(origin + const ui.Offset(200, 100), pointer: 2);
    await tester.pump();
    await first.moveTo(origin + const ui.Offset(70, 100));
    await second.moveTo(origin + const ui.Offset(230, 100));
    await tester.pump();

    expect(controller.scale, greaterThan(1));
    final focalAfter = controller.toViewport(pageAnchor);
    expect(focalAfter.dx, closeTo(focal.dx, 2));
    expect(focalAfter.dy, closeTo(focal.dy, 2));
    expect(original, const ui.Rect.fromLTWH(20, 30, 80, 60));

    await first.up();
    await second.up();
    await tester.pump();
  });
}
