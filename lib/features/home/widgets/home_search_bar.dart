import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search Bar
        GestureDetector(
          onTap: () => context.push('/search'),
          child: Container(
            height: AppDimensions.searchBarHeight,
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(AppDimensions.searchBarRadius),
              border: Border.all(
                color: AppColors.border,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                const SizedBox(width: AppDimensions.paddingL),
                Icon(
                  Icons.search_rounded,
                  color: AppColors.textInactive,
                  size: AppDimensions.iconL,
                ),
                const SizedBox(width: AppDimensions.spacingM),
                Expanded(
                  child: Text(
                    AppStrings.searchPlaceholder,
                    style: AppTypography.bodyLarge.copyWith(
                      color: AppColors.textInactive,
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(right: AppDimensions.paddingS),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingS,
                    vertical: AppDimensions.paddingXS,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                  ),
                  child: Icon(
                    Icons.auto_awesome_rounded,
                    color: AppColors.primaryLight,
                    size: AppDimensions.iconS,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: AppDimensions.spacingS),

        // Hint text
        Padding(
          padding: const EdgeInsets.only(left: AppDimensions.paddingS),
          child: Text(
            'Try "Passport" or "Nike shoes"',
            style: AppTypography.caption.copyWith(
              color: AppColors.textHint,
            ),
          ),
        ),
      ],
    );
  }
}




