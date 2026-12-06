// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/home/noon_home_page.dart';

void main() {
  const artworkPath = 'assets/images/noon_home_background_2.png';
  const artworkAspectRatio = 1094 / 1437;
  const cream = Color(0xFFF7EBDD);

  testWidgets('Noon home uses the new full-width artwork from the top edge',
      (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(const MaterialApp(home: NoonHomePage()));

    final artworkFinder = find.byWidgetPredicate(
      (widget) =>
          widget is Image &&
          widget.image is AssetImage &&
          (widget.image as AssetImage).assetName == artworkPath,
    );

    expect(artworkFinder, findsOneWidget);
    final artworkRect = tester.getRect(artworkFinder);
    expect(artworkRect.top, 0);
    expect(artworkRect.left, 0);
    expect(artworkRect.width, 412);
    expect(artworkRect.height, closeTo(412 / artworkAspectRatio, 0.1));

    expect(
      find.byWidgetPredicate(
        (widget) => widget is ColoredBox && widget.color == cream,
      ),
      findsOneWidget,
    );

    // The card is part of the static image: no Flutter card painter remains.
    expect(find.byType(CustomPaint), findsNothing);
    expect(find.text('إنشاء امتحان جديد'), findsNothing);
    expect(find.text('ابدأ بتصميم ورقتك بكل سهولة'), findsNothing);
    expect(find.byIcon(Icons.fact_check_outlined), findsNothing);
    expect(find.byIcon(Icons.arrow_forward_rounded), findsNothing);
    expect(tester.takeException(), isNull);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('New static artwork scales to compact and large screens',
      (tester) async {
    for (final size in <Size>[
      const Size(320, 640),
      const Size(800, 1280),
    ]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(const MaterialApp(home: NoonHomePage()));
      await tester.pumpAndSettle();

      final artworkFinder = find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName == artworkPath,
      );
      expect(artworkFinder, findsOneWidget);
      final rect = tester.getRect(artworkFinder);
      expect(rect.top, 0);
      expect(rect.width, size.width);
      expect(rect.height, closeTo(size.width / artworkAspectRatio, 0.1));
      expect(find.byType(CustomPaint), findsNothing);
      expect(tester.takeException(), isNull);
    }

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
