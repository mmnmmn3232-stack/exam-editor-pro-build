import 'dart:async';
import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../diagnostics/route_snapshotting_diagnostics.dart';

import '../settings/settings_page.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

const _noonCream = Color(0xFFF7EBDD);
const _cardSurface = Color(0xFFF9EEE4);
const _cardBorder = Color(0xFFF0E2D2);
const _footerSurface = Color(0xFFFBF2E7);
const _noonGold = Color(0xFFA47C3E);
const _noonInk = Color(0xFF263B56);

// Read the actual bottom-center pixel from each artwork so the page surface
// continues the image's own edge color instead of relying on guessed hexes.
final Map<String, Future<Color>> _artworkBottomColorCache = {};

Future<Color> _readArtworkBottomColor(String assetPath) {
  return _artworkBottomColorCache.putIfAbsent(assetPath, () async {
    final decodeStartedAt = RouteSnapshottingDiagnostics.elapsedMicroseconds;
    RouteSnapshottingDiagnostics.mark(
      'ARTWORK_EDGE_DECODE_START asset=$assetPath',
    );
    final loadStartedAt = RouteSnapshottingDiagnostics.elapsedMicroseconds;
    final data = await rootBundle.load(assetPath);
    RouteSnapshottingDiagnostics.mark(
      'ARTWORK_EDGE_LOAD_COMPLETE asset=$assetPath '
      'duration=${RouteSnapshottingDiagnostics.elapsedMicroseconds - loadStartedAt}us',
    );
    final codecStartedAt = RouteSnapshottingDiagnostics.elapsedMicroseconds;
    final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    RouteSnapshottingDiagnostics.mark(
      'ARTWORK_EDGE_CODEC_COMPLETE asset=$assetPath '
      'duration=${RouteSnapshottingDiagnostics.elapsedMicroseconds - codecStartedAt}us',
    );
    final frameStartedAt = RouteSnapshottingDiagnostics.elapsedMicroseconds;
    final frame = await codec.getNextFrame();
    RouteSnapshottingDiagnostics.mark(
      'ARTWORK_EDGE_FRAME_COMPLETE asset=$assetPath '
      'duration=${RouteSnapshottingDiagnostics.elapsedMicroseconds - frameStartedAt}us',
    );
    final image = frame.image;
    final pixelReadStartedAt = RouteSnapshottingDiagnostics.elapsedMicroseconds;
    final pixelData = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    RouteSnapshottingDiagnostics.mark(
      'ARTWORK_EDGE_PIXEL_READ_COMPLETE asset=$assetPath '
      'duration=${RouteSnapshottingDiagnostics.elapsedMicroseconds - pixelReadStartedAt}us',
    );
    RouteSnapshottingDiagnostics.mark(
      'ARTWORK_EDGE_DECODE_COMPLETE asset=$assetPath '
      'total=${RouteSnapshottingDiagnostics.elapsedMicroseconds - decodeStartedAt}us',
    );
    if (pixelData == null) {
      image.dispose();
      codec.dispose();
      throw StateError('Unable to read artwork edge pixel: $assetPath');
    }
    // Average the full bottom edge (last 3 rows), rather than sampling
    // one center pixel. This avoids a visible horizontal seam when edge
    // pixels vary slightly across the artwork width.
    const sampleRows = 3;
    var red = 0;
    var green = 0;
    var blue = 0;
    var alpha = 0;
    var samples = 0;
    for (var y = image.height - sampleRows; y < image.height; y++) {
      for (var x = 0; x < image.width; x++) {
        final pixelOffset = (y * image.width + x) * 4;
        red += pixelData.getUint8(pixelOffset);
        green += pixelData.getUint8(pixelOffset + 1);
        blue += pixelData.getUint8(pixelOffset + 2);
        alpha += pixelData.getUint8(pixelOffset + 3);
        samples++;
      }
    }
    final color = Color.fromARGB(
      alpha ~/ samples,
      red ~/ samples,
      green ~/ samples,
      blue ~/ samples,
    );
    image.dispose();
    codec.dispose();
    return color;
  });
}

