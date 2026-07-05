import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/core/constants/app_enums.dart';
import 'package:voro_ai/core/widgets/empty_state.dart';
import 'package:voro_ai/models/screenshot_model.dart';
import 'package:voro_ai/providers/screenshots_provider.dart';

class CategoryDetailScreen extends ConsumerStatefulWidget {
  final String categoryName;

  const CategoryDetailScreen({
    super.key,
    required this.categoryName,
  });

  @override
  ConsumerState<CategoryDetailScreen> createState() =>
      _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends ConsumerState<CategoryDetailScreen> {
  SortOrder _sortOrder = SortOrder.newest;

  ScreenshotCategory? get _category {
    try {
      return ScreenshotCategory.values.firstWhere(
        (c) => c.name.toLowerCase() == widget.categoryName.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  List<ScreenshotModel> _getItems(List<ScreenshotModel> screenshots) {
    final category = _category;
    if (category == null) return [];

    final items = screenshots.where((s) => s.category == category).toList();
    items.sort((a, b) {
      if (_sortOrder == SortOrder.newest) {
        return b.createdAt.compareTo(a.createdAt);
      }
      return a.createdAt.compareTo(b.createdAt);
    });
    return items;
  }

  @override
  Widget build(BuildContext context) {
    final screenshots = ref.watch(screenshotsProvider);
    final items = _getItems(screenshots);
    final category = _category;
    final emoji = category?.emoji ?? '📁';
    final label = category?.label ?? widget.categoryName;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(width: AppDimensions.spacingS),
            Text(label, style: AppTypography.headlineSmall),
          ],
        ),
        actions: [
          PopupMenuButton<SortOrder>(
            icon: const Icon(
              Icons.sort_rounded,
              color: AppColors.textSecondary,
            ),
            color: AppColors.card,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              side: const BorderSide(color: AppColors.border),
            ),
            onSelected: (order) {
              setState(() {
                _sortOrder = order;
              });
            },
            itemBuilder: (context) => [
              _buildSortMenuItem(SortOrder.newest, 'Newest First'),
              _buildSortMenuItem(SortOrder.oldest, 'Oldest First'),
            ],
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingL,
              vertical: AppDimensions.paddingS,
            ),
            child: Text(
              '${items.length} items',
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textInactive,
              ),
            ),
          )
              .animate()
              .fadeIn(duration: 300.ms),

          Expanded(
            child: items.isEmpty
                ? EmptyState(
                    icon: Icons.folder_outlined,
                    title: AppStrings.emptyCollection,
                    description: AppStrings.emptyCollectionDesc,
                  )
                : _buildGrid(items),
          ),
        ],
      ),
    );
  }

  PopupMenuItem<SortOrder> _buildSortMenuItem(SortOrder order, String label) {
    return PopupMenuItem(
      value: order,
      child: Row(
        children: [
          if (_sortOrder == order)
            const Icon(
              Icons.check_rounded,
              color: AppColors.primary,
              size: AppDimensions.iconM,
            )
          else
            const SizedBox(width: AppDimensions.iconM),
          const SizedBox(width: AppDimensions.spacingS),
          Text(
            label,
            style: AppTypography.bodyMedium.copyWith(
              color: _sortOrder == order
                  ? AppColors.primary
                  : AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(List<ScreenshotModel> items) {
    return GridView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppDimensions.spacingM,
        mainAxisSpacing: AppDimensions.spacingM,
        childAspectRatio: 0.75,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _ScreenshotGridCard(item: item)
            .animate()
            .fadeIn(
              duration: 300.ms,
              delay: (index * AppDimensions.animStaggerDelay).ms,
            )
            .slideY(begin: 0.1, end: 0);
      },
    );
  }
}

class _ScreenshotGridCard extends StatelessWidget {
  final ScreenshotModel item;

  const _ScreenshotGridCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/image/${item.id}'),
      child: Hero(
        tag: 'screenshot_${item.id}',
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(
              AppDimensions.screenshotCardRadius,
            ),
            border: Border.all(color: AppColors.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              Positioned.fill(
                child: Container(
                  color: AppColors.cardSecondary,
                  child: Center(
                    child: Text(
                      item.category.emoji,
                      style: const TextStyle(fontSize: 40),
                    ),
                  ),
                ),
              ),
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
                        AppColors.background.withOpacity(0.9),
                      ],
                    ),
                  ),
                  child: Text(
                    item.title,
                    style: AppTypography.titleSmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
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




