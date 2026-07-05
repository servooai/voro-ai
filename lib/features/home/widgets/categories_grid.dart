import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/constants/app_enums.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/models/screenshot_model.dart';

class CategoriesGrid extends StatelessWidget {
  const CategoriesGrid({
    super.key,
    required this.screenshots,
    this.maxVisible = 8,
  });

  final List<ScreenshotModel> screenshots;
  final int maxVisible;

  static const Map<ScreenshotCategory, Color> _categoryColors = {
    ScreenshotCategory.screenshots: AppColors.categoryScreenshots,
    ScreenshotCategory.receipts: AppColors.categoryReceipts,
    ScreenshotCategory.shopping: AppColors.categoryShopping,
    ScreenshotCategory.cards: AppColors.categoryCards,
    ScreenshotCategory.ids: AppColors.categoryIDs,
    ScreenshotCategory.passport: AppColors.categoryPassport,
    ScreenshotCategory.driverLicense: AppColors.categoryDriverLicense,
    ScreenshotCategory.documents: AppColors.categoryDocuments,
    ScreenshotCategory.pdfs: AppColors.categoryPDFs,
    ScreenshotCategory.tickets: AppColors.categoryTickets,
    ScreenshotCategory.work: AppColors.categoryWork,
    ScreenshotCategory.study: AppColors.categoryStudy,
    ScreenshotCategory.chats: AppColors.categoryChats,
    ScreenshotCategory.locations: AppColors.categoryLocations,
    ScreenshotCategory.food: AppColors.categoryFood,
    ScreenshotCategory.finance: AppColors.categoryFinance,
    ScreenshotCategory.health: AppColors.categoryHealth,
    ScreenshotCategory.favorites: AppColors.categoryFavorites,
  };

  int _getCount(ScreenshotCategory category) {
    return screenshots.where((s) => s.category == category).length;
  }

  @override
  Widget build(BuildContext context) {
    final categories = ScreenshotCategory.values;
    final visibleCategories = categories.take(maxVisible).toList();
    final hasMore = categories.length > maxVisible;

    return Column(
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.8,
          ),
          itemCount: visibleCategories.length,
          itemBuilder: (context, index) {
            final category = visibleCategories[index];
            final count = _getCount(category);
            final color = _categoryColors[category] ?? AppColors.primary;

            return _CategoryChip(
              emoji: category.emoji,
              label: category.label,
              count: count,
              color: color,
              onTap: () => context.push('/category/${category.name}'),
            )
                .animate()
                .fadeIn(
                  delay: Duration(milliseconds: 50 * index),
                  duration: 400.ms,
                )
                .scale(
                  begin: const Offset(0.9, 0.9),
                  end: const Offset(1.0, 1.0),
                  delay: Duration(milliseconds: 50 * index),
                  duration: 400.ms,
                  curve: Curves.easeOut,
                );
          },
        ),

        if (hasMore) ...[
          const SizedBox(height: AppDimensions.spacingL),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => context.push('/collections'),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  vertical: AppDimensions.paddingM,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                  side: const BorderSide(color: AppColors.border),
                ),
              ),
              child: Text(
                'See All Categories',
                style: AppTypography.titleMedium.copyWith(
                  color: AppColors.primaryLight,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.emoji,
    required this.label,
    required this.count,
    required this.color,
    required this.onTap,
  });

  final String emoji;
  final String label;
  final int count;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        splashColor: color.withOpacity(0.1),
        child: Container(
          padding: const EdgeInsets.all(AppDimensions.paddingM),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
            border: Border.all(color: AppColors.border, width: 1),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.06),
                AppColors.card,
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 24)),
                  if (count > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusFull,
                        ),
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
              ),
              Text(
                label,
                style: AppTypography.titleSmall.copyWith(
                  color: AppColors.textPrimary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}




