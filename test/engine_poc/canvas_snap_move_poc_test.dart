import 'dart:ui' as ui;
import 'package:flutter_test/flutter_test.dart';

double snapToGrid(double value, double grid) =>
    (value / grid).roundToDouble() * grid;

ui.Rect moveByPageDelta(ui.Rect original, ui.Offset delta,
    {bool snap = false, double grid = 10, ui.Rect? page}) {
  var left = original.left + delta.dx;
  var top = original.top + delta.dy;
  if (snap) {
    left = snapToGrid(left, grid);
    top = snapToGrid(top, grid);
  }
  final moved = ui.Rect.fromLTWH(left, top, original.width, original.height);
  if (page == null) return moved;
  final boundedLeft = left.clamp(page.left, page.right - original.width).toDouble();
  final boundedTop = top.clamp(page.top, page.bottom - original.height).toDouble();
  return moved.shift(ui.Offset(boundedLeft - left, boundedTop - top));
}

void main() {
  test('PoC-03: movement snaps final page coordinates to grid', () {
    const original = ui.Rect.fromLTWH(33, 44, 50, 40);
    final moved = moveByPageDelta(original, const ui.Offset(7, 13), snap: true);
    expect(moved.left, 40);
    expect(moved.top, 60);
    expect(moved.width, original.width);
    expect(moved.height, original.height);
  });

  test('PoC-03: snapping disabled preserves fractional movement', () {
    const original = ui.Rect.fromLTWH(33, 44, 50, 40);
    final moved = moveByPageDelta(original, const ui.Offset(7.5, 13.25));
    expect(moved.left, 40.5);
    expect(moved.top, 57.25);
  });

  test('PoC-03: snapped movement is clamped to page bounds', () {
    const page = ui.Rect.fromLTWH(0, 0, 240, 240);
    const original = ui.Rect.fromLTWH(210, 205, 50, 40);
    final moved = moveByPageDelta(original, const ui.Offset(17, 20),
        snap: true, grid: 10, page: page);
    expect(moved.right, 240);
    expect(moved.bottom, 240);
  });

  test('PoC-03: grid snapping handles negative values consistently', () {
    expect(snapToGrid(-14, 10), -10);
    expect(snapToGrid(-16, 10), -20);
  });
}
