import 'dart:ui' as ui;
import 'package:flutter_test/flutter_test.dart';

/// Isolated math helpers for Canvas PoC. Page coordinates are logical points.
/// Viewport coordinates are pixels after scale + translation.
ui.Offset pageToViewport(ui.Offset page, double zoom, ui.Offset pan) =>
    page * zoom + pan;

ui.Offset viewportToPage(ui.Offset viewport, double zoom, ui.Offset pan) =>
    (viewport - pan) / zoom;

ui.Rect pageRectToViewport(ui.Rect rect, double zoom, ui.Offset pan) =>
    ui.Rect.fromPoints(pageToViewport(rect.topLeft, zoom, pan),
        pageToViewport(rect.bottomRight, zoom, pan));

bool containsInclusive(ui.Rect rect, ui.Offset point) =>
    point.dx >= rect.left &&
    point.dx <= rect.right &&
    point.dy >= rect.top &&
    point.dy <= rect.bottom;

void main() {
  test('PoC-03: page-to-viewport and inverse mapping preserve point', () {
    const page = ui.Offset(72, 140);
    const zoom = 1.75;
    const pan = ui.Offset(34, -18);
    final viewport = pageToViewport(page, zoom, pan);
    final restored = viewportToPage(viewport, zoom, pan);
    expect(restored.dx, closeTo(page.dx, 1e-9));
    expect(restored.dy, closeTo(page.dy, 1e-9));
  });

  test('PoC-03: transformed selection bounds match zoom and pan', () {
    const rect = ui.Rect.fromLTWH(20, 30, 100, 50);
    const zoom = 2.0;
    const pan = ui.Offset(12, 40);
    final transformed = pageRectToViewport(rect, zoom, pan);
    expect(transformed.left, 52);
    expect(transformed.top, 100);
    expect(transformed.width, 200);
    expect(transformed.height, 100);
  });

  test('PoC-03: hit-test uses transformed bounds and inclusive edges', () {
    const rect = ui.Rect.fromLTWH(52, 100, 200, 100);
    expect(containsInclusive(rect, const ui.Offset(52, 100)), isTrue);
    expect(containsInclusive(rect, const ui.Offset(251.9, 199.9)), isTrue);
    expect(containsInclusive(rect, const ui.Offset(252, 200)), isTrue);
    expect(containsInclusive(rect, const ui.Offset(252.01, 200)), isFalse);
  });

  test('PoC-03: inverse mapping is stable across zoom levels', () {
    const page = ui.Offset(350, 480);
    const pan = ui.Offset(-45, 80);
    for (final zoom in [0.5, 0.75, 1.0, 1.5, 2.25, 4.0]) {
      final restored = viewportToPage(pageToViewport(page, zoom, pan), zoom, pan);
      expect(restored.dx, closeTo(page.dx, 1e-8));
      expect(restored.dy, closeTo(page.dy, 1e-8));
    }
  });
}
