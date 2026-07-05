import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/theme/app_typography.dart';

class CategoryChip extends StatelessWidget {
  final String emoji;
  final String label;
  final Color color;
  final int? count;
  final VoidCallback? onTap;

  const CategoryChip({
    super.key,
    required this.emoji,
    required this.label,
    required this.color,
    this.count,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius:
                  BorderRadius.circular(AppDimensions.cardBorderRadius),
              border: Border.all(
                color: color.withOpacity(0.15),
                width: 1.0,
              ),
            ),
            padding: const EdgeInsets.all(AppDimensions.cardPadding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  emoji,
                  style: const TextStyle(fontSize: 28),
                ),
                const SizedBox(height: AppDimensions.spacingS),
                Text(
                  label,
                  style: AppTypography.titleSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (count != null) ...[
                  const SizedBox(height: AppDimensions.spacingXS),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 2.0,
                    ),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.15),
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radiusXS),
                    ),
                    child: Text(
                      '$count',
                      style: AppTypography.labelSmall.copyWith(
                        color: color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}




