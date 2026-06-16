import 'package:flutter/material.dart';

enum ScreenSize { compact, medium, expanded }

class ScreenUtils {
  static ScreenSize of(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    if (w < 360) return ScreenSize.compact;
    if (w < 600) return ScreenSize.medium;
    return ScreenSize.expanded;
  }

  static int gridColumns(BuildContext ctx) {
    switch (of(ctx)) {
      case ScreenSize.compact:
        return 1;
      case ScreenSize.medium:
        return 2;
      case ScreenSize.expanded:
        return 3;
    }
  }

  static bool useNavRail(BuildContext ctx) {
    return MediaQuery.of(ctx).size.width >= 600;
  }
}
