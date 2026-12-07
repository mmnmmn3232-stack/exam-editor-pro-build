import 'package:flutter/material.dart';

/// Shared 200 ms fade-through transition for in-app page navigation.
class AppPageRoute<T> extends PageRouteBuilder<T> {
  AppPageRoute({required WidgetBuilder builder})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) =>
              builder(context),
          transitionDuration: const Duration(milliseconds: 200),
          reverseTransitionDuration: const Duration(milliseconds: 200),
          opaque: false,
          transitionsBuilder:
              (context, animation, secondaryAnimation, child) {
            final incoming = CurvedAnimation(
              parent: animation,
              curve: const Interval(0.25, 1, curve: Curves.easeOutCubic),
              reverseCurve: Curves.easeInCubic,
            );
            final outgoing = Tween<double>(begin: 1, end: 0).animate(
              CurvedAnimation(
                parent: secondaryAnimation,
                curve: const Interval(0, 0.25, curve: Curves.easeInCubic),
                reverseCurve: Curves.easeOutCubic,
              ),
            );
            return FadeTransition(
              opacity: outgoing,
              child: FadeTransition(opacity: incoming, child: child),
            );
          },
        );
}
