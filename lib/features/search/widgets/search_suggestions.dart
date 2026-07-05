import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';

class SearchSuggestions extends StatelessWidget {
  final List<String> suggestions;
  final ValueChanged<String> onTap;

  const SearchSuggestions({
    super.key,
    required this.suggestions,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.suggestions,
          style: AppTypography.titleMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        )
            .animate()
            .fadeIn(duration: 300.ms, delay: 200.ms),
        const SizedBox(height: AppDimensions.spacingM),
        ...suggestions.asMap().entries.map((entry) {
          final index = entry.key;
          final suggestion = entry.value;
          return _SuggestionRow(
            suggestion: suggestion,
            onTap: () => onTap(suggestion),
            isLast: index == suggestions.length - 1,
          )
              .animate()
              .fadeIn(
                duration: 250.ms,
                delay: (250 + index * 60).ms,
              )
              .slideX(begin: 0.03, end: 0);
        }),
      ],
    );
  }
}

class _SuggestionRow extends StatelessWidget {
  final String suggestion;
  final VoidCallback onTap;
  final bool isLast;

  const _SuggestionRow({
    required this.suggestion,
    required this.onTap,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppDimensions.radiusS),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppDimensions.paddingM,
              horizontal: AppDimensions.paddingXS,
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.search_rounded,
                  color: AppColors.textInactive,
                  size: AppDimensions.iconM,
                ),
                const SizedBox(width: AppDimensions.spacingM),
                Expanded(
                  child: Text(
                    suggestion,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const Icon(
                  Icons.north_west_rounded,
                  color: AppColors.textInactive,
                  size: AppDimensions.iconS,
                ),
              ],
            ),
          ),
        ),
        if (!isLast)
          Divider(
            color: AppColors.border.withOpacity(0.5),
            height: 1,
            indent: AppDimensions.iconM + AppDimensions.spacingM,
          ),
      ],
    );
  }
}




