// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/home/noon_home_page.dart';

void main() {
  const artworkPath = 'assets/images/noon_home_background.png';
  const artworkAspectRatio = 1440 / 1083;
  const cream = Color(0xFFF7EBDD);

  Finder creamCanvasFinder() => find.byWidgetPredicate(
        (widget) => widget is ColoredBox && widget.color == cream,
      );

  Finder cardFinder() => find.byType(CustomPaint);

  testWidgets('Noon home shows artwork, blended canvas and artwork-only navy card',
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

    final artworkSize = tester.getSize(artworkFinder);
    expect(artworkSize.width, 412);
    expect(artworkSize.height, closeTo(412 / artworkAspectRatio, 0.1));
    expect(creamCanvasFinder(), findsOneWidget);
    expect(cardFinder(), findsOneWidget);

    // The card is intentionally artwork-only until its visual shape is approved.
    expect(find.text('إنشاء امتحان جديد'), findsNothing);
    expect(find.text('ابدأ بتصميم ورقتك بكل سهولة'), findsNothing);
    expect(find.byIcon(Icons.fact_check_outlined), findsNothing);
    expect(find.byIcon(Icons.arrow_forward_rounded), findsNothing);

    // Other home-screen sections remain intentionally absent.
    for (final oldLabel in <String>[
      'نُون',
      'امتحاناتي',
      'قوالب جاهزة',
      'تقارير الأداء',
      'المفضلة',
      'الرئيسية',
      'السجل',
      'المساعدة',
      'بالعلم نرتقي .. وبالكتابة نبدع',
    ]) {
      expect(find.text(oldLabel), findsNothing, reason: oldLabel);
    }
    expect(tester.takeException(), isNull);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('Noon artwork-only card scales with compact and large screens',
      (tester) async {
    for (final size in <Size>[
      const Size(320, 640),
      const Size(800, 1280),
    ]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(const MaterialApp(home: NoonHomePage()));
      await tester.pumpAndSettle();

      expect(cardFinder(), findsOneWidget);
      final card = tester.getRect(cardFinder());
      expect(card.center.dx, closeTo(size.width / 2, 2));
      expect(card.width, closeTo(size.width * (612 / 709), 0.1));
      expect(card.height, closeTo(card.width * (320 / 612), 0.1));
      expect(card.top, greaterThan(size.height * 0.35));
      expect(card.bottom, lessThan(size.height));

      expect(tester.takeException(), isNull);
    }
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
