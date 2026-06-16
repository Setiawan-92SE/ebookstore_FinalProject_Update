import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class GoldDivider extends StatelessWidget {
  final double indent;
  const GoldDivider({super.key, this.indent = 0});

  @override
  Widget build(BuildContext ctx) {
    return Row(
      children: [
        if (indent > 0) SizedBox(width: indent),
        Expanded(
          child: Container(
            height: 0.5,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  AppColors.goldMuted.withOpacity(0.5),
                  AppColors.goldBright.withOpacity(0.3),
                  AppColors.goldMuted.withOpacity(0.5),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
