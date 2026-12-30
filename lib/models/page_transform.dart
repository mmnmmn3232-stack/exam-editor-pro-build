import 'dart:math' as math;

import 'page_geometry.dart';
import 'page_workspace.dart';

/// Inclusive zoom-factor limits for the viewport camera.
const double minZoomFactor = 1.0;
const double maxZoomFactor = 4.0;

/// A finite, strictly positive viewport size in logical units.
class ViewportSize {
  ViewportSize(this.width, this.height) {
    if (!width.isFinite || width <= 0) {
      throw ArgumentError.value(width, 'width', 'must be finite and greater than zero');
    }
    if (!height.isFinite || height <= 0) {
      throw ArgumentError.value(height, 'height', 'must be finite and greater than zero');
    }
  }

  final double width;
  final double height;

  @override
  bool operator ==(Object other) =>
      other is ViewportSize && other.width == width && other.height == height;

  @override
  int get hashCode => Object.hash(width, height);

  @override
  String toString() => 'ViewportSize(width: $width, height: $height)';
}

/// A finite point in viewport logical coordinates.
class ViewportPoint {
  ViewportPoint(this.x, this.y) {
    if (!x.isFinite) {
      throw ArgumentError.value(x, 'x', 'must be finite');
    }
    if (!y.isFinite) {
      throw ArgumentError.value(y, 'y', 'must be finite');
    }
  }

  final double x;
  final double y;

  @override
  bool operator ==(Object other) =>
      other is ViewportPoint && other.x == x && other.y == y;

  @override
  int get hashCode => Object.hash(x, y);

  @override
  String toString() => 'ViewportPoint(x: $x, y: $y)';
}

/// Immutable camera state: uniform scale plus translation, with zero rotation.
/// Pan is not implicitly clamped to any viewport or workspace boundary.
class CameraState {
  CameraState({
    required this.fitScale,
    required this.zoomFactor,
    required this.tx,
    required this.ty,
  }) {
    _requireFinitePositive(fitScale, 'fitScale');
    if (!zoomFactor.isFinite ||
        zoomFactor < minZoomFactor ||
        zoomFactor > maxZoomFactor) {
      throw ArgumentError.value(
        zoomFactor,
        'zoomFactor',
        'must be finite and within [$minZoomFactor, $maxZoomFactor]',
      );
    }
    _requireFinite(tx, 'tx');
    _requireFinite(ty, 'ty');
    final scale = fitScale * zoomFactor;
    _requireFinitePositive(scale, 'effectiveScale');
    _requireFinitePositive(1.0 / scale, 'inverse effectiveScale');
  }

  final double fitScale;
  final double zoomFactor;
  final double tx;
  final double ty;

  double get effectiveScale => fitScale * zoomFactor;

  @override
  bool operator ==(Object other) =>
      other is CameraState &&
      other.fitScale == fitScale &&
      other.zoomFactor == zoomFactor &&
      other.tx == tx &&
      other.ty == ty;

  @override
  int get hashCode => Object.hash(fitScale, zoomFactor, tx, ty);

  @override
  String toString() =>
      'CameraState(fitScale: $fitScale, zoomFactor: $zoomFactor, '
      'tx: $tx, ty: $ty)';
}

/// Fits a page uniformly inside [viewport] and centers it without a scale cap.
CameraState fitPageToViewport(PageSize page, ViewportSize viewport) {
  final horizontalScale = viewport.width / page.widthNpp;
  final verticalScale = viewport.height / page.heightNpp;
  _requireFinitePositive(horizontalScale, 'horizontal fit scale');
  _requireFinitePositive(verticalScale, 'vertical fit scale');

  final scale = math.min(horizontalScale, verticalScale);
  _requireFinitePositive(scale, 'fitScale');

  final scaledWidth = scale * page.widthNpp;
  final scaledHeight = scale * page.heightNpp;
  _requireFinitePositive(scaledWidth, 'scaled page width');
  _requireFinitePositive(scaledHeight, 'scaled page height');

  final tx = (viewport.width - scaledWidth) / 2.0;
  final ty = (viewport.height - scaledHeight) / 2.0;
  _requireFinite(tx, 'tx');
  _requireFinite(ty, 'ty');

  return CameraState(
    fitScale: scale,
    zoomFactor: minZoomFactor,
    tx: tx,
    ty: ty,
  );
}

