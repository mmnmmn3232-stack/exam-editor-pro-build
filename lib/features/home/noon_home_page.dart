import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

const _noonCream = Color(0xFFF7EBDD);

class NoonHomePage extends StatelessWidget {
  const NoonHomePage({super.key});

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
            final statusBarHeight = MediaQuery.paddingOf(context).top;
            final artworkHeight = constraints.maxWidth / _artworkAspectRatio;
            final artworkTop = statusBarHeight;
            final artworkBottom = artworkTop + artworkHeight;
            final cardWidth = constraints.maxWidth * (612 / 709);
            final cardHeight = cardWidth * (320 / 612);
            final cardTop = constraints.maxHeight * (586 / 1536);

            return Stack(
              fit: StackFit.expand,
              children: [
                const ColoredBox(color: _noonCream),
                Positioned(
                  top: artworkTop,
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
                Positioned(
                  top: artworkBottom - artworkHeight * 0.22,
                  left: 0,
                  right: 0,
                  height: artworkHeight * 0.22,
                  child: const IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x00F7EBDD), _noonCream],
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: cardTop,
                  left: (constraints.maxWidth - cardWidth) / 2,
                  width: cardWidth,
                  height: cardHeight,
                  child: const _NoonCreateExamCard(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The card is intentionally artwork-only at this stage.
/// Text, symbols and interaction will be added after its shape is approved.
class _NoonCreateExamCard extends StatelessWidget {
  const _NoonCreateExamCard();

  @override
  Widget build(BuildContext context) {
    return const RepaintBoundary(
      child: CustomPaint(
        painter: _NoonCardPainter(),
        child: SizedBox.expand(),
      ),
    );
  }
}

class _NoonCardPainter extends CustomPainter {
  const _NoonCardPainter();

  Path _cardPath(Size size) {
    final w = size.width;
    final h = size.height;

    return Path()
      ..moveTo(w * 0.055, 0)
      ..lineTo(w * 0.945, 0)
      ..cubicTo(w * 0.976, 0, w, h * 0.045, w, h * 0.105)
      ..lineTo(w, h * 0.785)
      ..cubicTo(w, h * 0.925, w * 0.965, h * 0.972, w * 0.905, h * 0.984)
      ..cubicTo(w * 0.755, h * 1.012, w * 0.675, h, w * 0.565, h)
      ..lineTo(w * 0.315, h)
      ..cubicTo(w * 0.205, h, w * 0.115, h * 1.012, w * 0.075, h * 0.984)
      ..cubicTo(w * 0.018, h * 0.965, 0, h * 0.915, 0, h * 0.795)
      ..lineTo(0, h * 0.105)
      ..cubicTo(0, h * 0.045, w * 0.024, 0, w * 0.055, 0)
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    final w = size.width;
    final h = size.height;
    final bounds = Offset.zero & size;
    final card = _cardPath(size);

    // Soft, wide shadow matching the card's lift from the ivory surface.
    canvas.drawShadow(card, const Color(0x50372B20), 12 * (w / 612), true);

    // Deep navy base: slightly brighter at the upper-left, darker below.
    canvas.drawPath(
      card,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment(-0.92, -0.98),
          end: Alignment(0.72, 1.0),
          colors: [
            Color(0xFF284058),
            Color(0xFF1B3045),
            Color(0xFF10283E),
            Color(0xFF0D2136),
          ],
          stops: [0.0, 0.34, 0.72, 1.0],
        ).createShader(bounds),
    );

    canvas.save();
    canvas.clipPath(card);

    // Gentle upper-left sheen, kept broad and low contrast.
    canvas.drawRect(
      bounds,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.92, -0.82),
          radius: 1.18,
          colors: [
            const Color(0x183E5D78),
            const Color(0x073E5D78),
            const Color(0x003E5D78),
          ],
          stops: const [0, 0.48, 1],
        ).createShader(bounds),
    );

    // Left-hand flowing shadow: a broad translucent curved band.
    final leftSweep = Path()
      ..moveTo(-w * 0.08, h * 0.69)
      ..cubicTo(w * 0.015, h * 0.48, w * 0.105, h * 0.27, w * 0.205, h * 0.17)
      ..cubicTo(w * 0.305, h * 0.065, w * 0.405, h * 0.19, w * 0.445, h * 0.39)
      ..cubicTo(w * 0.475, h * 0.55, w * 0.405, h * 0.68, w * 0.315, h * 0.76)
      ..cubicTo(w * 0.205, h * 0.86, w * 0.075, h * 0.83, -w * 0.08, h * 0.94)
      ..close();
    canvas.drawPath(leftSweep, Paint()..color = const Color(0x17101F30));

    // A low-contrast diagonal shadow flowing from the right edge inward.
    final rightSweep = Path()
      ..moveTo(w * 1.08, h * 0.43)
      ..cubicTo(w * 0.94, h * 0.59, w * 0.84, h * 0.69, w * 0.70, h * 0.79)
      ..cubicTo(w * 0.59, h * 0.87, w * 0.54, h * 0.96, w * 0.49, h * 1.08)
      ..lineTo(w * 1.08, h * 1.08)
      ..close();
    canvas.drawPath(rightSweep, Paint()..color = const Color(0x17101F30));

    // Lower-right flowing ribbon, built as two separate translucent shapes.
    final lowerRibbon = Path()
      ..moveTo(w * 0.56, h * 1.08)
      ..cubicTo(w * 0.66, h * 0.91, w * 0.77, h * 0.87, w * 0.88, h * 0.90)
      ..cubicTo(w * 0.96, h * 0.92, w * 1.015, h * 0.87, w * 1.08, h * 0.82)
      ..lineTo(w * 1.08, h * 1.08)
      ..close();
    canvas.drawPath(lowerRibbon, Paint()..color = const Color(0x263B5870));

    final ribbonHighlight = Path()
      ..moveTo(w * 0.57, h * 1.025)
      ..cubicTo(w * 0.68, h * 0.91, w * 0.77, h * 0.89, w * 0.87, h * 0.92)
      ..cubicTo(w * 0.96, h * 0.945, w * 1.015, h * 0.90, w * 1.045, h * 0.875);
    canvas.drawPath(
      ribbonHighlight,
      Paint()
        ..color = const Color(0x365C7890)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4 * (w / 612)
        ..strokeCap = StrokeCap.round,
    );

    final lowerFineWave = Path()
      ..moveTo(w * 0.70, h * 1.02)
      ..cubicTo(w * 0.80, h * 0.955, w * 0.91, h * 0.97, w * 1.035, h * 0.925);
    canvas.drawPath(
      lowerFineWave,
      Paint()
        ..color = const Color(0x1F7790A3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.25 * (w / 612)
        ..strokeCap = StrokeCap.round,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _NoonCardPainter oldDelegate) => false;
}
