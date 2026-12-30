import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/models/page_geometry.dart';
import 'package:professional_exam_editor/models/page_transform.dart';

void expectNear(double actual, double expected, {double abs = 1e-12}) {
  expect((actual - expected).abs(), lessThanOrEqualTo(abs + 1e-12 * expected.abs()));
}

void expectPagePointNear(PagePoint actual, PagePoint expected) {
  expectNear(actual.xNpp, expected.xNpp, abs: 1e-9);
  expectNear(actual.yNpp, expected.yNpp, abs: 1e-9);
}

void expectViewportPointNear(ViewportPoint actual, ViewportPoint expected,
    {double tolerance = 1e-8}) {
  expect((actual.x - expected.x).abs(), lessThanOrEqualTo(tolerance));
  expect((actual.y - expected.y).abs(), lessThanOrEqualTo(tolerance));
}

void main() {
  group('Viewport value types', () {
    test('ViewportSize validates positive finite dimensions and value semantics', () {
      final first = ViewportSize(800.25, 600.5);
      final same = ViewportSize(800.25, 600.5);
      expect(first, same);
      expect(first.hashCode, same.hashCode);
      expect(first, isNot(ViewportSize(600.5, 800.25)));
      expect(first.toString(), contains('800.25'));
      for (final invalid in <double>[
        0, -1, double.nan, double.infinity, double.negativeInfinity,
      ]) {
        expect(() => ViewportSize(invalid, 10), throwsArgumentError);
        expect(() => ViewportSize(10, invalid), throwsArgumentError);
      }
    });

    test('ViewportPoint accepts finite signed fractions and rejects non-finite values', () {
      final point = ViewportPoint(-1.25, 0);
      expect(point, ViewportPoint(-1.25, 0));
      expect(point.hashCode, ViewportPoint(-1.25, 0).hashCode);
      expect(point, isNot(ViewportPoint(0, -1.25)));
      expect(point.toString(), contains('-1.25'));
      for (final invalid in <double>[
        double.nan, double.infinity, double.negativeInfinity,
      ]) {
        expect(() => ViewportPoint(invalid, 0), throwsArgumentError);
        expect(() => ViewportPoint(0, invalid), throwsArgumentError);
      }
    });

    test('CameraState validates zoom endpoints, equality and derived scales', () {
      final minState = CameraState(fitScale: 1, zoomFactor: 1, tx: 0, ty: 0);
      final maxState = CameraState(fitScale: 1, zoomFactor: 4, tx: 0, ty: 0);
      expect(minState.effectiveScale, 1);
      expect(maxState.effectiveScale, 4);
      expect(minState, CameraState(fitScale: 1, zoomFactor: 1, tx: 0, ty: 0));
      expect(minState.hashCode,
          CameraState(fitScale: 1, zoomFactor: 1, tx: 0, ty: 0).hashCode);
      expect(minState, isNot(maxState));
      expect(minState.toString(), contains('fitScale: 1'));

      for (final invalidZoom in <double>[
        0.9999999999999999, 4.000000000000001, 0, -1,
        double.nan, double.infinity, double.negativeInfinity,
      ]) {
        expect(
          () => CameraState(
            fitScale: 1, zoomFactor: invalidZoom, tx: 0, ty: 0,
          ),
          throwsArgumentError,
        );
      }
      expect(
        () => CameraState(
          fitScale: double.maxFinite, zoomFactor: 4, tx: 0, ty: 0,
        ),
        throwsArgumentError,
      );
      expect(
        () => CameraState(fitScale: 1e-320, zoomFactor: 1, tx: 0, ty: 0),
        throwsArgumentError,
      );
      for (final invalidFitScale in <double>[
        0, -1, double.nan, double.infinity, double.negativeInfinity,
      ]) {
        expect(
          () => CameraState(
            fitScale: invalidFitScale, zoomFactor: 1, tx: 0, ty: 0,
          ),
          throwsArgumentError,
        );
      }
      for (final invalidTranslation in <double>[
        double.nan, double.infinity, double.negativeInfinity,
      ]) {
        expect(
          () => CameraState(
            fitScale: 1, zoomFactor: 1, tx: invalidTranslation, ty: 0,
          ),
          throwsArgumentError,
        );
        expect(
          () => CameraState(
            fitScale: 1, zoomFactor: 1, tx: 0, ty: invalidTranslation,
          ),
          throwsArgumentError,
        );
      }
      expect(
        CameraState(fitScale: 1, zoomFactor: 1, tx: -1, ty: 0),
        isA<CameraState>(),
      );
      expect(
        CameraState(fitScale: 1, zoomFactor: 1, tx: 0, ty: -1),
        isA<CameraState>(),
      );
    });
  });

  group('fitPageToViewport', () {
    test('fits portrait A4, landscape A4, and non-A4 pages', () {
      final portrait = fitPageToViewport(isoA4PageSizeNpp, ViewportSize(400, 700));
      final landscape = fitPageToViewport(
        PageSize(isoA4PageSizeNpp.heightNpp, isoA4PageSizeNpp.widthNpp),
        ViewportSize(900, 500),
      );
      final nonA4 = fitPageToViewport(
        PageSize(700.25, 900.75),
        ViewportSize(1600, 1800),
      );
      expect(portrait.fitScale, lessThan(1));
      expect(landscape.fitScale, lessThan(1));
      expect(nonA4.fitScale, greaterThan(1));
      expectNear(portrait.tx,
          (400 - portrait.fitScale * isoA4PageSizeNpp.widthNpp) / 2);
      expectNear(portrait.ty,
          (700 - portrait.fitScale * isoA4PageSizeNpp.heightNpp) / 2);
      expectNear(landscape.tx,
          (900 - landscape.fitScale * isoA4PageSizeNpp.heightNpp) / 2);
      expectNear(landscape.ty,
          (500 - landscape.fitScale * isoA4PageSizeNpp.widthNpp) / 2);
      expect(nonA4.tx, greaterThanOrEqualTo(0));
      expect(nonA4.ty, greaterThanOrEqualTo(0));
    });

    test('covers fit scale below, equal to, and above one without a cap', () {
      final below = fitPageToViewport(PageSize(200, 300), ViewportSize(100, 150));
      final equal = fitPageToViewport(PageSize(200, 300), ViewportSize(200, 300));
      final above = fitPageToViewport(PageSize(200, 300), ViewportSize(400, 600));
      expect(below.fitScale, 0.5);
      expect(equal.fitScale, 1);
      expect(above.fitScale, 2);
      expect(above.effectiveScale, 2);
      expectNear(above.tx, 0);
      expectNear(above.ty, 0);
    });

    test('rejects fit scale overflow and underflow', () {
      expect(
        () => fitPageToViewport(
          PageSize(double.maxFinite, 1), ViewportSize(1, 1),
        ),
        throwsArgumentError,
      );
      expect(
        () => fitPageToViewport(
          PageSize(1, double.maxFinite), ViewportSize(1e-320, 1),
        ),
        throwsArgumentError,
      );
    });
  });

  group('forward and inverse transforms', () {
    test('round trips fit-only fractional, negative and off-page points', () {
      final camera = fitPageToViewport(
        PageSize(595.275590551, 841.889763780),
        ViewportSize(412.5, 790.25),
      );
      for (final point in <PagePoint>[
        PagePoint(0, 0),
        PagePoint(123.456789, 456.789123),
        PagePoint(-25.125, 900.75),
        PagePoint(700.5, -12.875),
      ]) {
        expectPagePointNear(
          viewportToPage(pageToViewport(point, camera), camera),
          point,
        );
      }
    });

    test('round trips composite fit, zoom and pan transforms', () {
      final fit = fitPageToViewport(
        PageSize(700.25, 900.75), ViewportSize(800, 1000),
      );
      final zoomed = zoomAroundFocalPoint(fit, ViewportPoint(240.5, 380.25), 2.75);
      final camera = panCamera(zoomed, -37.125, 52.875);
      for (final point in <PagePoint>[
        PagePoint(0.125, -0.875),
        PagePoint(350.625, 450.375),
        PagePoint(-100.5, 1200.25),
      ]) {
        expectPagePointNear(
          viewportToPage(pageToViewport(point, camera), camera),
          point,
        );
      }
    });

    test('rejects non-finite projected and inverse coordinates', () {
      final overflowingCamera = CameraState(
        fitScale: 1, zoomFactor: 1, tx: double.maxFinite, ty: 0,
      );
      expect(
        () => pageToViewport(PagePoint(double.maxFinite, 0), overflowingCamera),
        throwsArgumentError,
      );
      final inverseOverflowCamera = CameraState(
        fitScale: 1, zoomFactor: 1, tx: -double.maxFinite, ty: 0,
      );
      expect(
        () => viewportToPage(
          ViewportPoint(double.maxFinite, 0), inverseOverflowCamera,
        ),
        throwsArgumentError,
      );
    });
  });

  group('zoomAroundFocalPoint', () {
    test('preserves center, off-center and near-corner focal points through zooms', () {
      final initial = CameraState(
        fitScale: 0.75, zoomFactor: 1, tx: 23.5, ty: -41.25,
      );
      for (final focal in <ViewportPoint>[
        ViewportPoint(400, 300),
        ViewportPoint(123.25, 456.75),
        ViewportPoint(0.0001, 599.9999),
      ]) {
        var camera = initial;
        final pagePointAtFocal = viewportToPage(focal, initial);
        for (final target in <double>[2.5, 4.0]) {
          camera = zoomAroundFocalPoint(camera, focal, target);
          expectViewportPointNear(pageToViewport(pagePointAtFocal, camera), focal);
        }
        for (final target in <double>[1.75, 1.0]) {
          camera = zoomAroundFocalPoint(camera, focal, target);
          expectViewportPointNear(pageToViewport(pagePointAtFocal, camera), focal);
        }
      }
    });

    test('same-level zoom is an exact no-op', () {
      final camera = CameraState(
        fitScale: 1.25, zoomFactor: 2.5, tx: -12.75, ty: 30.125,
      );
      final result = zoomAroundFocalPoint(camera, ViewportPoint(20, 40), 2.5);
      expect(identical(result, camera), isTrue);
    });

    test('rejects invalid target zoom without changing the prior camera', () {
      final camera = CameraState(
        fitScale: 0.75, zoomFactor: 2, tx: 12.5, ty: -9.25,
      );
      final before = camera;
      for (final invalid in <double>[
        0.9999999999999999, 4.000000000000001, 0, -1,
        double.nan, double.infinity, double.negativeInfinity,
      ]) {
        expect(
          () => zoomAroundFocalPoint(camera, ViewportPoint(10, 20), invalid),
          throwsArgumentError,
        );
        expect(camera, before);
      }
    });

    test('rejects overflow in focal translation and derived scale', () {
      final camera = CameraState(
        fitScale: 1, zoomFactor: 1, tx: -double.maxFinite, ty: 0,
      );
      expect(
        () => zoomAroundFocalPoint(
          camera, ViewportPoint(double.maxFinite, 0), 2,
        ),
        throwsArgumentError,
      );
      final scaleNearLimit = CameraState(
        fitScale: double.maxFinite / 2, zoomFactor: 1, tx: 0, ty: 0,
      );
      expect(
        () => zoomAroundFocalPoint(
          scaleNearLimit, ViewportPoint(0, 0), 4,
        ),
        throwsArgumentError,
      );
    });
  });

  group('panCamera', () {
    test('applies positive and negative fractional deltas accurately', () {
      final camera = CameraState(
        fitScale: 0.5, zoomFactor: 2, tx: 10.25, ty: -20.5,
      );
      final point = PagePoint(100.125, -30.75);
      final before = pageToViewport(point, camera);
      final panned = panCamera(camera, 12.375, -8.625);
      final after = pageToViewport(point, panned);
      expectNear(after.x - before.x, 12.375);
      expectNear(after.y - before.y, -8.625);
      expect(panned.tx, camera.tx + 12.375);
      expect(panned.ty, camera.ty - 8.625);
    });

    test('does not mutate page geometry values', () {
      final size = PageSize(595.25, 842.75);
      final point = PagePoint(-10.5, 20.25);
      final rect = PageRect(-2.5, 3.75, 40.125, 50.625);
      final panned = panCamera(
        CameraState(fitScale: 1, zoomFactor: 1, tx: 0, ty: 0),
        5.5, -7.25,
      );
      expect(panned.tx, 5.5);
      expect(panned.ty, -7.25);
      expect(size, PageSize(595.25, 842.75));
      expect(point, PagePoint(-10.5, 20.25));
      expect(rect, PageRect(-2.5, 3.75, 40.125, 50.625));
    });

    test('rejects invalid deltas and translation overflow', () {
      final camera = CameraState(
        fitScale: 1, zoomFactor: 1, tx: double.maxFinite, ty: 0,
      );
      for (final invalid in <double>[
        double.nan, double.infinity, double.negativeInfinity,
      ]) {
        expect(() => panCamera(camera, invalid, 0), throwsArgumentError);
        expect(() => panCamera(camera, 0, invalid), throwsArgumentError);
      }
      expect(() => panCamera(camera, double.maxFinite, 0), throwsArgumentError);
      expect(camera.tx, double.maxFinite);
    });
  });

  group('composition order', () {
    test('staged fit, focal zooms and pan match independently composed state', () {
      final page = PageSize(595.25, 842.75);
      final viewport = ViewportSize(420.5, 760.25);
      final f0 = ViewportPoint(180.25, 250.75);
      final f = ViewportPoint(320.125, 500.625);
      final initial = fitPageToViewport(page, viewport);
      final firstZoom = zoomAroundFocalPoint(initial, f0, 2.25);
      final secondZoom = zoomAroundFocalPoint(firstZoom, f, 3.5);
      final staged = panCamera(secondZoom, -18.75, 29.125);

      final k1 = 2.25 / 1.0;
      final tx1 = f0.x + k1 * (initial.tx - f0.x);
      final ty1 = f0.y + k1 * (initial.ty - f0.y);
      final k2 = 3.5 / 2.25;
      final expectedTx = f.x + k2 * (tx1 - f.x) - 18.75;
      final expectedTy = f.y + k2 * (ty1 - f.y) + 29.125;
      final composed = CameraState(
        fitScale: initial.fitScale,
        zoomFactor: 3.5,
        tx: expectedTx,
        ty: expectedTy,
      );

      for (final point in <PagePoint>[
        PagePoint(0, 0),
        PagePoint(123.5, 456.75),
        PagePoint(-20.25, 900.5),
      ]) {
        expectViewportPointNear(
          pageToViewport(point, staged),
          pageToViewport(point, composed),
        );
        expectPagePointNear(
          viewportToPage(pageToViewport(point, staged), staged),
          viewportToPage(pageToViewport(point, composed), composed),
        );
      }
    });
  });

  group('Stage 1 gap coverage', () {
    test('geometry value types distinguish swapped or changed values', () {
      expect(PageSize(595, 842), isNot(PageSize(842, 595)));
      expect(PagePoint(1, 2), isNot(PagePoint(2, 1)));
      expect(PageRect(1, 2, 3, 4), isNot(PageRect(1, 2, 4, 3)));
    });

    test('containment rejects bottom partial and infinite overflow', () {
      final page = PageSize(100, 200);
      expect(isPageRectWithinPage(PageRect(10, 199, 2, 2), page), isFalse);
      final hugePage = PageSize(double.maxFinite, double.maxFinite);
      expect(
        isPageRectWithinPage(
          PageRect(0, double.maxFinite, 1, double.maxFinite), hugePage,
        ),
        isFalse,
      );
    });

    test('A4 reference agrees with exact inch conversion within 1e-9 NPP', () {
      expectNear(
        isoA4PageSizeNpp.widthNpp,
        210.0 * nppPerInch / 25.4,
        abs: 1e-9,
      );
      expectNear(
        isoA4PageSizeNpp.heightNpp,
        297.0 * nppPerInch / 25.4,
        abs: 1e-9,
      );
    });

    test('Schema v1 preserves font size, imported PDF flag and distinct page sizes', () {
      final original = ExamDocument(
        id: 'g02-stage-2-schema-v1',
        title: 'Schema v1 multi-page',
        subject: 'Geometry',
        createdAt: DateTime.utc(2026, 12, 30),
        pages: const [
          ExamPage(
            width: 595.275590551,
            height: 842.125,
            isImportedPdf: true,
            elements: [
              ExamElement(
                id: 'first', type: 'text',
                x: -12.375, y: 24.625, width: 301.875, height: 45.125,
                fontSize: 17.375,
              ),
            ],
          ),
          ExamPage(
            width: 700.25, height: 900.75,
            elements: [
              ExamElement(
                id: 'second', type: 'text',
                x: 1.125, y: 2.25, width: 30.5, height: 40.75,
                fontSize: 12.625,
              ),
            ],
          ),
        ],
      );

      final restored = ExamDocument.fromMap(original.toMap());
      expect(restored.schemaVersion, 1);
      expect(restored.pages, hasLength(2));
      expect(restored.pages[0].width, 595.275590551);
      expect(restored.pages[0].height, 842.125);
      expect(restored.pages[0].isImportedPdf, isTrue);
      expect(restored.pages[0].elements.single.fontSize, 17.375);
      expect(restored.pages[1].width, 700.25);
      expect(restored.pages[1].height, 900.75);
      expect(restored.pages[1].isImportedPdf, isFalse);
      expect(restored.pages[1].elements.single.fontSize, 12.625);
    });
  });
}
