import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/models/screenshot_model.dart';

class RecentUploads extends StatelessWidget {
  const RecentUploads({
    super.key,
    required this.screenshots,
  });

  final List<ScreenshotModel> screenshots;

  Map<String, List<ScreenshotModel>> _groupByDate(List<ScreenshotModel> items) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    final grouped = <String, List<ScreenshotModel>>{};

    for (final item in items) {
      final itemDate = DateTime(
        item.createdAt.year,
        item.createdAt.month,
        item.createdAt.day,
      );

      String label;
      if (itemDate == today) {
        label = AppStrings.today;
      } else if (itemDate == yesterday) {
        label = AppStrings.yesterday;
      } else {
        label = 'Earlier';
      }

      grouped.putIfAbsent(label, () => []).add(item);
    }

    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    if (screenshots.isEmpty) {
      return _EmptyState();
    }

    final grouped = _groupByDate(screenshots);
    final sortedKeys = [
      if (grouped.containsKey(AppStrings.today)) AppStrings.today,
      if (grouped.containsKey(AppStrings.yesterday)) AppStrings.yesterday,
      if (grouped.containsKey('Earlier')) 'Earlier',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int gi = 0; gi < sortedKeys.length; gi++) ...[
          if (gi > 0) const SizedBox(height: AppDimensions.spacingXL),
          Text(
            sortedKeys[gi],
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          )
              .animate()
              .fadeIn(delay: Duration(milliseconds: 100 * gi), duration: 400.ms),
          const SizedBox(height: AppDimensions.spacingM),
          SizedBox(
            height: AppDimensions.screenshotCardHeight,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: grouped[sortedKeys[gi]]!.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(width: AppDimensions.spacingM),
              itemBuilder: (context, index) {
                final item = grouped[sortedKeys[gi]]![index];
                return _ScreenshotCard(
                  screenshot: item,
                  onTap: () => context.push('/image/${item.id}'),
                )
                    .animate()
                    .fadeIn(
                      delay: Duration(milliseconds: 100 * gi + 50 * index),
                      duration: 400.ms,
                    )
                    .slideX(
                      begin: 0.15,
                      end: 0,
                      delay: Duration(milliseconds: 100 * gi + 50 * index),
                      duration: 400.ms,
                      curve: Curves.easeOut,
                    );
              },
            ),
          ),
        ],
      ],
    );
  }
}

class _ScreenshotCard extends StatelessWidget {
  const _ScreenshotCard({
    required this.screenshot,
    required this.onTap,
  });

  final ScreenshotModel screenshot;
  final VoidCallback onTap;

  Color _getCategoryColor() {
    switch (screenshot.category.label.toLowerCase()) {
      case 'shopping':
        return AppColors.categoryShopping;
      case 'receipts':
        return AppColors.categoryReceipts;
      case 'finance':
        return AppColors.categoryFinance;
      case 'tickets':
        return AppColors.categoryTickets;
      case 'documents':
        return AppColors.categoryDocuments;
      case 'health':
        return AppColors.categoryHealth;
      case 'food':
        return AppColors.categoryFood;
      case 'chats':
        return AppColors.categoryChats;
      case 'work':
        return AppColors.categoryWork;
      case 'study':
        return AppColors.categoryStudy;
      case 'passport':
        return AppColors.categoryPassport;
      case 'ids':
        return AppColors.categoryIDs;
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoryColor = _getCategoryColor();

    return GestureDetector(
      onTap: onTap,
      child: Hero(
        tag: 'screenshot_${screenshot.id}',
        child: Container(
          width: 150,
          height: AppDimensions.screenshotCardHeight,
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(AppDimensions.screenshotCardRadius),
            border: Border.all(color: AppColors.border, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              // Thumbnail gradient placeholder
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        categoryColor.withOpacity(0.15),
                        AppColors.cardSecondary,
                      ],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      screenshot.category.emoji,
                      style: const TextStyle(fontSize: 36),
                    ),
                  ),
                ),
              ),
              // Favorite icon
              if (screenshot.isFavorite)
                const Positioned(
                  top: 8,
                  right: 8,
                  child: Icon(
                    Icons.favorite,
                    color: AppColors.danger,
                    size: 16,
                  ),
                ),
              // Bottom info
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingS),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        AppColors.background.withOpacity(0.95),
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        screenshot.title,
                        style: AppTypography.labelMedium.copyWith(
                          color: AppColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        screenshot.category.label,
                        style: AppTypography.caption.copyWith(
                          color: AppColors.textInactive,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.spacingSection),
      child: Column(
        children: [
          Icon(
            Icons.photo_library_outlined,
            size: 48,
            color: AppColors.textInactive.withOpacity(0.5),
          ),
          const SizedBox(height: AppDimensions.spacingM),
          Text(
            AppStrings.emptyScreenshots,
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingXS),
          Text(
            AppStrings.emptyScreenshotsDesc,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.textInactive,
            ),
          ),
        ],
      ),
    );
  }
}




