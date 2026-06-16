import 'package:flutter/material.dart';

abstract class AppMotion {
  static const Duration instant = Duration(milliseconds: 100);
  static const Duration fast = Duration(milliseconds: 220);
  static const Duration standard = Duration(milliseconds: 350);
  static const Duration slow = Duration(milliseconds: 550);
  static const Duration dramatic = Duration(milliseconds: 900);

  static const Curve defaultCurve = Curves.easeOutCubic;
  static const Curve enterCurve = Curves.easeOut;
  static const Curve exitCurve = Curves.easeIn;

  static PageRouteBuilder<T> pageRoute<T>(Widget page) {
    return PageRouteBuilder<T>(
      pageBuilder: (_, __, ___) => page,
      transitionDuration: dramatic,
      reverseTransitionDuration: standard,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: enterCurve),
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(parent: animation, curve: defaultCurve),
            ),
            child: child,
          ),
        );
      },
    );
  }

  static Duration adaptive(BuildContext ctx, Duration d) {
    final reduce = MediaQuery.of(ctx).disableAnimations;
    return reduce ? Duration.zero : d;
  }
}
