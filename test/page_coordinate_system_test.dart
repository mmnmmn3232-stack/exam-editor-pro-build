import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/canvas/page_coordinate_system.dart';

void main() {
  const coordinates = PageCoordinateSystem(
    pageSize: ui.Size(PageCoordinateSystem.a4Width, PageCoordinateSystem.a4Height),
  );

  test('page to viewport and inverse preserve canonical page coordinates', () {
    const point = ui.Offset(72.25, 140.75);
    const translation = ui.Offset(34, -18);
    for (final scale in [0.35, 0.5, 0.75, 1.0, 1.5, 2.25, 4.0]) {
      final viewport = coordinates.pageToViewport(
        point, scale: scale, translation: translation,
      );
      final restored = coordinates.viewportToPage(
        viewport, scale: scale, translation: translation,
      );
      expect(restored.dx, closeTo(point.dx, 1e-9));
      expect(restored.dy, closeTo(point.dy, 1e-9));
    }
  });

  test('page rectangle maps using the same scale and translation', () {
    const rect = ui.Rect.fromLTWH(20, 30, 100, 50);
    final mapped = coordinates.pageRectToViewport(
      rect, scale: 2, translation: const ui.Offset(12, 40),
    );
    expect(mapped, const ui.Rect.fromLTWH(52, 100, 200, 100));
  });

  test('viewport delta converts to page delta without mutating page geometry', () {
    const pageRect = ui.Rect.fromLTWH(33, 44, 50, 40);
    final delta = coordinates.viewportDeltaToPage(
      const ui.Offset(30, 45), scale: 1.5,
    );
    expect(delta, const ui.Offset(20, 30));
    expect(pageRect, const ui.Rect.fromLTWH(33, 44, 50, 40));
  });

  test('invalid scale is rejected rather than corrupting coordinate conversion', () {
    expect(
      () => coordinates.viewportToPage(
        const ui.Offset(1, 1), scale: 0, translation: ui.Offset.zero,
      ),
      throwsArgumentError,
    );
  });
}
