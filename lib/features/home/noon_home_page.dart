import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

const _noonCream = Color(0xFFF7EBDD);

class NoonHomePage extends StatelessWidget {
  const NoonHomePage({super.key});

  // Exact dimensions read from the PNG IHDR header:
  // 1094 × 1437 pixels.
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
                    'assets/images/noon_home_background_2.png',
                    width: constraints.maxWidth,
                    height: artworkHeight,
                    fit: BoxFit.fill,
                    alignment: Alignment.topCenter,
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
