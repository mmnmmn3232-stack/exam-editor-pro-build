// ignore_for_file: deprecated_member_use

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/canvas/canvas_viewport_controller.dart';
import 'package:professional_exam_editor/features/editor/canvas/page_canvas.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/widgets/exam_paper_template.dart';

void main() {
  testWidgets(
    'A4 exam page render remains identical across narrow, standard and wide viewports',
    (tester) async {
      final controller = CanvasViewportController();
      final pageBoundaryKey = GlobalKey();
      addTearDown(controller.dispose);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const viewports = <Size>[
        Size(320, 640),
        Size(393, 873),
        Size(800, 1100),
        Size(900, 1600),
      ];
      List<int>? referencePixels;

      for (final viewport in viewports) {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = viewport;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: PageCanvas(
                pageSize: const Size(595, 842),
                elements: const [],
                controller: controller,
                child: RepaintBoundary(
                  key: pageBoundaryKey,
                  child: ExamPaperTemplate(
                    settings: const ExamSheetSettings(),
                    subject: 'الرياضيات',
                    pageNumber: 2,
                    totalPages: 2,
                    page: const ExamPage(),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull,
            reason: 'No render/layout exception at viewport $viewport.');
        final expectedScale = math.min(
          (viewport.width - 48) / 595,
          (viewport.height - 48) / 842,
        ).clamp(controller.minScale, 1.0).toDouble();
        expect(controller.scale, closeTo(expectedScale, 0.0001),
            reason: 'The A4 page must be refitted for viewport $viewport.');
        expect(
          controller.translation.dx,
          closeTo((viewport.width - 595 * expectedScale) / 2, 0.001),
        );
        expect(
          controller.translation.dy,
          closeTo((viewport.height - 842 * expectedScale) / 2, 0.001),
        );

        final renderObject =
            pageBoundaryKey.currentContext!.findRenderObject();
        expect(renderObject, isA<RenderRepaintBoundary>());
        final boundary = renderObject! as RenderRepaintBoundary;
        expect(boundary.size, const Size(595, 842),
            reason: 'The page must retain canonical A4 logical dimensions.');

        final image = await boundary.toImage(pixelRatio: 0.25);
        final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
        image.dispose();
        expect(data, isNotNull);
        final pixels = data!.buffer.asUint8List(
          data.offsetInBytes,
          data.lengthInBytes,
        );
        expect(pixels.length, greaterThan(0));

        if (referencePixels == null) {
          referencePixels = List<int>.from(pixels);
        } else {
          expect(
            pixels,
            orderedEquals(referencePixels),
            reason: 'Viewport scaling must not alter the canonical A4 page artwork or foreground render.',
          );
        }

        // A deliberate zoom changes only the camera, never the canonical page.
        final zoomScale = (expectedScale * 1.5)
            .clamp(controller.minScale, 1.0)
            .toDouble();
        controller.setView(
          scale: zoomScale,
          translation: Offset(
            (viewport.width - 595 * zoomScale) / 2,
            (viewport.height - 842 * zoomScale) / 2,
          ),
        );
        await tester.pump();
        final zoomedImage = await boundary.toImage(pixelRatio: 0.25);
        final zoomedData = await zoomedImage.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        );
        zoomedImage.dispose();
        expect(zoomedData, isNotNull);
        final zoomedPixels = zoomedData!.buffer.asUint8List(
          zoomedData.offsetInBytes,
          zoomedData.lengthInBytes,
        );
        expect(
          zoomedPixels,
          orderedEquals(referencePixels),
          reason: 'Zoom must not alter the canonical A4 page artwork or foreground render.',
        );
      }
    },
  );
}
