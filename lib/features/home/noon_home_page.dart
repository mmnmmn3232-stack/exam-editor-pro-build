import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

const _noonCream = Color(0xFFF7EBDD);
const _noonNavy = Color(0xFF102D46);
const _noonGold = Color(0xFFE9BE68);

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
                  child: _NoonCreateExamCard(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _NoonCreateExamCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _NoonCardPainter(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final scale = constraints.maxWidth / 612;
          return Padding(
            padding: EdgeInsets.only(top: 34 * scale, bottom: 15 * scale),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  Icons.fact_check_outlined,
                  color: const Color(0xFFF8F0E4),
                  size: 76 * scale,
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'إنشاء امتحان جديد',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: const Color(0xFFFFF8EE),
                        fontSize: 31 * scale,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 7 * scale),
                    Text(
                      'ابدأ بتصميم ورقتك بكل سهولة',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: const Color(0xFFB8C2CA),
                        fontSize: 20 * scale,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 60 * scale,
                  height: 60 * scale,
                  decoration: const BoxDecoration(
                    color: _noonGold,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    color: _noonNavy,
                    size: 38 * scale,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _NoonCardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final shape = Path()
      ..moveTo(w * 0.075, 0)
      ..lineTo(w * 0.925, 0)
      ..cubicTo(w * 0.972, 0, w, h * 0.045, w, h * 0.105)
      ..lineTo(w, h * 0.79)
      ..cubicTo(w, h * 0.91, w * 0.965, h * 0.98, w * 0.91, h * 0.99)
      ..cubicTo(w * 0.73, h * 1.015, w * 0.27, h * 1.015, w * 0.09, h * 0.99)
      ..cubicTo(w * 0.025, h * 0.98, 0, h * 0.91, 0, h * 0.80)
      ..lineTo(0, h * 0.105)
      ..cubicTo(0, h * 0.045, w * 0.028, 0, w * 0.075, 0)
      ..close();

    canvas.drawShadow(shape, const Color(0x663B2A19), 13, true);
    canvas.drawPath(
      shape,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF193B58),
            Color(0xFF102D46),
            Color(0xFF092238),
          ],
          stops: [0, 0.53, 1],
        ).createShader(Offset.zero & size),
    );

    canvas.save();
    canvas.clipPath(shape);

    final glow = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.72, -0.72),
        radius: 1.05,
        colors: [const Color(0x263E6685), const Color(0x003E6685)],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, glow);

    final upperWave = Path()
      ..moveTo(-w * 0.08, h * 0.61)
      ..cubicTo(w * 0.13, h * 0.39, w * 0.27, h * 0.40, w * 0.39, h * 0.56)
      ..cubicTo(w * 0.52, h * 0.73, w * 0.76, h * 0.82, w * 1.08, h * 0.65)
      ..lineTo(w * 1.08, h * 0.79)
      ..cubicTo(w * 0.77, h * 0.96, w * 0.53, h * 0.83, w * 0.36, h * 0.68)
      ..cubicTo(w * 0.19, h * 0.53, w * 0.08, h * 0.55, -w * 0.08, h * 0.72)
      ..close();
    canvas.drawPath(upperWave, Paint()..color = const Color(0x09101F30));

    final lowerWave = Path()
      ..moveTo(w * 0.47, h * 1.08)
      ..cubicTo(w * 0.66, h * 0.88, w * 0.82, h * 0.91, w * 1.08, h * 0.77)
      ..lineTo(w * 1.08, h * 1.08)
      ..close();
    canvas.drawPath(lowerWave, Paint()..color = const Color(0x302C5069));

    final waveLine = Path()
      ..moveTo(w * 0.52, h * 1.01)
      ..cubicTo(w * 0.70, h * 0.90, w * 0.83, h * 0.93, w * 1.04, h * 0.83);
    canvas.drawPath(
      waveLine,
      Paint()
        ..color = const Color(0x365B7890)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2 * (w / 612)
        ..strokeCap = StrokeCap.round,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _NoonCardPainter oldDelegate) => false;
}
