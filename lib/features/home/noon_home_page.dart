import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

const _noonCream = Color(0xFFF7EBDD);
const _cardSurface = Color(0xFFF9EEE4);
const _cardBorder = Color(0xFFF0E2D2);
const _footerSurface = Color(0xFFFBF2E7);
const _noonGold = Color(0xFFA47C3E);
const _noonInk = Color(0xFF263B56);

class NoonHomePage extends StatelessWidget {
  const NoonHomePage({super.key, this.onAddNew, this.onUploadPdf, this.onSettings, this.onExams, this.onTests});

  final VoidCallback? onAddNew;
  final VoidCallback? onUploadPdf;
  final VoidCallback? onSettings;
  final VoidCallback? onExams;
  final VoidCallback? onTests;

  // Exact dimensions read from the PNG IHDR header: 1094 × 1437 pixels.
  static const double _artworkWidth = 1094;
  static const double _artworkHeight = 1437;
  static const double _artworkAspectRatio = _artworkWidth / _artworkHeight;

  static const _cardItems = <_NoonCardItem>[
    _NoonCardItem('امتحاناتي', 'إدارة ومراجعة امتحاناتك', PhosphorIconsLight.fileText, action: _NoonCardAction.exams),
    _NoonCardItem('اختباراتي', 'إدارة ومراجعة اختباراتك', PhosphorIconsLight.clipboardText, action: _NoonCardAction.tests),
    _NoonCardItem('رفع ملف PDF', 'استيراد ملفات PDF بسهولة', PhosphorIconsLight.fileArrowUp, action: _NoonCardAction.uploadPdf),
    _NoonCardItem('الذكاء الاصطناعي', 'أدوات ذكية قادمة لمساعدتك', PhosphorIconsLight.sparkle),
  ];

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: _footerSurface,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: _noonCream,
        bottomNavigationBar: SafeArea(
          top: false,
          child: Container(
            key: const ValueKey('noon-home-empty-bottom-bar'),
            height: 60,
            decoration: const BoxDecoration(
              color: _footerSurface,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(28),
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0x120B1822),
                  blurRadius: 10,
                  offset: Offset(0, -3),
                ),
              ],
            ),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                children: [
                  Expanded(
                    child: _NoonNavigationItem(
                      icon: PhosphorIconsLight.houseLine,
                      activeIcon: PhosphorIconsFill.house,
                      label: 'الرئيسية',
                      active: true,
                    ),
                  ),
                  Expanded(
                    child: _NoonNavigationItem(
                      icon: PhosphorIconsLight.chatCenteredText,
                      activeIcon: PhosphorIconsFill.chatCenteredText,
                      label: 'تقديم الملاحظات والشكاوى',
                    ),
                  ),
                  Expanded(
                    child: _NoonNavigationItem(
                      icon: PhosphorIconsLight.gearSix,
                      activeIcon: PhosphorIconsFill.gearSix,
                      label: 'الإعدادات',
                      onTap: onSettings,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final artworkHeight = constraints.maxWidth / _artworkAspectRatio;
            final horizontalPadding = constraints.maxWidth * 0.04;
            final gridWidth = constraints.maxWidth - (horizontalPadding * 2);
            final cardHeight = ((gridWidth - 10) / 2) / 1.72;
            final gridHeight = (cardHeight * 2) + 10;
            final emptySpaceHeight = math.max(
              0.0,
              constraints.maxHeight - artworkHeight - gridHeight,
            );

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: constraints.maxWidth,
                    height: artworkHeight,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/images/noon_home_background_2.png',
                          width: constraints.maxWidth,
                          height: artworkHeight,
                          fit: BoxFit.fill,
                          alignment: Alignment.topCenter,
                          filterQuality: FilterQuality.high,
                        ),
                        Positioned(
                          top: artworkHeight * 0.525,
                          left: 12,
                          right: 12,
                          child: Text(
                            'بالعلم نرتقي .. وبالكتابة نبدع',
                            key: const ValueKey('noon-home-brand-phrase'),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            style: const TextStyle(
                              color: _noonInk,
                              fontFamily: 'NotoKufiArabic',
                              fontSize: 19,
                              fontWeight: FontWeight.w600,
                              height: 1.35,
                            ),
                          ),
                        ),
                        Positioned(
                          top: artworkHeight * 0.785,
                          left: 12,
                          right: 12,
                          child: Text(
                            'إضافة جديد',
                            key: const ValueKey('noon-home-primary-title'),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontFamily: 'NotoKufiArabic',
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              height: 1.3,
                            ),
                          ),
                        ),
                        Positioned(
                          top: artworkHeight * 0.858,
                          left: 12,
                          right: 12,
                          child: Text(
                            'ابدأ تصميم ورقتك بسهولة',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Color(0xFFB8C2CF),
                              fontFamily: 'NotoKufiArabic',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              height: 1.3,
                            ),
                          ),
                        ),
                        Positioned(
                          top: artworkHeight * 0.918,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Material(
                              color: const Color(0xFFE8C77E),
                              shape: const CircleBorder(),
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: onAddNew,
                                child: const SizedBox(
                                  width: 36,
                                  height: 36,
                                  child: Center(
                                    child: Icon(
                                      PhosphorIconsLight.arrowRight,
                                      color: _noonInk,
                                      size: 23,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      0,
                      horizontalPadding,
                      0,
                    ),
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: GridView.count(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.72,
                        children: List<Widget>.generate(
                          _cardItems.length,
                          (index) => _NoonActionCard(
                            key: ValueKey('noon-home-blank-card-${index + 1}'),
                            item: _cardItems[index],
                            onTap: switch (_cardItems[index].action) {
                              _NoonCardAction.exams => onExams,
                              _NoonCardAction.tests => onTests,
                              _NoonCardAction.uploadPdf => onUploadPdf,
                              null => null,
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    key: const ValueKey('noon-home-dynamic-empty-space'),
                    height: emptySpaceHeight,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _NoonCardItem {
  final String label;
  final String description;
  final IconData icon;
  final _NoonCardAction? action;

  const _NoonCardItem(this.label, this.description, this.icon, {this.action});
}

enum _NoonCardAction { exams, tests, uploadPdf }

class _NoonActionCard extends StatelessWidget {
  final _NoonCardItem item;
  final VoidCallback? onTap;

  const _NoonActionCard({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _cardSurface,
      borderRadius: BorderRadius.circular(28),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28),
        child: Container(
      decoration: BoxDecoration(
        color: _cardSurface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: _cardBorder, width: 0.8),
        boxShadow: const [
          BoxShadow(
            color: Color(0x160B1822),
            blurRadius: 9,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(item.icon, color: _noonGold, size: 32),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Text(
              item.label,
              maxLines: 1,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: _noonInk,
                fontFamily: 'NotoKufiArabic',
                fontSize: 14,
                fontWeight: FontWeight.w700,
                height: 1.25,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              item.description,
              maxLines: 1,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFF756B60),
                fontFamily: 'NotoKufiArabic',
                fontSize: 9,
                fontWeight: FontWeight.w400,
                height: 1.25,
              ),
            ),
          ),
        ],
      ),
        ),
      ),
    );
  }
}

class _NoonNavigationItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool active;
  final VoidCallback? onTap;

  const _NoonNavigationItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.active = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(active ? activeIcon : icon,
            color: active ? _noonGold : const Color(0xFF8B8D91), size: 21),
        const SizedBox(height: 2),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              maxLines: 1,
              style: TextStyle(
                color: active ? _noonGold : const Color(0xFF8B8D91),
                fontFamily: 'NotoKufiArabic',
                fontSize: 9,
                fontWeight: FontWeight.w500,
                height: 1.2,
              ),
            ),
          ),
        ),
        if (active)
          Container(
            margin: const EdgeInsets.only(top: 3),
            width: 62,
            height: 2.5,
            decoration: BoxDecoration(
              color: _noonGold,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
      ],
        ),
      ),
    );
  }
}
