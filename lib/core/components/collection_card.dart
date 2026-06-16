import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_shape.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class CollectionCard extends StatelessWidget {
  final String imageUrl;
  final String category;
  final String title;
  final String year;
  final String collectionId;

  const CollectionCard({
    super.key,
    required this.imageUrl,
    required this.category,
    required this.title,
    required this.year,
    required this.collectionId,
  });

  @override
  Widget build(BuildContext ctx) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.inkSurface,
        borderRadius: AppShape.cardRadius,
        border: Border.all(color: AppColors.goldGhost, width: 0.5),
        boxShadow: AppElevation.card(),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 3 / 4,
            child: Image.network(imageUrl, fit: BoxFit.cover),
          ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(category.toUpperCase(),
                    style: AppTypography.eyebrow(ctx)),
                SizedBox(height: AppSpacing.xs),
                Text(title,
                    style: AppTypography.h2(ctx),
                    maxLines: 2),
                SizedBox(height: AppSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(year, style: AppTypography.monoStyle(ctx)),
                    Text('#$collectionId',
                        style: AppTypography.monoStyle(ctx)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
