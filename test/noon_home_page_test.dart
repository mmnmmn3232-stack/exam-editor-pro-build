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

  testWidgets('Noon home shows artwork, blended canvas and the native navy card',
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

    expect(find.text('إنشاء امتحان جديد'), findsOneWidget);
    expect(find.text('ابدأ بتصميم ورقتك بكل سهولة'), findsOneWidget);
    expect(find.byIcon(Icons.fact_check_outlined), findsOneWidget);
    expect(find.byIcon(Icons.arrow_forward_rounded), findsOneWidget);

    // The remaining legacy home-screen sections stay intentionally absent.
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

  testWidgets('Noon card scales with compact and large screens', (tester) async {
    for (final size in <Size>[
      const Size(320, 640),
      const Size(800, 1280),
    ]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(const MaterialApp(home: NoonHomePage()));
      await tester.pumpAndSettle();

      final cardTitle = find.text('إنشاء امتحان جديد');
      expect(cardTitle, findsOneWidget);
      final card = tester.getRect(cardTitle);
      expect(card.center.dx, closeTo(size.width / 2, 2));
      expect(card.top, greaterThan(size.height * 0.35));
      expect(card.bottom, lessThan(size.height));

      expect(tester.takeException(), isNull);
    }
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
