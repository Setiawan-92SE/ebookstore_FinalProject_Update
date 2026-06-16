import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class HeroHeader extends StatelessWidget {
  final String eyebrowText;
  final String titleLine1;
  final String titleLine2;
  final String titleLine3;
  final Widget backgroundImage;

  const HeroHeader({
    super.key,
    required this.eyebrowText,
    required this.titleLine1,
    required this.titleLine2,
    required this.titleLine3,
    required this.backgroundImage,
  });

  @override
  Widget build(BuildContext ctx) {
    final h = MediaQuery.of(ctx).size.height;
    final heroH = (h * 0.55).clamp(320.0, 500.0);

    return SizedBox(
      height: heroH,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          backgroundImage,
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 0.85,
                colors: [
                  Colors.transparent,
                  AppColors.inkDeep.withOpacity(0.6),
                  AppColors.inkDeep.withOpacity(0.92),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.lightBurst.withOpacity(0.6),
                    AppColors.goldBright.withOpacity(0.2),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.4, 1.0],
                ),
              ),
            ),
          ),
          Positioned(
            left: AppSpacing.horizontalPadding(ctx),
            right: AppSpacing.horizontalPadding(ctx),
            bottom: AppSpacing.xl,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(eyebrowText, style: AppTypography.eyebrow(ctx)),
                SizedBox(height: AppSpacing.xs),
                Container(
                  width: 32,
                  height: 1,
                  color: AppColors.goldMuted.withOpacity(0.6),
                ),
                SizedBox(height: AppSpacing.sm),
                Text(
                  '$titleLine1\n$titleLine2\n$titleLine3',
                  style: AppTypography.heroTitle(ctx),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
