// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Central route and page-transition policy for in-app navigation.
class AppPageRoute<T> extends MaterialPageRoute<T> {
  AppPageRoute({
    required super.builder,
    super.settings,
    super.maintainState,
    super.fullscreenDialog,
  });

  static const Duration _duration = Duration(milliseconds: 200);

  @override
  Duration get transitionDuration => _duration;

  @override
  Duration get reverseTransitionDuration => _duration;
}

/// A restrained Material fade-through: the outgoing page clears first,
/// then the incoming page appears. No translation or scale exposes the
/// previous page beneath a moving destination surface.
class AppFadeThroughPageTransitionsBuilder extends PageTransitionsBuilder {
  const AppFadeThroughPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final incomingOpacity = animation.drive(
      CurveTween(
        curve: const Interval(
          0.30,
          1.0,
          curve: Curves.easeOutCubic,
        ),
      ),
    );
    final outgoingOpacity = secondaryAnimation.drive(
      Tween<double>(begin: 1.0, end: 0.0).chain(
        CurveTween(
          curve: const Interval(
            0.0,
            0.30,
            curve: Curves.easeInCubic,
          ),
        ),
      ),
    );

    return FadeTransition(
      opacity: incomingOpacity,
      child: FadeTransition(
        opacity: outgoingOpacity,
        child: child,
      ),
    );
  }
}
