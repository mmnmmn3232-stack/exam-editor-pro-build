import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter_test/flutter_test.dart';

abstract class GeometryPrimitive {
  const GeometryPrimitive();
  bool hitTest(ui.Offset point, {double tolerance = 5});
}

class GeometryLine extends GeometryPrimitive {
  const GeometryLine(this.start, this.end);
  final ui.Offset start;
  final ui.Offset end;

  double distanceToSegment(ui.Offset p) {
    final d = end - start;
    final lengthSquared = d.dx * d.dx + d.dy * d.dy;
    if (lengthSquared == 0) return (p - start).distance;
    final t = (((p - start).dx * d.dx + (p - start).dy * d.dy) /
            lengthSquared)
        .clamp(0.0, 1.0).toDouble();
    final closest = start + d * t;
    return (p - closest).distance;
  }

  @override
  bool hitTest(ui.Offset point, {double tolerance = 5}) =>
      distanceToSegment(point) <= tolerance;
}

class GeometryCircle extends GeometryPrimitive {
  const GeometryCircle(ui.Offset center, this.radius) : center = center, assert(radius >= 0);
  final ui.Offset center;
  final double radius;
  @override
  bool hitTest(ui.Offset point, {double tolerance = 5}) =>
      ((point - center).distance - radius).abs() <= tolerance;
}

class GeometryRect extends GeometryPrimitive {
  const GeometryRect(this.rect);
  final ui.Rect rect;
  @override
  bool hitTest(ui.Offset point, {double tolerance = 5}) =>
      rect.inflate(tolerance).contains(point);
}

class GeometryTriangle extends GeometryPrimitive {
  const GeometryTriangle(this.a, this.b, this.c);
  final ui.Offset a;
  final ui.Offset b;
  final ui.Offset c;

  double _cross(ui.Offset u, ui.Offset v) => u.dx * v.dy - u.dy * v.dx;

  @override
  bool hitTest(ui.Offset p, {double tolerance = 5}) {
    final v0 = c - a;
    final v1 = b - a;
    final v2 = p - a;
    final denom = _cross(v0, v1);
    if (denom.abs() < 1e-9) {
      return GeometryLine(a, b).hitTest(p, tolerance: tolerance) ||
          GeometryLine(b, c).hitTest(p, tolerance: tolerance) ||
          GeometryLine(c, a).hitTest(p, tolerance: tolerance);
    }
    final u = _cross(v2, v1) / denom;
    final v = _cross(v0, v2) / denom;
    final inside = u >= 0 && v >= 0 && u + v <= 1;
    if (inside) return true;
    return GeometryLine(a, b).hitTest(p, tolerance: tolerance) ||
        GeometryLine(b, c).hitTest(p, tolerance: tolerance) ||
        GeometryLine(c, a).hitTest(p, tolerance: tolerance);
  }
}



class GeometryAngle {
  const GeometryAngle(ui.Offset vertex, this.ray1, this.ray2)
      : vertex = vertex;
  final ui.Offset vertex;
  final ui.Offset ray1;
  final ui.Offset ray2;

  double get radians {
    final v1 = ray1 - vertex;
    final v2 = ray2 - vertex;
    final dot = v1.dx * v2.dx + v1.dy * v2.dy;
    final denom = v1.distance * v2.distance;
    if (denom == 0) return 0;
    return math.acos((dot / denom).clamp(-1.0, 1.0).toDouble());
  }

  double get degrees => radians * 180 / math.pi;

  bool hitTest(ui.Offset point, {double tolerance = 5}) =>
      GeometryLine(vertex, ray1).hitTest(point, tolerance: tolerance) ||
      GeometryLine(vertex, ray2).hitTest(point, tolerance: tolerance);
}


/// Arc sweep uses radians. Positive sweep follows Flutter screen coordinates
/// (positive Y downward); negative sweep traverses the opposite direction.
class GeometryArc extends GeometryPrimitive {
  const GeometryArc({required this.center, required this.radius, required this.startAngle, required this.sweepAngle})
      : assert(radius >= 0);
  final ui.Offset center;
  final double radius;
  final double startAngle;
  final double sweepAngle;

