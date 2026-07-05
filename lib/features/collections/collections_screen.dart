import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/core/constants/app_enums.dart';
import 'package:voro_ai/features/collections/widgets/collection_card.dart';

class CollectionsScreen extends ConsumerWidget {
  const CollectionsScreen({super.key});

  // Mock smart collections
  static const List<_CollectionData> _smartCollections = [
    _CollectionData(
      name: 'Favorites',
      icon: Icons.star_rounded,
      itemCount: 24,
      color: AppColors.categoryFavorites,
    ),
    _CollectionData(
      name: 'Recent',
      icon: Icons.access_time_rounded,
      itemCount: 15,
      color: AppColors.primaryLight,
    ),
    _CollectionData(
      name: 'Expiring Soon',
      icon: Icons.timer_rounded,
      itemCount: 3,
      color: AppColors.warning,
    ),
  ];

  // Mock custom collections
  static const List<_CollectionData> _customCollections = [
    _CollectionData(
      name: 'Home Renovation',
      icon: Icons.home_rounded,
      itemCount: 12,
      color: AppColors.categoryLocations,
    ),
    _CollectionData(
      name: 'Travel 2024',
      icon: Icons.flight_rounded,
      itemCount: 45,
      color: AppColors.categoryPassport,
    ),
    _CollectionData(
      name: 'Recipes',
      icon: Icons.restaurant_rounded,
      itemCount: 8,
      color: AppColors.categoryFood,
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(AppStrings.collections, style: AppTypography.headlineSmall),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Smart Collections Section
            Text(
              'Smart Collections',
              style: AppTypography.titleMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            )
                .animate()
                .fadeIn(duration: 300.ms),
            const SizedBox(height: AppDimensions.spacingM),
            _buildCollectionGrid(context, _smartCollections),
            const SizedBox(height: AppDimensions.spacingXXL),

            // Custom Collections Section
            Text(
              'Custom Collections',
              style: AppTypography.titleMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 200.ms),
            const SizedBox(height: AppDimensions.spacingM),
            _buildCollectionGrid(
              context,
              _customCollections,
              showCreateCard: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCollectionGrid(
    BuildContext context,
    List<_CollectionData> collections, {
    bool showCreateCard = false,
  }) {
    final totalCount =
        collections.length + (showCreateCard ? 1 : 0);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppDimensions.spacingM,
        mainAxisSpacing: AppDimensions.spacingM,
        childAspectRatio: 1.3,
      ),
      itemCount: totalCount,
      itemBuilder: (context, index) {
        if (showCreateCard && index == collections.length) {
          return _CreateCollectionCard(
            onTap: () => context.push('/create-collection'),
          )
              .animate()
              .fadeIn(
                duration: 300.ms,
                delay: (index * AppDimensions.animStaggerDelay).ms,
              )
              .slideY(begin: 0.1, end: 0);
        }

        final collection = collections[index];
        return CollectionCard(
          name: collection.name,
          icon: collection.icon,
          itemCount: collection.itemCount,
          color: collection.color,
          onTap: () => context.push('/collection/${collection.name}'),
        )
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

class _CollectionData {
  final String name;
  final IconData icon;
  final int itemCount;
  final Color color;

  const _CollectionData({
    required this.name,
    required this.icon,
    required this.itemCount,
    required this.color,
  });
}

class _CreateCollectionCard extends StatelessWidget {
  final VoidCallback onTap;

  const _CreateCollectionCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
          border: Border.all(
            color: AppColors.border,
            style: BorderStyle.solid,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              ),
              child: const Icon(
                Icons.add_rounded,
                color: AppColors.primary,
                size: AppDimensions.iconXL,
              ),
            ),
            const SizedBox(height: AppDimensions.spacingS),
            Text(
              AppStrings.createCollection,
              style: AppTypography.labelMedium.copyWith(
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}




