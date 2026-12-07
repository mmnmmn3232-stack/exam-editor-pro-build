// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/home/noon_home_page.dart';

void main() {
  const artworkPath = 'assets/images/noon_home_background_2.png';
  const artworkAspectRatio = 1094 / 1437;

  testWidgets('Noon home shows the approved seven Phosphor navigation icons',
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

    expect(find.byKey(const ValueKey('noon-home-closing-phrase')), findsNothing);
    expect(find.text('بالعلم نرتقي .. وبالكتابة نبدع'), findsNothing);
    expect(
      find.byKey(const ValueKey('noon-home-dynamic-empty-space')),
      findsOneWidget,
    );

    for (var index = 1; index <= 4; index++) {
      expect(find.byKey(ValueKey('noon-home-blank-card-$index')), findsOneWidget);
    }

    expect(find.byType(Icon), findsNWidgets(7));
    expect(find.text('امتحاناتي'), findsOneWidget);
    expect(find.text('اختباراتي'), findsOneWidget);
    expect(find.text('رفع ملف PDF'), findsOneWidget);
    expect(find.text('الذكاء الاصطناعي'), findsOneWidget);
    expect(find.text('الإعدادات'), findsOneWidget);
    expect(find.text('تقديم الملاحظات والشكاوى'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('قوالب جاهزة'), findsNothing);
    expect(find.text('تقارير الأداء'), findsNothing);
    expect(find.text('المفضلة'), findsNothing);
    expect(find.text('إنشاء امتحان جديد'), findsNothing);
    expect(tester.takeException(), isNull);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('Four Noon cards stay within compact and large phone widths',
      (tester) async {
    for (final size in <Size>[
      const Size(320, 640),
      const Size(430, 932),
    ]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(const MaterialApp(home: NoonHomePage()));
      await tester.pumpAndSettle();

      final cards = <Rect>[
        for (var index = 1; index <= 4; index++)
          tester.getRect(find.byKey(ValueKey('noon-home-blank-card-$index'))),
      ];

      expect(cards, hasLength(4));
      for (final rect in cards) {
        expect(rect.left, greaterThanOrEqualTo(0));
        expect(rect.right, lessThanOrEqualTo(size.width));
        expect(rect.width, greaterThan(0));
        expect(rect.height, greaterThan(0));
      }

      expect(cards[0].top, cards[1].top);
      expect(cards[2].top, cards[3].top);
      expect(cards[2].top, greaterThan(cards[0].top));
      expect(tester.takeException(), isNull);
    }

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
