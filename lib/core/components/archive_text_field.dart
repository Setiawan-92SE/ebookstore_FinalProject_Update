import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_shape.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class ArchiveTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController? controller;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final int maxLines;

  const ArchiveTextField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
    this.validator,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext ctx) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: AppTypography.caption(ctx)),
        SizedBox(height: AppSpacing.xs),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          validator: validator,
          maxLines: maxLines,
          style: AppTypography.bodyRegular(ctx),
          cursorColor: AppColors.goldBright,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTypography.bodyRegular(ctx).copyWith(
              color: AppColors.textDisabled,
            ),
            suffixIcon: suffixIcon,
            filled: true,
            fillColor: AppColors.inkLift,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppShape.inputRadius,
              borderSide:
                  BorderSide(color: AppColors.goldGhost, width: 0.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppShape.inputRadius,
              borderSide:
                  BorderSide(color: AppColors.goldBright, width: 1.0),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: AppShape.inputRadius,
              borderSide: const BorderSide(color: AppColors.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: AppShape.inputRadius,
              borderSide: const BorderSide(color: AppColors.error, width: 1.0),
            ),
          ),
        ),
      ],
    );
  }
}
