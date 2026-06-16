import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract class AppTypography {
  static const String display = 'CormorantGaramond';
  static const String body = 'Literata';
  static const String label = 'SpectralSC';
  static const String mono = 'CourierPrime';

  static TextStyle heroTitle(BuildContext ctx) => TextStyle(
        fontFamily: display,
        fontSize: _scale(ctx, min: 32, base: 40, max: 52),
        fontStyle: FontStyle.italic,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        height: 1.15,
        letterSpacing: -0.5,
      );

  static TextStyle h1(BuildContext ctx) => TextStyle(
        fontFamily: display,
        fontSize: _scale(ctx, min: 24, base: 28, max: 36),
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        height: 1.2,
        letterSpacing: 0.2,
      );

  static TextStyle h2(BuildContext ctx) => TextStyle(
        fontFamily: display,
        fontSize: _scale(ctx, min: 18, base: 21, max: 26),
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
        height: 1.25,
      );

  static TextStyle bodyRegular(BuildContext ctx) => TextStyle(
        fontFamily: body,
        fontSize: _scale(ctx, min: 14, base: 15, max: 17),
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
        height: 1.7,
        letterSpacing: 0.1,
      );

  static TextStyle caption(BuildContext ctx) => TextStyle(
        fontFamily: label,
        fontSize: _scale(ctx, min: 10, base: 11, max: 12),
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        letterSpacing: 1.4,
        height: 1.4,
      );

  static TextStyle eyebrow(BuildContext ctx) => TextStyle(
        fontFamily: label,
        fontSize: _scale(ctx, min: 9, base: 10, max: 11),
        fontWeight: FontWeight.w500,
        color: AppColors.goldMuted,
        letterSpacing: 2.5,
        height: 1.4,
      );

  static TextStyle monoStyle(BuildContext ctx) => TextStyle(
        fontFamily: mono,
        fontSize: _scale(ctx, min: 11, base: 12, max: 13),
        color: AppColors.goldMuted,
        letterSpacing: 0.5,
      );

  static double _scale(
    BuildContext ctx, {
    required double min,
    required double base,
    required double max,
  }) {
    final width = MediaQuery.of(ctx).size.width;
    final t = ((width - 320) / (480 - 320)).clamp(0.0, 1.0);
    return (min + (max - min) * t).clamp(min, max);
  }
}