Widget _buildHomeArtwork(String assetPath, double width, double height) {
  RouteSnapshottingDiagnostics.mark(
    'HOME_ARTWORK_BUILD asset=$assetPath width=$width height=$height '
    'retainedFrame=true diagnostics=$routeSnapshotDiagnosticsEnabled',
  );
  // Keep this stateful boundary in production as well as diagnostic builds:
  // ImageCache eviction can replace the ImageStream while the route remains
  // mounted. The last decoded frame must remain visible until its replacement
  // is ready, so SnapshotWidget cannot capture a transient blank background.
  return _DiagnosedHomeArtwork(
    assetPath: assetPath,
    width: width,
    height: height,
  );
}

class _FirstFrameDiagnosticAssetImage extends AssetImage {
  const _FirstFrameDiagnosticAssetImage(super.assetName);

  @override
  void resolveStreamForKey(
    ImageConfiguration configuration,
    ImageStream stream,
    AssetBundleImageKey key,
    ImageErrorListener handleError,
  ) {
    if (routeSnapshotDiagnosticsEnabled) {
      RouteSnapshottingDiagnostics.imageStreamResolved(
        asset: assetName,
        streamId: identityHashCode(stream),
        bundleId: identityHashCode(key.bundle),
        keyName: key.name,
        scale: key.scale,
      );
    }
    // Do not attach an extra ImageStreamListener here: an observer listener
    // would itself affect stream liveness and contaminate the cache evidence.
    super.resolveStreamForKey(configuration, stream, key, handleError);
  }
}

class _DiagnosedHomeArtwork extends StatefulWidget {
  const _DiagnosedHomeArtwork({
    required this.assetPath,
    required this.width,
    required this.height,
  });

  final String assetPath;
  final double width;
  final double height;

  @override
  State<_DiagnosedHomeArtwork> createState() => _DiagnosedHomeArtworkState();
}

class _DiagnosedHomeArtworkState extends State<_DiagnosedHomeArtwork> {
  Widget? _lastDecodedFrame;

  @override
  void initState() {
    super.initState();
    RouteSnapshottingDiagnostics.homeImageStateLifecycle(
      event: 'INIT',
      stateId: identityHashCode(this),
      asset: widget.assetPath,
      width: widget.width,
      height: widget.height,
    );
    RouteSnapshottingDiagnostics.addHomeReturnListener(_onHomeReturn);
  }

  @override
  void didUpdateWidget(covariant _DiagnosedHomeArtwork oldWidget) {
    super.didUpdateWidget(oldWidget);
    RouteSnapshottingDiagnostics.homeImageStateLifecycle(
      event: 'UPDATE',
      stateId: identityHashCode(this),
      asset: '${oldWidget.assetPath}->${widget.assetPath}',
      width: widget.width,
      height: widget.height,
    );
  }

