import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../settings/settings_page.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

const _noonCream = Color(0xFFF7EBDD);
const _cardSurface = Color(0xFFF9EEE4);
const _cardBorder = Color(0xFFF0E2D2);
const _footerSurface = Color(0xFFFBF2E7);
const _noonGold = Color(0xFFA47C3E);
const _noonInk = Color(0xFF263B56);

class NoonHomePage extends StatelessWidget {
  const NoonHomePage({super.key, this.onAddNew, this.onUploadPdf, this.onSettings, this.onHome, this.onExams, this.onTests, this.showSettings = false});

  final VoidCallback? onAddNew;
  final VoidCallback? onUploadPdf;
  final VoidCallback? onSettings;
  final VoidCallback? onHome;
  final bool showSettings;
  final VoidCallback? onExams;
  final VoidCallback? onTests;

  // Preserve the existing hero-area proportions during the image-free diagnostic.
  static const double _heroWidth = 1094;
  static const double _heroHeight = 1437;
  static const double _heroAspectRatio = _heroWidth / _heroHeight;

  static const _cardItems = <_NoonCardItem>[
    _NoonCardItem('امتحاناتي', 'إدارة ومراجعة امتحاناتك', PhosphorIconsLight.fileText, action: _NoonCardAction.exams),
    _NoonCardItem('اختباراتي', 'إدارة ومراجعة اختباراتك', PhosphorIconsLight.clipboardText, action: _NoonCardAction.tests),
    _NoonCardItem('رفع ملف PDF', 'استيراد ملفات PDF بسهولة', PhosphorIconsLight.fileArrowUp, action: _NoonCardAction.uploadPdf),
    _NoonCardItem('الذكاء الاصطناعي', 'أدوات ذكية قادمة لمساعدتك', PhosphorIconsLight.sparkle),
  ];

