import 'dart:ui' as ui;

import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// Passive, diagnostic-only probes. Every probe returns its child unchanged.
class ImageLifecycleDiagnostics {
  ImageLifecycleDiagnostics._();

  static const bool enabled =
      bool.fromEnvironment('IMAGE_LIFECYCLE_TRACE');

  static final Stopwatch _clock = Stopwatch()..start();
  static final Set<String> _firstFrameReported = <String>{};
  static final Set<String> _pendingFrameReported = <String>{};
  static final Set<String> _pendingRasterLabels = <String>{};
  static bool _timingsCallbackRegistered = false;

  static void _log(String label, String event) {
    if (!enabled) return;
    debugPrint(
      '[IMAGE_LIFECYCLE +${_clock.elapsedMicroseconds}us] '
      'image=$label event=$event',
    );
  }

  static void event(String label, String event) => _log(label, event);

  static void probeMounted(String label) {
    if (!enabled) return;
    _firstFrameReported.remove(label);
    _pendingFrameReported.remove(label);
    _log(label, 'image-widget-mounted');
    if (_timingsCallbackRegistered) return;
    _timingsCallbackRegistered = true;
    SchedulerBinding.instance.addTimingsCallback(_onFrameTimings);
  }

  static void probeDisposed(String label) {
    _log(label, 'image-widget-disposed');
  }

  static void lifecycleChanged(String label, AppLifecycleState state) {
    _log(label, 'app-lifecycle state=$state');
  }

  static void routeChanged(String label, bool? isCurrent) {
    _log(label, 'route-state isCurrent=$isCurrent');
  }

  static Widget Function(
    BuildContext context,
    Widget child,
    int? frame,
    bool wasSynchronouslyLoaded,
  ) frameBuilder(String label) {
    return (context, child, frame, wasSynchronouslyLoaded) {
      if (enabled && frame == null && !wasSynchronouslyLoaded &&
          _pendingFrameReported.add(label)) {
        _log(label, 'image-frame-pending');
      }
      if (enabled && (frame != null || wasSynchronouslyLoaded)) {
        if (_firstFrameReported.add(label)) {
          _log(
            label,
            'first-image-frame-delivered frame=$frame '
            'synchronous=$wasSynchronouslyLoaded',
          );
          _pendingRasterLabels.add(label);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _log(label, 'post-frame-after-image-delivery');
          });
        }
      }
      return child;
    };
  }

  static void imageError(String label, Object error) {
    _log(label, 'image-error error=$error');
  }

  static void _onFrameTimings(List<ui.FrameTiming> timings) {
    if (!enabled || _pendingRasterLabels.isEmpty || timings.isEmpty) return;
    final labels = _pendingRasterLabels.toList()..sort();
    _pendingRasterLabels.clear();
    for (final timing in timings) {
      debugPrint(
        '[IMAGE_LIFECYCLE +${_clock.elapsedMicroseconds}us] '
        'event=raster-timing-after-image-frame images=${labels.join(",")} '
        'buildUs=${timing.buildDuration.inMicroseconds} '
        'rasterUs=${timing.rasterDuration.inMicroseconds} '
        'totalUs=${timing.totalSpan.inMicroseconds}',
      );
    }
  }
}

/// This wrapper has no render object of its own and returns [child] directly.
class ImageLifecycleProbe extends StatefulWidget {
  const ImageLifecycleProbe({
    super.key,
    required this.label,
    required this.child,
    this.imageProvider,
  });

  final String label;
  final Widget child;
  final ImageProvider<Object>? imageProvider;

  @override
  State<ImageLifecycleProbe> createState() => _ImageLifecycleProbeState();
}

class _ImageLifecycleProbeState extends State<ImageLifecycleProbe>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    if (!ImageLifecycleDiagnostics.enabled) return;
    WidgetsBinding.instance.addObserver(this);
    ImageLifecycleDiagnostics.probeMounted(widget.label);
  }

  ImageStream? _imageStream;
  ImageStreamListener? _imageStreamListener;

  void _detachImageStream() {
    final stream = _imageStream;
    final listener = _imageStreamListener;
    if (stream != null && listener != null) {
      stream.removeListener(listener);
      ImageLifecycleDiagnostics.event(
        widget.label,
        'image-stream-listener-detached stream=${identityHashCode(stream)}',
      );
    }
    _imageStream = null;
    _imageStreamListener = null;
  }

  void _attachImageStream() {
    _detachImageStream();
    final provider = widget.imageProvider;
    if (!ImageLifecycleDiagnostics.enabled || provider == null) return;

    final configuration = createLocalImageConfiguration(context);
    final stream = provider.resolve(configuration);
    final listener = ImageStreamListener(
      (ImageInfo info, bool synchronousCall) {
        ImageLifecycleDiagnostics.event(
          widget.label,
          'image-stream-frame width=${info.image.width} '
          'height=${info.image.height} scale=${info.scale} '
          'synchronous=$synchronousCall '
          'stream=${identityHashCode(stream)}',
        );
      },
      onError: (Object error, StackTrace? stackTrace) {
        ImageLifecycleDiagnostics.event(
          widget.label,
          'image-stream-error error=$error stack=$stackTrace',
        );
      },
    );
    _imageStream = stream;
    _imageStreamListener = listener;
    stream.addListener(listener);
    ImageLifecycleDiagnostics.event(
      widget.label,
      'image-stream-listener-attached stream=${identityHashCode(stream)} '
      'provider=${provider.runtimeType}',
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!ImageLifecycleDiagnostics.enabled) return;
    ImageLifecycleDiagnostics.routeChanged(
      widget.label,
      ModalRoute.of(context)?.isCurrent,
    );
    _attachImageStream();
  }

  @override
  void didUpdateWidget(covariant ImageLifecycleProbe oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageProvider != widget.imageProvider) {
      _attachImageStream();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    ImageLifecycleDiagnostics.lifecycleChanged(widget.label, state);
    if (state == AppLifecycleState.resumed) {
      ImageLifecycleDiagnostics.event(
        widget.label,
        'resume-observed streamAttached=${_imageStream != null}',
      );
    }
  }

  @override
  void dispose() {
    _detachImageStream();
    if (ImageLifecycleDiagnostics.enabled) {
      WidgetsBinding.instance.removeObserver(this);
      ImageLifecycleDiagnostics.probeDisposed(widget.label);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (ImageLifecycleDiagnostics.enabled) {
      ImageLifecycleDiagnostics._log(widget.label, 'image-widget-build');
    }
    return widget.child;
  }
}
