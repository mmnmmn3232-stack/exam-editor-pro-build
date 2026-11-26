// ignore_for_file: deprecated_member_use

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/canvas/canvas_viewport_controller.dart';
import 'package:professional_exam_editor/features/editor/canvas/page_canvas.dart';
import 'package:professional_exam_editor/features/editor/question_side_panels.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/widgets/exam_paper_template.dart';

void main() {
  testWidgets(
    'A4 exam page geometry and content remain stable across viewport sizes and zoom',
    (tester) async {
      final controller = CanvasViewportController();
      final pageBoundaryKey = GlobalKey();
      addTearDown(controller.dispose);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const questionIds = [
        'visual-q1', 'visual-q2', 'visual-q3',
        'visual-q4', 'visual-q5', 'visual-q6',
      ];
      final questions = List<ExamElement>.generate(
        6,
        (index) => ExamElement(
          id: 'visual-element-${index + 1}',
          type: 'question',
          x: 58,
          y: 265.5 + index * 72,
          width: 475,
          height: 60,
          content: 'نص السؤال ${index + 1}',
          questionGroupId: questionIds[index],
          sideLabelRight: 'السؤال ${index + 1}',
          sideLabelLeft: '${index + 1}',
        ),
      );
      final grades = <String, int?>{
        for (var i = 0; i < questionIds.length; i++) questionIds[i]: i + 1,
      };
      const viewports = <Size>[
        Size(320, 640),
        Size(393, 873),
        Size(800, 1100),
        Size(900, 1600),
      ];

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
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ExamPaperTemplate(
                        settings: const ExamSheetSettings(),
                        subject: 'الرياضيات',
                        pageNumber: 2,
                        totalPages: 2,
                        page: ExamPage(elements: questions),
                        questionOrdinals: const [7, 8, 9, 10, 11, 12],
                        questionIds: questionIds,
                        allQuestionIds: questionIds,
                        questionGradesById: grades,
                      ),
                      QuestionSidePanels(questions: questions),
                      for (var i = 0; i < questions.length; i++)
                        Positioned(
                          left: questions[i].x,
                          top: questions[i].y,
                          width: questions[i].width,
                          height: questions[i].height,
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Text(questions[i].content),
                          ),
                        ),
                    ],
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

        final grid = tester.widget<ExamPaperTemplate>(
          find.byType(ExamPaperTemplate),
        );
        expect(grid.questionIds, questionIds);
        expect(grid.allQuestionIds, questionIds);
        expect(grid.questionOrdinals, const [7, 8, 9, 10, 11, 12]);
        expect(grid.questionGradesById, grades);
        expect(find.text('نص السؤال 1'), findsOneWidget);
        expect(find.text('نص السؤال 6'), findsOneWidget);

        // Zoom changes only the viewport camera, not the A4 page's geometry.
        final zoomScale = (expectedScale * 1.5)
            .clamp(controller.minScale, 1.0)
            .toDouble();
        controller.setView(
          scale: zoomScale,
          translation: ui.Offset(
            (viewport.width - 595 * zoomScale) / 2,
            (viewport.height - 842 * zoomScale) / 2,
          ),
        );
        await tester.pump();
        expect(boundary.size, const Size(595, 842));
        expect(
          tester.widget<ExamPaperTemplate>(find.byType(ExamPaperTemplate))
              .questionIds,
          questionIds,
        );
        expect(tester.takeException(), isNull);
      }
    },
  );
}
