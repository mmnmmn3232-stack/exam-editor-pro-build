// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/home/noon_home_page.dart';

void main() {
  testWidgets('Noon home screen renders its approved brand and main sections', (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(const MaterialApp(home: NoonHomePage()));

    expect(find.text('نُون'), findsOneWidget);
    expect(find.text('كل امتحان يبدأ بفكرة.'), findsOneWidget);
    expect(find.text('إنشاء امتحان جديد'), findsOneWidget);
    expect(find.text('امتحاناتي'), findsOneWidget);
    expect(find.text('قوالب جاهزة'), findsOneWidget);
    expect(find.text('تقارير الأداء'), findsOneWidget);
    expect(find.text('المفضلة'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('السجل'), findsOneWidget);
    expect(find.text('المساعدة'), findsOneWidget);
    expect(find.text('بالعلم نرتقي .. وبالكتابة نبدع'), findsOneWidget);
    expect(tester.takeException(), isNull);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('Noon home screen adapts to compact phones and large screens', (tester) async {
    for (final size in <Size>[
      const Size(320, 640),
      const Size(800, 1280),
    ]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(const MaterialApp(home: NoonHomePage()));
      await tester.pumpAndSettle();
      expect(find.text('إنشاء امتحان جديد'), findsOneWidget);
      expect(find.text('امتحاناتي'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
