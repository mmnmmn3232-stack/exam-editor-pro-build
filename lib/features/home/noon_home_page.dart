import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

const _noonCream = Color(0xFFF7EBDD);
const _cardSurface = Color(0xFFFFF8F0);
const _cardBorder = Color(0xFFF0E2D2);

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
        // The static artwork extends behind the status bar.
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: _noonCream,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: _noonCream,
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
                      10,
                      constraints.maxWidth * 0.04,
                      24,
                    ),
                    child: GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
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
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