/// Maps a page-local NPP point into viewport logical coordinates.
ViewportPoint pageToViewport(PagePoint point, CameraState camera) {
  final scale = camera.effectiveScale;
  _requireFinitePositive(scale, 'effectiveScale');
  final x = scale * point.xNpp + camera.tx;
  final y = scale * point.yNpp + camera.ty;
  _requireFinite(x, 'viewport x');
  _requireFinite(y, 'viewport y');
  return ViewportPoint(x, y);
}

/// Maps a viewport logical point into page-local NPP coordinates.
PagePoint viewportToPage(ViewportPoint point, CameraState camera) {
  final scale = camera.effectiveScale;
  _requireFinitePositive(scale, 'effectiveScale');
  final inverseScale = 1.0 / scale;
  _requireFinitePositive(inverseScale, 'inverse effectiveScale');
  final x = (point.x - camera.tx) / scale;
  final y = (point.y - camera.ty) / scale;
  _requireFinite(x, 'page x');
  _requireFinite(y, 'page y');
  return PagePoint(x, y);
}

/// Converts a viewport point directly to page-local coordinates and tags it
/// with the currently active page identity.
PageQualifiedPoint viewportPointToPageQualified(
  ViewportPoint point,
  CameraState camera,
  PageId activePageId,
) =>
    PageQualifiedPoint(activePageId, viewportToPage(point, camera));

/// Changes zoom while preserving the viewport location of [focal].
CameraState zoomAroundFocalPoint(
  CameraState camera,
  ViewportPoint focal,
  double targetZoom,
) {
  if (!targetZoom.isFinite ||
      targetZoom < minZoomFactor ||
      targetZoom > maxZoomFactor) {
    throw ArgumentError.value(
      targetZoom,
      'targetZoom',
      'must be finite and within [$minZoomFactor, $maxZoomFactor]',
    );
  }
  if (targetZoom == camera.zoomFactor) return camera;

  final newScale = camera.fitScale * targetZoom;
  _requireFinitePositive(newScale, 'new effectiveScale');
  final inverseScale = 1.0 / newScale;
  _requireFinitePositive(inverseScale, 'inverse new effectiveScale');

  final ratio = targetZoom / camera.zoomFactor;
  _requireFinitePositive(ratio, 'zoom ratio');
  final tx = focal.x + ratio * (camera.tx - focal.x);
  final ty = focal.y + ratio * (camera.ty - focal.y);
  _requireFinite(tx, 'tx');
  _requireFinite(ty, 'ty');

  return CameraState(
    fitScale: camera.fitScale,
    zoomFactor: targetZoom,
    tx: tx,
    ty: ty,
  );
}

/// Translates the camera by viewport logical deltas without implicit clamping.
CameraState panCamera(CameraState camera, double dx, double dy) {
  _requireFinite(dx, 'dx');
  _requireFinite(dy, 'dy');
  final tx = camera.tx + dx;
  final ty = camera.ty + dy;
  _requireFinite(tx, 'tx');
  _requireFinite(ty, 'ty');
  return CameraState(
    fitScale: camera.fitScale,
    zoomFactor: camera.zoomFactor,
    tx: tx,
    ty: ty,
  );
}

void _requireFinite(double value, String name) {
  if (!value.isFinite) {
    throw ArgumentError.value(value, name, 'must be finite');
  }
}

void _requireFinitePositive(double value, String name) {
  if (!value.isFinite || value <= 0) {
    throw ArgumentError.value(value, name, 'must be finite and greater than zero');
  }
}
