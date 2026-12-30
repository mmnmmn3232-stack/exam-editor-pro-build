import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  for (final width in [320.0, 360.0]) {
    testWidgets(
      'persistent page toolbar fits ${width.toInt()}dp with unsaved marker',
      (tester) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
          tester.view.resetViewPadding();
          tester.view.resetPadding();
        });

        final document = ExamDocument(
          id: 'toolbar-layout-${width.toInt()}',
          title: 'اختبار شريط الأدوات',
          subject: 'الرياضيات',
          createdAt: DateTime(2026, 1, 1),
        );

        await tester.pumpWidget(MaterialApp(
          home: ExamEditorPage(document: document),
        ));
        await tester.pump();

        final toolbar = find.byKey(const ValueKey('exam-page-toolbar'));
        expect(toolbar, findsOneWidget);
        expect(tester.getSize(toolbar).height, 48);

        final toolbarIcons = tester.widgetList<Icon>(
          find.descendant(of: toolbar, matching: find.byType(Icon)),
        ).map((icon) => icon.icon).toList();
        expect(toolbarIcons, [
          Icons.undo,
          Icons.redo,
          Icons.note_add_outlined,
          Icons.delete_outline,
        ]);
        expect(
          find.descendant(of: toolbar, matching: find.byIcon(Icons.add)),
          findsNothing,
        );

        final buttons = find.descendant(
          of: toolbar,
          matching: find.byType(IconButton),
        );
        expect(buttons, findsNWidgets(4));
        final rects = buttons.evaluate()
            .map((element) => tester.getRect(find.byWidget(element.widget)))
            .toList();
        expect(rects.map((rect) => rect.width), everyElement(44.0));
        expect(rects.map((rect) => rect.height), everyElement(48.0));
        expect(rects.map((rect) => rect.top).toSet(), hasLength(1));
        for (var index = 1; index < rects.length; index++) {
          expect(rects[index - 1].left, lessThan(rects[index].left));
        }

        final bottomToolbar = find.byKey(
          const ValueKey('exam-bottom-toolbar'),
        );
        expect(bottomToolbar, findsOneWidget);
        expect(
          find.descendant(of: bottomToolbar, matching: find.byIcon(Icons.undo)),
          findsNothing,
        );
        expect(
          find.descendant(of: bottomToolbar, matching: find.byIcon(Icons.redo)),
          findsNothing,
        );

        // Adding a page marks the document dirty synchronously before the
        // asynchronous persistence attempt, exposing the reserved status slot.
        await tester.tap(find.descendant(
          of: toolbar,
          matching: find.byIcon(Icons.note_add_outlined),
        ));
        await tester.pump();
        expect(find.text('غير محفوظ'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('disabled history controls retain long-press tooltips', (tester) async {
    tester.view.physicalSize = const Size(360, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.view.resetViewPadding();
      tester.view.resetPadding();
    });

    await tester.pumpWidget(MaterialApp(
      home: ExamEditorPage(
        document: ExamDocument(
          id: 'toolbar-tooltip',
          title: 'اختبار',
          subject: 'الرياضيات',
          createdAt: DateTime(2026, 1, 1),
        ),
      ),
    ));

    final toolbar = find.byKey(const ValueKey('exam-page-toolbar'));
    final undo = find.descendant(of: toolbar, matching: find.byIcon(Icons.undo));
    await tester.longPress(undo);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('تراجع'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
