import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/canvas/canvas_viewport_controller.dart';

void main() {
  test('zoom around focal point preserves the page point beneath the fingers', () {
    final controller = CanvasViewportController(
      initialScale: 1,
      initialTranslation: const ui.Offset(20, 30),
    );
    const focal = ui.Offset(140, 180);
    final pageAnchorBefore = controller.toPage(focal);

    controller.zoomAt(focal, 2.5);

    final focalAfter = controller.toViewport(pageAnchorBefore);
    expect(focalAfter.dx, closeTo(focal.dx, 1e-9));
    expect(focalAfter.dy, closeTo(focal.dy, 1e-9));
  });

  test('pan changes camera translation but not canonical page coordinates', () {
    final controller = CanvasViewportController(
      initialScale: 1.5,
      initialTranslation: const ui.Offset(10, 15),
    );
    const pagePoint = ui.Offset(80, 120);
    final before = controller.toPage(controller.toViewport(pagePoint));

    controller.panBy(const ui.Offset(35, 22));

    final after = controller.toPage(controller.toViewport(pagePoint));
    expect(after, before);
    expect(controller.translation, const ui.Offset(45, 37));
  });

  test('scale is clamped to the declared supported range', () {
    final controller = CanvasViewportController(minScale: 0.5, maxScale: 4);
    controller.zoomAt(const ui.Offset(10, 10), 0.1);
    expect(controller.scale, 0.5);
    controller.zoomAt(const ui.Offset(10, 10), 9);
    expect(controller.scale, 4);
  });

  test('gesture zoom follows a moving focal point without changing page data', () {
    final controller = CanvasViewportController(
      initialScale: 1,
      initialTranslation: const ui.Offset(10, 20),
    );
    const startFocal = ui.Offset(100, 120);
    const pageAnchor = ui.Offset(90, 100);
    final startTranslation = controller.translation;
    controller.updateFocalZoom(
      startScale: 1,
      startTranslation: startTranslation,
      startFocalPoint: startFocal,
      currentFocalPoint: const ui.Offset(130, 150),
      gestureScale: 2,
    );
    final expected = ui.Offset(130, 150);
    final actual = controller.toViewport(pageAnchor);
    expect(actual.dx, closeTo(expected.dx, 1e-9));
    expect(actual.dy, closeTo(expected.dy, 1e-9));
  });
}
