import 'package:flutter/material.dart';

abstract class AppSpacing {
  static const double unit = 6.0;

  static const double xs = unit * 1;
  static const double sm = unit * 2;
  static const double md = unit * 3;
  static const double lg = unit * 4;
  static const double xl = unit * 6;
  static const double xxl = unit * 8;
  static const double hero = unit * 12;

  static double horizontalPadding(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    if (w < 360) return 16;
    if (w < 480) return 16 + ((w - 360) / 120) * 8;
    return 32 + ((w - 480) / 320).clamp(0, 1) * 16;
  }

  static double contentMaxWidth(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    return w > 600 ? 560 : double.infinity;
  }
}
