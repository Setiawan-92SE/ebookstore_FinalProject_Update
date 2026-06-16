import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract class AppShape {
  static const double none = 0;
  static const double subtle = 2.0;
  static const double soft = 4.0;
  static const double button = 2.0;

  static BorderRadius get cardRadius => BorderRadius.circular(2);
  static BorderRadius get inputRadius => BorderRadius.circular(4);
  static BorderRadius get buttonRadius => BorderRadius.circular(2);
}

abstract class AppElevation {
  static List<BoxShadow> card() => [
        BoxShadow(
          color: Colors.black.withOpacity(0.4),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: AppColors.goldGhost.withOpacity(0.15),
          blurRadius: 24,
          offset: const Offset(0, 0),
          spreadRadius: -4,
        ),
      ];

  static List<BoxShadow> glow() => [
        BoxShadow(
          color: AppColors.lightHalo,
          blurRadius: 40,
          spreadRadius: 0,
          offset: Offset.zero,
        ),
      ];
}