  bool _angleOnSweep(double angle) {
    if (sweepAngle.abs() >= 2 * math.pi) return true;
    double normalize(double value) => (value % (2 * math.pi) + 2 * math.pi) % (2 * math.pi);
    if (sweepAngle >= 0) return normalize(angle - startAngle) <= sweepAngle;
    return normalize(startAngle - angle) <= -sweepAngle;
  }

  ui.Offset get startPoint => center +
      ui.Offset(math.cos(startAngle), math.sin(startAngle)) * radius;

  ui.Offset get endPoint => center +
      ui.Offset(math.cos(startAngle + sweepAngle), math.sin(startAngle + sweepAngle)) * radius;

  double distanceToArc(ui.Offset point) {
    if (radius == 0) return (point - center).distance;
    final delta = point - center;
    final angle = math.atan2(delta.dy, delta.dx);
    if (_angleOnSweep(angle)) return (delta.distance - radius).abs();
    return math.min((point - startPoint).distance, (point - endPoint).distance);
  }

  @override
  bool hitTest(ui.Offset point, {double tolerance = 5}) =>
      distanceToArc(point) <= tolerance;
}

/// Immutable control-point collection; edits return a new value.
class GeometryControlPoints {
  GeometryControlPoints(Iterable<ui.Offset> points) : points = List.unmodifiable(points);
  final List<ui.Offset> points;


  GeometryControlPoints move(int index, ui.Offset next) {
    final updated = List<ui.Offset>.of(points);
    updated[index] = next; // Bounds are intentionally checked by List indexing.
    return GeometryControlPoints(updated);
  }
}

