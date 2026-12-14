import 'dart:ui' show Rect;
// ignore: deprecated_member_use
import 'package:flutter/widgets.dart' show AssetImage, Builder, Image, Size, ValueKey;
import 'package:material_ui/material_ui.dart' as modern;
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/home/noon_home_page.dart';

void main() {
  const lightArtworkPath = 'assets/images/noon_home_light.png';
  const darkArtworkPath = 'assets/images/noon_home_dark.png';
  const artworkAspectRatio = 1094 / 1437;

  testWidgets('Noon home displays the light artwork image',
      (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(const modern.MaterialApp(home: NoonHomePage()));

    final artworkFinder = find.byWidgetPredicate(
      (widget) => widget is Image && widget.image is AssetImage &&
          (widget.image as AssetImage).assetName == lightArtworkPath,
    );

    expect(artworkFinder, findsOneWidget);
    final artworkRect = tester.getRect(artworkFinder);
    expect(artworkRect.top, 0);
    expect(artworkRect.left, 0);
    expect(artworkRect.width, 412);
    expect(artworkRect.height, closeTo(412 / artworkAspectRatio, 0.1));

    expect(find.byKey(const ValueKey('noon-home-closing-phrase')), findsNothing);
    expect(find.text('بالعلم نرتقي .. وبالكتابة نبدع'), findsOneWidget);
    expect(find.text('كل امتحان يبدأ بفكرة'), findsNothing);
    expect(find.text('إضافة جديد'), findsOneWidget);
    expect(find.text('ابدأ تصميم ورقتك بسهولة'), findsOneWidget);
    for (var index = 1; index <= 4; index++) {
      expect(find.byKey(ValueKey('noon-home-blank-card-$index')), findsOneWidget);
    }

    expect(find.byType(modern.Icon), findsNWidgets(8));
    expect(find.text('امتحاناتي'), findsOneWidget);
    expect(find.text('اختباراتي'), findsOneWidget);
    expect(find.text('رفع ملف PDF'), findsOneWidget);
    expect(find.text('الذكاء الاصطناعي'), findsOneWidget);
    expect(find.text('الإعدادات'), findsOneWidget);
    expect(find.text('تقديم الملاحظات والشكاوى'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('إدارة ومراجعة امتحاناتك'), findsOneWidget);
    expect(find.text('إدارة ومراجعة اختباراتك'), findsOneWidget);
    expect(find.text('استيراد ملفات PDF بسهولة'), findsOneWidget);
    expect(find.text('أدوات ذكية قادمة لمساعدتك'), findsOneWidget);
    expect(find.text('قوالب جاهزة'), findsNothing);
    expect(find.text('تقارير الأداء'), findsNothing);
    expect(find.text('المفضلة'), findsNothing);
    expect(find.text('إنشاء امتحان جديد'), findsNothing);
    expect(tester.takeException(), isNull);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('Four cards float centered between artwork and bottom navigation on tall screens',
      (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(const modern.MaterialApp(home: NoonHomePage()));
    await tester.pumpAndSettle();

    final artwork = tester.getRect(find.byWidgetPredicate(
      (widget) => widget is Image && widget.image is AssetImage &&
          (widget.image as AssetImage).assetName == lightArtworkPath,
    ));
    final firstCard = tester.getRect(
      find.byKey(const ValueKey('noon-home-blank-card-1')),
    );
    final lastRowCard = tester.getRect(
      find.byKey(const ValueKey('noon-home-blank-card-3')),
    );
    final bottomNavigation = tester.getRect(
      find.byKey(const ValueKey('noon-home-empty-bottom-bar')),
    );

    final spaceAboveCards = firstCard.top - artwork.bottom;
    final spaceBelowCards = bottomNavigation.top - lastRowCard.bottom;
    expect(spaceAboveCards, greaterThan(0));
    expect(spaceBelowCards, greaterThan(0));
    expect(spaceAboveCards, closeTo(spaceBelowCards, 1.0));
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
      await tester.pumpWidget(const modern.MaterialApp(home: NoonHomePage()));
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
  testWidgets('home selects the dark artwork when the effective theme is dark', (tester) async {
    await tester.pumpWidget(modern.MaterialApp(
      theme: modern.ThemeData.light(),
      darkTheme: modern.ThemeData.dark(),
      themeMode: modern.ThemeMode.dark,
      home: const NoonHomePage(),
    ));
    await tester.pumpAndSettle();
    expect(find.byWidgetPredicate((widget) => widget is Image &&
      widget.image is AssetImage &&
      (widget.image as AssetImage).assetName == darkArtworkPath), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('home follows the effective Light, Dark, and System theme',
      (tester) async {
    final observedBrightness = <modern.Brightness>[];

    Future<void> pumpHome(modern.ThemeMode mode) async {
      await tester.pumpWidget(
        modern.MaterialApp(
          theme: modern.ThemeData.light(),
          darkTheme: modern.ThemeData.dark(),
          themeMode: mode,
          home: Builder(
            builder: (context) {
              observedBrightness.add(modern.Theme.of(context).brightness);
              return const NoonHomePage();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    tester.platformDispatcher.platformBrightnessTestValue =
        modern.Brightness.dark;
    await pumpHome(modern.ThemeMode.light);
    expect(observedBrightness.last, modern.Brightness.light);

    tester.platformDispatcher.platformBrightnessTestValue =
        modern.Brightness.light;
    await pumpHome(modern.ThemeMode.dark);
    expect(observedBrightness.last, modern.Brightness.dark);

    await pumpHome(modern.ThemeMode.system);
    expect(observedBrightness.last, modern.Brightness.light);

    tester.platformDispatcher.platformBrightnessTestValue =
        modern.Brightness.dark;
    await tester.pump();
    await tester.pumpAndSettle();
    expect(observedBrightness.last, modern.Brightness.dark);

    tester.platformDispatcher.clearPlatformBrightnessTestValue();
  });

}