  @override
  void didUpdateWidget(covariant _DiagnosedHomeArtwork oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.assetPath != widget.assetPath) {
      // Never carry a light-theme frame into the dark theme (or vice versa).
      _lastDecodedFrame = null;
    }
  }

  void _onHomeReturn() {
    final cycle = RouteSnapshottingDiagnostics.homeReturnSequence;
    RouteSnapshottingDiagnostics.mark(
      'HOME_IMAGE_CACHE_PROBE_SCHEDULED cycle=$cycle asset=${widget.assetPath}',
    );
    for (final delay in const <Duration>[
      Duration.zero,
      Duration(milliseconds: 16),
      Duration(milliseconds: 50),
      Duration(milliseconds: 100),
      Duration(milliseconds: 250),
      Duration(milliseconds: 500),
    ]) {
      Future<void>.delayed(delay, () {
        if (mounted &&
            cycle == RouteSnapshottingDiagnostics.homeReturnSequence) {
          unawaited(_recordCacheStatus(cycle, delay.inMilliseconds));
        }
      });
    }
  }

  Future<void> _recordCacheStatus(int cycle, int afterMs) async {
    if (!mounted) return;
    final provider = AssetImage(widget.assetPath);
    final configuration = createLocalImageConfiguration(
      context,
      size: Size(widget.width, widget.height),
    );
    final cacheStatus = await provider.obtainCacheStatus(
      configuration: configuration,
      handleError: (error, stack) {
        RouteSnapshottingDiagnostics.mark(
          'HOME_IMAGE_CACHE_ERROR cycle=$cycle after_ms=$afterMs '
          'asset=${widget.assetPath} error=$error',
        );
      },
    );
    if (!mounted || cycle != RouteSnapshottingDiagnostics.homeReturnSequence) {
      return;
    }
    RouteSnapshottingDiagnostics.mark(
      'HOME_IMAGE_CACHE_STATUS cycle=$cycle after_ms=$afterMs '
      'asset=${widget.assetPath} pending=${cacheStatus?.pending} '
      'keepAlive=${cacheStatus?.keepAlive} live=${cacheStatus?.live} '
      'tracked=${cacheStatus?.tracked}',
    );
  }

  @override
  void dispose() {
    RouteSnapshottingDiagnostics.homeImageStateLifecycle(
      event: 'DISPOSE',
      stateId: identityHashCode(this),
      asset: widget.assetPath,
      width: widget.width,
      height: widget.height,
    );
    RouteSnapshottingDiagnostics.removeHomeReturnListener(_onHomeReturn);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ImageProvider imageProvider = routeSnapshotDiagnosticsEnabled
        ? _FirstFrameDiagnosticAssetImage(widget.assetPath)
        : AssetImage(widget.assetPath);
    return Image(
      image: imageProvider,
      width: widget.width,
      height: widget.height,
      fit: BoxFit.fill,
      alignment: Alignment.topCenter,
      filterQuality: FilterQuality.high,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        RouteSnapshottingDiagnostics.imageFrame(
          context,
          'home-artwork:${widget.assetPath}',
          frame,
          wasSynchronouslyLoaded,
        );
        if (frame != null) {
          _lastDecodedFrame = child;
          return child;
        }
        // The stream was recreated after cache eviction. Preserve the last
        // successfully decoded RawImage while the new stream is pending.
        return _lastDecodedFrame ?? child;
      },
    );
  }
}

class NoonHomePage extends StatelessWidget {
  const NoonHomePage({super.key, this.onAddNew, this.onUploadPdf, this.onSettings, this.onHome, this.onExams, this.onTests, this.showSettings = false});

  final VoidCallback? onAddNew;
  final VoidCallback? onUploadPdf;
  final VoidCallback? onSettings;
  final VoidCallback? onHome;
  final bool showSettings;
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
    final buildStartedAt = routeSnapshotDiagnosticsEnabled
        ? RouteSnapshottingDiagnostics.elapsedMicroseconds
        : null;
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

    final artworkAsset = isDark
        ? 'assets/images/noon_home_dark.png'
        : 'assets/images/noon_home_light.png';

    if (buildStartedAt != null) {
      RouteSnapshottingDiagnostics.homeBuildComplete(buildStartedAt);
    }
    return FutureBuilder<Color>(
      future: _readArtworkBottomColor(artworkAsset),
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
            final artworkHeight = constraints.maxWidth / _artworkAspectRatio;
            final horizontalPadding = constraints.maxWidth * 0.04;
            final gridWidth = constraints.maxWidth - (horizontalPadding * 2);
            final cardHeight = ((gridWidth - 10) / 2) / 1.72;
            final gridHeight = (cardHeight * 2) + 10;
            final useCompactColumn =
                constraints.maxHeight >= artworkHeight + gridHeight;
            RouteSnapshottingDiagnostics.homeLayout(
              branch: useCompactColumn ? 'column' : 'scroll-view',
              maxWidth: constraints.maxWidth,
              maxHeight: constraints.maxHeight,
              artworkHeight: artworkHeight,
              gridHeight: gridHeight,
            );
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

            if (useCompactColumn) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: constraints.maxWidth,
                    height: artworkHeight,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        _buildHomeArtwork(artworkAsset, constraints.maxWidth, artworkHeight),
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
                        _buildHomeArtwork(artworkAsset, constraints.maxWidth, artworkHeight),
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
