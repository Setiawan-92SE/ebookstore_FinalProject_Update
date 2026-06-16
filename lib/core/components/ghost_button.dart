import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_shape.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class GhostButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;

  const GhostButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext ctx) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppColors.goldMuted, width: 0.8),
          padding: EdgeInsets.symmetric(
            vertical: AppSpacing.md,
            horizontal: AppSpacing.lg,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: AppShape.buttonRadius,
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: AppColors.goldMuted,
                  strokeWidth: 2.5,
                ),
              )
            : Text(
                label.toUpperCase(),
                style: AppTypography.eyebrow(ctx).copyWith(
                  color: AppColors.goldMuted,
                  letterSpacing: 2.0,
                ),
              ),
      ),
    );
  }
}