void main() {
  test('Geometry PoC: line hit-test uses segment distance and tolerance', () {
    const line = GeometryLine(ui.Offset(0, 0), ui.Offset(100, 0));
    expect(line.hitTest(const ui.Offset(50, 3), tolerance: 5), isTrue);
    expect(line.hitTest(const ui.Offset(50, 8), tolerance: 5), isFalse);
    expect(line.hitTest(const ui.Offset(110, 0), tolerance: 5), isFalse);
  });

  test('Geometry PoC: degenerate line remains hit-testable', () {
    const line = GeometryLine(ui.Offset(20, 20), ui.Offset(20, 20));
    expect(line.hitTest(const ui.Offset(23, 20), tolerance: 5), isTrue);
  });

  test('Geometry PoC: circle hit-test targets circumference tolerance', () {
    const circle = GeometryCircle(ui.Offset(50, 50), 20);
    expect(circle.hitTest(const ui.Offset(70, 50), tolerance: 2), isTrue);
    expect(circle.hitTest(const ui.Offset(50, 50), tolerance: 2), isFalse);
    expect(circle.hitTest(const ui.Offset(73, 50), tolerance: 2), isFalse);
  });

  test('Geometry PoC: rectangle selection tolerance includes border vicinity', () {
    const rect = GeometryRect(ui.Rect.fromLTWH(10, 10, 80, 40));
    expect(rect.hitTest(const ui.Offset(8, 20), tolerance: 3), isTrue);
    expect(rect.hitTest(const ui.Offset(5, 20), tolerance: 3), isFalse);
  });

  test('Geometry PoC: triangle contains interior and near-edge points', () {
    const triangle = GeometryTriangle(
      ui.Offset(0, 0),
      ui.Offset(100, 0),
      ui.Offset(50, 100),
    );
    expect(triangle.hitTest(const ui.Offset(50, 30)), isTrue);
    expect(triangle.hitTest(const ui.Offset(50, 99), tolerance: 2), isTrue);
    expect(triangle.hitTest(const ui.Offset(50, 110), tolerance: 2), isFalse);
  });


  test('Geometry PoC: arc hit-test respects positive sweep', () {
    const arc = GeometryArc(center: ui.Offset(0, 0), radius: 50, startAngle: 0, sweepAngle: math.pi / 2);
    expect(arc.hitTest(const ui.Offset(50, 0), tolerance: 1), isTrue);
    expect(arc.hitTest(const ui.Offset(0, 50), tolerance: 1), isTrue);
    expect(arc.hitTest(const ui.Offset(-50, 0), tolerance: 1), isFalse);
  });

  test('Geometry PoC: arc hit-test respects negative sweep', () {
    const arc = GeometryArc(center: ui.Offset(0, 0), radius: 50, startAngle: 0, sweepAngle: -math.pi / 2);
    expect(arc.hitTest(const ui.Offset(0, -50), tolerance: 1), isTrue);
    expect(arc.hitTest(const ui.Offset(0, 50), tolerance: 1), isFalse);
  });


  test('Geometry PoC: zero-sweep arc only selects its start point', () {
    const arc = GeometryArc(center: ui.Offset(0, 0), radius: 40, startAngle: 0, sweepAngle: 0);
    expect(arc.hitTest(const ui.Offset(40, 0), tolerance: 1), isTrue);
    expect(arc.hitTest(const ui.Offset(0, 40), tolerance: 1), isFalse);
  });

  test('Geometry PoC: full-circle arc accepts any circumference angle', () {
    const arc = GeometryArc(center: ui.Offset(0, 0), radius: 40, startAngle: 1, sweepAngle: 2 * math.pi);
    expect(arc.hitTest(const ui.Offset(-40, 0), tolerance: 1), isTrue);
  });

  test('Geometry PoC: immutable control-point edit preserves other points', () {
    const initial = [ui.Offset(0, 0), ui.Offset(10, 10), ui.Offset(20, 20)];
    final model = GeometryControlPoints(initial);
    final moved = model.move(1, const ui.Offset(15, 12));
    expect(model.points[1], const ui.Offset(10, 10));
    expect(moved.points[1], const ui.Offset(15, 12));
    expect(moved.points[0], initial[0]);
    expect(moved.points[2], initial[2]);
  });

  test('Geometry PoC: arc endpoint proximity is selectable outside angular sweep', () {
    const arc = GeometryArc(center: ui.Offset(0, 0), radius: 40, startAngle: 0, sweepAngle: math.pi / 2);
    expect(arc.hitTest(const ui.Offset(42, -2), tolerance: 3), isTrue);
    expect(arc.hitTest(const ui.Offset(43, -4), tolerance: 2), isFalse);
  });


  test('Geometry PoC: angle hit-test selects both rays', () {
    const angle = GeometryAngle(ui.Offset(0, 0), ui.Offset(50, 0), ui.Offset(0, 50));
    expect(angle.hitTest(const ui.Offset(20, 2), tolerance: 3), isTrue);
    expect(angle.hitTest(const ui.Offset(2, 20), tolerance: 3), isTrue);
    expect(angle.hitTest(const ui.Offset(20, 20), tolerance: 3), isFalse);
  });

  test('Geometry PoC: angle model computes 90 degrees', () {
    const angle = GeometryAngle(
      ui.Offset(0, 0),
      ui.Offset(100, 0),
      ui.Offset(0, 100),
    );
    expect(angle.degrees, closeTo(90, 1e-9));
  });

  test('Geometry PoC: triangle tolerance handles points just outside edges', () {
    const triangle = GeometryTriangle(ui.Offset(0, 0), ui.Offset(100, 0), ui.Offset(50, 100));
    expect(triangle.hitTest(const ui.Offset(50, 103), tolerance: 4), isTrue);
    expect(triangle.hitTest(const ui.Offset(50, 106), tolerance: 4), isFalse);
  });

  test('Geometry PoC: angle handles zero-length ray without NaN', () {
    const angle = GeometryAngle(ui.Offset(0, 0), ui.Offset(0, 0), ui.Offset(0, 10));
    expect(angle.degrees, 0);
  });

  test('Geometry PoC: zero-radius circle behaves as a point circumference', () {
    const circle = GeometryCircle(ui.Offset(10, 10), 0);
    expect(circle.hitTest(const ui.Offset(10, 10), tolerance: 1), isTrue);
    expect(circle.hitTest(const ui.Offset(12, 10), tolerance: 1), isFalse);
  });

  test('Geometry PoC: control point move rejects invalid index', () {
    final model = GeometryControlPoints(const [ui.Offset(1, 1)]);
    expect(() => model.move(2, const ui.Offset(2, 2)), throwsA(isA<RangeError>()));
  });

}
