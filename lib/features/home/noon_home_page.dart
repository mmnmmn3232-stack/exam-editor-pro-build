import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

const _noonCream = Color(0xFFF7EBDD);
const _cardSurface = Color(0xFFFFF8F0);
const _cardBorder = Color(0xFFF0E2D2);
const _goldAccent = Color(0xFFC6A15B);
const _footerSurface = Color(0xFFFFFCF8);

class NoonHomePage extends StatelessWidget {
  const NoonHomePage({super.key});

  // Exact dimensions read from the PNG IHDR header: 1094 × 1437 pixels.
  static const double _artworkWidth = 1094;
  static const double _artworkHeight = 1437;
  static const double _artworkAspectRatio = _artworkWidth / _artworkHeight;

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
          ),
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final artworkHeight = constraints.maxWidth / _artworkAspectRatio;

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
                      constraints.maxWidth * 0.04,
                      0,
                      constraints.maxWidth * 0.04,
                      0,
                    ),
                    child: GridView.count(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 1.72,
                      children: List<Widget>.generate(
                        4,
                        (index) => Container(
                          key: ValueKey('noon-home-blank-card-${index + 1}'),
                          decoration: BoxDecoration(
                            color: _cardSurface,
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(
                              color: _cardBorder,
                              width: 0.8,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x160B1822),
                                blurRadius: 9,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
                    child: SizedBox(
                      height: 38,
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Expanded(child: _GoldRule()),
                              Flexible(
                                flex: 5,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: const Text(
                                      'بالعلم نرتقي .. وبالكتابة نبدع',
                                      key: ValueKey('noon-home-closing-phrase'),
                                      textAlign: TextAlign.center,
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                        color: Color(0xFF26394A),
                                        fontSize: 17,
                                        fontWeight: FontWeight.w500,
                                        height: 1.35,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const Expanded(child: _GoldRule()),
                            ],
                          ),
                          Positioned(
                            top: 1,
                            child: Transform.rotate(
                              angle: 0.7853981634,
                              child: Container(
                                width: 9,
                                height: 9,
                                decoration: const BoxDecoration(
                                  color: _goldAccent,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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

class _GoldRule extends StatelessWidget {
  const _GoldRule();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        color: _goldAccent.withValues(alpha: 0.62),
        borderRadius: BorderRadius.circular(1),
      ),
    );
  }
}
