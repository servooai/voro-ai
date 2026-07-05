import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';

class CollectionDetailScreen extends ConsumerWidget {
  final String collectionName;

  const CollectionDetailScreen({
    super.key,
    required this.collectionName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock data
    const icon = Icons.folder_rounded;
    const description = 'A curated collection of screenshots';
    const itemCount = 0;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(collectionName, style: AppTypography.headlineSmall),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(
              Icons.more_vert_rounded,
              color: AppColors.textSecondary,
            ),
            color: AppColors.card,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              side: const BorderSide(color: AppColors.border),
            ),
            onSelected: (value) {
              // Handle edit/delete
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    const Icon(Icons.edit_rounded,
                        color: AppColors.textSecondary, size: 20),
                    const SizedBox(width: AppDimensions.spacingS),
                    Text('Edit',
                        style: AppTypography.bodyMedium
                            .copyWith(color: AppColors.textPrimary)),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    const Icon(Icons.delete_rounded,
                        color: AppColors.danger, size: 20),
                    const SizedBox(width: AppDimensions.spacingS),
                    Text('Delete',
                        style: AppTypography.bodyMedium
                            .copyWith(color: AppColors.danger)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppDimensions.paddingXXL),
            margin: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingL,
            ),
            decoration: BoxDecoration(
              gradient: AppColors.glassGradient,
              borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    borderRadius:
                        BorderRadius.circular(AppDimensions.radiusL),
                  ),
                  child: const Icon(
                    icon,
                    color: AppColors.primary,
                    size: 32,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingM),
                Text(
                  collectionName,
                  style: AppTypography.headlineMedium,
                ),
                const SizedBox(height: AppDimensions.spacingXS),
                Text(
                  description,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textInactive,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingS),
                Text(
                  '$itemCount items',
                  style: AppTypography.labelMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          )
              .animate()
              .fadeIn(duration: 400.ms)
              .slideY(begin: -0.05, end: 0),

          const SizedBox(height: AppDimensions.spacingL),

          // Content
          Expanded(
            child: itemCount == 0
                ? _buildEmptyState()
                : _buildGrid(),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppDimensions.spacingM,
        mainAxisSpacing: AppDimensions.spacingM,
        childAspectRatio: 0.75,
      ),
      itemCount: 0,
      itemBuilder: (context, index) {
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.collections_rounded,
            size: 64,
            color: AppColors.textInactive.withOpacity(0.5),
          ),
          const SizedBox(height: AppDimensions.spacingL),
          Text(
            AppStrings.emptyCollection,
            style: AppTypography.headlineSmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingS),
          Text(
            AppStrings.emptyCollectionDesc,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textInactive,
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 400.ms)
        .scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1));
  }
}




