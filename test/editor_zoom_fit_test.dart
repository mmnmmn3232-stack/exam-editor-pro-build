import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  Future<void> enterZoomMode(
    WidgetTester tester,
    ExamDocument document,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: ExamEditorPage(document: document)),
    );
    await tester.tap(find.byTooltip('تكبير'));
    await tester.pumpAndSettle();
    expect(find.byType(InteractiveViewer), findsOneWidget);
  }

  Future<void> selectPage(WidgetTester tester, int pageNumber) async {
    await tester.tap(find.text('الورقة $pageNumber'));
    await tester.pumpAndSettle();
  }

  SizedBox paperCanvas(WidgetTester tester) {
    final viewer = tester.widget<InteractiveViewer>(
      find.byType(InteractiveViewer),
    );
    return viewer.child! as SizedBox;
  }

  testWidgets(
    'zoom mode fits each active page size without a 1.0 scale cap',
    (tester) async {
      tester.view.physicalSize = const Size(1800, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const pages = [
        ExamPage(width: 595, height: 842),
        ExamPage(width: 842, height: 595),
        ExamPage(width: 700, height: 1000),
      ];
      final document = ExamDocument(
        id: 'zoom-page-sizes',
        title: 'Page sizes',
        subject: 'Test',
        createdAt: DateTime(2026, 1, 1),
        pages: pages,
      );

      await enterZoomMode(tester, document);

      for (var index = 0; index < pages.length; index++) {
        if (index > 0) await selectPage(tester, index + 1);
        final canvas = paperCanvas(tester);
        final page = pages[index];

        expect(
          canvas.width! / canvas.height!,
          closeTo(page.width / page.height, 1e-9),
        );
        expect(canvas.width, greaterThan(page.width));
        expect(canvas.height, greaterThan(page.height));
      }
    },
  );

  testWidgets(
    'switching pages recomputes the fitted canvas and camera translation',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 1400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final document = ExamDocument(
        id: 'zoom-page-switch',
        title: 'Page switch',
        subject: 'Test',
        createdAt: DateTime(2026, 1, 1),
        pages: const [
          ExamPage(width: 595, height: 842),
          ExamPage(width: 842, height: 595),
        ],
      );

      await enterZoomMode(tester, document);
      final firstCanvas = paperCanvas(tester);
      final firstWidth = firstCanvas.width!;
      final firstTranslation = tester
          .widget<InteractiveViewer>(find.byType(InteractiveViewer))
          .transformationController!
          .value
          .getTranslation()
          .x;

      await selectPage(tester, 2);
      final secondCanvas = paperCanvas(tester);
      final secondTranslation = tester
          .widget<InteractiveViewer>(find.byType(InteractiveViewer))
          .transformationController!
          .value
          .getTranslation()
          .x;

      expect(secondCanvas.width, isNot(firstWidth));
      expect(
        secondCanvas.width! / secondCanvas.height!,
        closeTo(842 / 595, 1e-9),
      );
      expect(secondTranslation, isNot(closeTo(firstTranslation, 0.01)));
    },
  );

  testWidgets(
    'Schema v1 default page keeps 595 by 842 geometry without mutation',
    (tester) async {
      tester.view.physicalSize = const Size(1600, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final page = ExamPage.fromMap(<String, dynamic>{});
      expect(page.width, 595);
      expect(page.height, 842);

      final document = ExamDocument(
        id: 'schema-v1-default-page',
        title: 'Legacy page',
        subject: 'Test',
        createdAt: DateTime(2026, 1, 1),
        pages: [page],
      );

      await enterZoomMode(tester, document);
      final canvas = paperCanvas(tester);

      expect(canvas.width! / canvas.height!, closeTo(595 / 842, 1e-9));
      expect(canvas.width, greaterThan(595));
      expect(canvas.height, greaterThan(842));
      expect(page.width, 595);
      expect(page.height, 842);
    },
  );
}
