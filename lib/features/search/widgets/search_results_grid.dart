import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/models/search_result_model.dart';

class SearchResultsGrid extends StatelessWidget {
  final List<SearchResultModel> results;

  const SearchResultsGrid({
    super.key,
    required this.results,
  });

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) {
      return const SizedBox.shrink();
    }

    return GridView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppDimensions.spacingM,
        mainAxisSpacing: AppDimensions.spacingM,
        childAspectRatio: 0.75,
      ),
      itemCount: results.length,
      itemBuilder: (context, index) {
        final result = results[index];
        return _SearchResultCard(
          result: result,
          onTap: () => context.push('/image/${result.screenshot.id}'),
        )
            .animate()
            .fadeIn(
              duration: 300.ms,
              delay: (index * AppDimensions.animStaggerDelay).ms,
            )
            .slideY(begin: 0.1, end: 0)
            .scale(
              begin: const Offset(0.95, 0.95),
              end: const Offset(1, 1),
            );
      },
    );
  }
}

class _SearchResultCard extends StatelessWidget {
  final SearchResultModel result;
  final VoidCallback onTap;

  const _SearchResultCard({
    required this.result,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenshot = result.screenshot;
    final categoryColor = _getCategoryColor(screenshot.category.label);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppDimensions.screenshotCardRadius),
          border: Border.all(color: AppColors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // Thumbnail placeholder with category-based gradient
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      categoryColor.withOpacity(0.15),
                      AppColors.card,
                    ],
                  ),
                ),
                child: Center(
                  child: Text(
                    screenshot.category.emoji,
                    style: const TextStyle(fontSize: 40),
                  ),
                ),
              ),
            ),

            // Bottom info overlay
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(AppDimensions.paddingM),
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
                      style: AppTypography.titleSmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          screenshot.category.label,
                          style: AppTypography.caption,
                        ),
                        if (result.matchedText != null) ...[
                          const SizedBox(width: 4),
                          const Text(
                            '\u2022',
                            style: TextStyle(
                              color: AppColors.textInactive,
                              fontSize: 8,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              result.matchedField,
                              style: AppTypography.caption.copyWith(
                                color: AppColors.primary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Relevance indicator
            Positioned(
              top: AppDimensions.paddingS,
              right: AppDimensions.paddingS,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _getRelevanceColor(result.relevanceScore).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                  border: Border.all(
                    color: _getRelevanceColor(result.relevanceScore).withOpacity(0.5),
                  ),
                ),
                child: Text(
                  '${(result.relevanceScore * 100).toInt()}%',
                  style: AppTypography.labelSmall.copyWith(
                    color: _getRelevanceColor(result.relevanceScore),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getRelevanceColor(double relevance) {
    if (relevance >= 0.8) return AppColors.success;
    if (relevance >= 0.5) return AppColors.warning;
    return AppColors.textInactive;
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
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
      default:
        return AppColors.primary;
    }
  }
}




