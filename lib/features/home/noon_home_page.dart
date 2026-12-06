import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

const _noonCream = Color(0xFFF7EBDD);

class NoonHomePage extends StatelessWidget {
  const NoonHomePage({super.key});

  // The supplied artwork is 1440 × 1083. Keeping its natural aspect ratio
  // places the logo in the same upper-screen region as the reference.
  static const double _artworkAspectRatio = 1440 / 1083;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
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

            return Stack(
              fit: StackFit.expand,
              children: [
                const ColoredBox(color: _noonCream),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: artworkHeight,
                  child: Image.asset(
                    'assets/images/noon_home_background.png',
                    width: constraints.maxWidth,
                    fit: BoxFit.fill,
                    alignment: Alignment.topCenter,
                    filterQuality: FilterQuality.high,
                  ),
                ),
                // Fade the artwork into the cream canvas to remove its hard
                // bottom edge while preserving the logo and upper details.
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: constraints.maxHeight - artworkHeight,
                  height: artworkHeight * 0.22,
                  child: const IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x00F7EBDD),
                            _noonCream,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                // The lower area intentionally remains empty for this stage.
              ],
            );
          },
        ),
      ),
    );
  }
}
