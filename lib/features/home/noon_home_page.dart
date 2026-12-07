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
  const NoonHomePage({super.key});

  // Exact dimensions read from the PNG IHDR header: 1094 × 1437 pixels.
  static const double _artworkWidth = 1094;
  static const double _artworkHeight = 1437;
  static const double _artworkAspectRatio = _artworkWidth / _artworkHeight;

  static const _cardItems = <_NoonCardItem>[
    _NoonCardItem('امتحاناتي', PhosphorIconsLight.fileText),
    _NoonCardItem('اختباراتي', PhosphorIconsLight.clipboardText),
    _NoonCardItem('رفع ملف PDF', PhosphorIconsLight.fileArrowUp),
    _NoonCardItem('الذكاء الاصطناعي', PhosphorIconsLight.sparkles),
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
            child: const Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                children: [
                  Expanded(
                    child: _NoonNavigationItem(
                      icon: PhosphorIconsLight.houseLine,
                      label: 'الرئيسية',
                    ),
                  ),
                  Expanded(
                    child: _NoonNavigationItem(
                      icon: PhosphorIconsLight.chatCenteredText,
                      label: 'تقديم الملاحظات والشكاوى',
                    ),
                  ),
                  Expanded(
                    child: _NoonNavigationItem(
                      icon: PhosphorIconsLight.gearSix,
                      label: 'الإعدادات',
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
                    child: Image.asset(
                      'assets/images/noon_home_background_2.png',
                      width: constraints.maxWidth,
                      height: artworkHeight,
                      fit: BoxFit.fill,
                      alignment: Alignment.topCenter,
                      filterQuality: FilterQuality.high,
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
  final IconData icon;

  const _NoonCardItem(this.label, this.icon);
}

class _NoonActionCard extends StatelessWidget {
  final _NoonCardItem item;

  const _NoonActionCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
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
                fontSize: 13,
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NoonNavigationItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _NoonNavigationItem({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: _noonGold, size: 21),
        const SizedBox(height: 2),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              maxLines: 1,
              style: const TextStyle(
                color: _noonInk,
                fontFamily: 'NotoKufiArabic',
                fontSize: 9,
                fontWeight: FontWeight.w500,
                height: 1.2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