  @override
  Widget build(BuildContext context) {
    // Read the effective theme selected by the app root. This keeps the
    // home artwork and surfaces aligned with every inherited theme update.
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pageBackground = isDark ? const Color(0xFF07182B) : _noonCream;
    final cardSurface = isDark ? const Color(0xFF1D2A3B) : _cardSurface;
    final cardBorder = isDark ? const Color(0xFF34465C) : _cardBorder;
    final footerSurface = isDark ? const Color(0xFF172436) : _footerSurface;
    final accentColor = isDark ? const Color(0xFFD6B16B) : _noonGold;
    final inkColor = isDark ? const Color(0xFFE8EEF6) : _noonInk;
    final descriptionColor = isDark ? const Color(0xFFD0D9E5) : const Color(0xFF756B60);

return FutureBuilder<Color>(
      future: Future<Color>.value(pageBackground),
      builder: (context, artworkColorSnapshot) {
        final resolvedPageBackground = artworkColorSnapshot.data ?? pageBackground;
        return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: footerSurface,
        systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: resolvedPageBackground,
        bottomNavigationBar: SafeArea(
          top: false,
          child: Container(
            key: const ValueKey('noon-home-empty-bottom-bar'),
            height: 60,
            decoration: BoxDecoration(
              color: footerSurface,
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
                      accentColor: accentColor,
                      activeIcon: PhosphorIconsFill.house,
                      label: 'الرئيسية',
                      active: !showSettings,
                      onTap: onHome,
                    ),
                  ),
                  Expanded(
                    child: _NoonNavigationItem(
                      icon: PhosphorIconsLight.chatCenteredText,
                      accentColor: accentColor,
                      activeIcon: PhosphorIconsFill.chatCenteredText,
                      label: 'تقديم الملاحظات والشكاوى',
                    ),
                  ),
                  Expanded(
                    child: _NoonNavigationItem(
                      icon: PhosphorIconsLight.gearSix,
                      accentColor: accentColor,
                      activeIcon: PhosphorIconsFill.gearSix,
                      label: 'الإعدادات',
                      active: showSettings,
                      onTap: onSettings,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        body: Stack(
          fit: StackFit.expand,
          children: [
            Offstage(
              offstage: showSettings,
              child: LayoutBuilder(
          builder: (context, constraints) {
            final artworkHeight = constraints.maxWidth / _heroAspectRatio;
            final horizontalPadding = constraints.maxWidth * 0.04;
            final gridWidth = constraints.maxWidth - (horizontalPadding * 2);
            final cardHeight = ((gridWidth - 10) / 2) / 1.72;
            final gridHeight = (cardHeight * 2) + 10;
            final cardsGrid = Padding(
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
                            cardSurface: cardSurface,
                            cardBorder: cardBorder,
                            accentColor: accentColor,
                            inkColor: inkColor,
                            descriptionColor: descriptionColor,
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
                  );

            if (constraints.maxHeight >= artworkHeight + gridHeight) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: constraints.maxWidth,
                    height: artworkHeight,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        ColoredBox(
                          key: const ValueKey('noon-home-image-free-hero'),
                          color: resolvedPageBackground,
                        ),
                        // Blend the final image edge into the page surface so
                        // no hard horizontal boundary remains in either theme.
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          height: artworkHeight * 0.018,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  resolvedPageBackground.withValues(alpha: 0),
                                  resolvedPageBackground,
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: artworkHeight * 0.49,
                          left: 12,
                          right: 12,
                          child: Text(
                            'بالعلم نرتقي .. وبالكتابة نبدع',
                            key: const ValueKey('noon-home-brand-phrase'),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            style: TextStyle(
                              color: inkColor,
                              fontFamily: 'NotoKufiArabic',
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              height: 1.35,
                            ),
                          ),
                        ),
                        Positioned(
                          top: artworkHeight * 0.775,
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
                          top: artworkHeight * 0.845,
                          left: 12,
                          right: 12,
                          child: Text(
                            'ابدأ تصميم ورقتك بسهولة',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFFB8C2CF),
                              fontFamily: 'NotoKufiArabic',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              height: 1.3,
                            ),
                          ),
                        ),
                        Positioned(
                          top: artworkHeight * 0.895,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Material(
                              color: const Color(0xFFE8C77E),
                              shape: const CircleBorder(),
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: onAddNew,
                                child: SizedBox(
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
                  Expanded(
                    child: Center(child: cardsGrid),
                  ),
                ],
              );
            }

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
                        ColoredBox(
                          key: const ValueKey('noon-home-image-free-hero'),
                          color: resolvedPageBackground,
                        ),
                        // Blend the final image edge into the page surface so
                        // no hard horizontal boundary remains in either theme.
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          height: artworkHeight * 0.018,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  resolvedPageBackground.withValues(alpha: 0),
                                  resolvedPageBackground,
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: artworkHeight * 0.49,
                          left: 12,
                          right: 12,
                          child: Text(
                            'بالعلم نرتقي .. وبالكتابة نبدع',
                            key: const ValueKey('noon-home-brand-phrase'),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            style: TextStyle(
                              color: inkColor,
                              fontFamily: 'NotoKufiArabic',
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              height: 1.35,
                            ),
                          ),
                        ),
                        Positioned(
                          top: artworkHeight * 0.775,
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
                          top: artworkHeight * 0.845,
                          left: 12,
                          right: 12,
                          child: Text(
                            'ابدأ تصميم ورقتك بسهولة',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFFB8C2CF),
                              fontFamily: 'NotoKufiArabic',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              height: 1.3,
                            ),
                          ),
                        ),
                        Positioned(
                          top: artworkHeight * 0.895,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Material(
                              color: const Color(0xFFE8C77E),
                              shape: const CircleBorder(),
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: onAddNew,
                                child: SizedBox(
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
                            cardSurface: cardSurface,
                            cardBorder: cardBorder,
                            accentColor: accentColor,
                            inkColor: inkColor,
                            descriptionColor: descriptionColor,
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
                ],
              ),
            );
          },
              ),
            ),
            if (showSettings)
              const SizedBox.expand(
                key: ValueKey('settings-empty-page'),
                child: SettingsPage(),
              ),
          ],
        ),
      ),
        );
      },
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
  final Color cardSurface;
  final Color cardBorder;
  final Color accentColor;
  final Color inkColor;
  final Color descriptionColor;
  final VoidCallback? onTap;

  const _NoonActionCard({
    super.key,
    required this.item,
    required this.cardSurface,
    required this.cardBorder,
    required this.accentColor,
    required this.inkColor,
    required this.descriptionColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: cardSurface,
      borderRadius: BorderRadius.circular(28),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28),
        child: Container(
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: cardBorder, width: 0.8),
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
          Icon(item.icon, color: accentColor, size: 32),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Text(
              item.label,
              maxLines: 1,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: inkColor,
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
              style: TextStyle(
                color: descriptionColor,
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
  final Color accentColor;
  final IconData activeIcon;
  final String label;
  final bool active;
  final VoidCallback? onTap;

  const _NoonNavigationItem({
    required this.icon,
    required this.accentColor,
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
            color: accentColor, size: 21),
        const SizedBox(height: 2),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              maxLines: 1,
              style: TextStyle(
                color: accentColor,
                fontFamily: 'NotoKufiArabic',
                fontSize: 9,
                fontWeight: FontWeight.w500,
                height: 1.2,
              ),
            ),
          ),
        ),
      ],
        ),
      ),
    );
  }
}
