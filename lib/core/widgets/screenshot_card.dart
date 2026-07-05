import 'package:flutter/material.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/theme/app_typography.dart';

class ScreenshotCard extends StatelessWidget {
  final String? imageUrl;
  final String title;
  final String? category;
  final String? date;
  final bool isFavorite;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Color? categoryColor;

  const ScreenshotCard({
    super.key,
    this.imageUrl,
    required this.title,
    this.category,
    this.date,
    this.isFavorite = false,
    this.onTap,
    this.onLongPress,
    this.categoryColor,
  });

  /// Generates a deterministic gradient based on category name.
  LinearGradient _placeholderGradient() {
    final effectiveColor = categoryColor ?? AppColors.primary;
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        effectiveColor.withOpacity(0.4),
        effectiveColor.withOpacity(0.15),
        AppColors.card,
      ],
      stops: const [0.0, 0.5, 1.0],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'screenshot_${title.hashCode}',
      child: Material(
        color: Colors.transparent,
        child: GestureDetector(
          onTap: onTap,
          onLongPress: onLongPress,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                  AppDimensions.screenshotCardRadius),
              border: Border.all(
                color: AppColors.border,
                width: 1.0,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Background: image or gradient placeholder
                _buildBackground(),

                // Bottom gradient overlay for text readability
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 80,
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Color(0xCC000000),
                        ],
                      ),
                    ),
                  ),
                ),

                // Category badge - top left
                if (category != null)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 4.0,
                      ),
                      decoration: BoxDecoration(
                        color: (categoryColor ?? AppColors.primary)
                            .withOpacity(0.85),
                        borderRadius:
                            BorderRadius.circular(AppDimensions.radiusXS),
                      ),
                      child: Text(
                        category!,
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                // Favorite icon - top right
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      size: 16,
                      color: isFavorite
                          ? AppColors.danger
                          : AppColors.textSecondary,
                    ),
                  ),
                ),

                // Title and date - bottom
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 10,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: AppTypography.titleSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (date != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          date!,
                          style: AppTypography.caption,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackground() {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return Image.network(
        imageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            decoration: BoxDecoration(
              gradient: _placeholderGradient(),
            ),
            child: Center(
              child: Icon(
                Icons.image_not_supported_outlined,
                color: AppColors.textInactive,
                size: 32,
              ),
            ),
          );
        },
      );
    }

    return Container(
      decoration: BoxDecoration(
        gradient: _placeholderGradient(),
      ),
      child: Center(
        child: Icon(
          Icons.photo_rounded,
          color: (categoryColor ?? AppColors.primary).withOpacity(0.3),
          size: 40,
        ),
      ),
    );
  }
}




