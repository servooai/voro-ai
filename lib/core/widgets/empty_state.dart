import 'package:flutter/material.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/widgets/voro_button.dart';

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String? actionLabel;
  final VoidCallback? onAction;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingXXL,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.cardSecondary,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.border,
                  width: 1.0,
                ),
              ),
              child: Icon(
                icon,
                size: 64,
                color: AppColors.textInactive,
              ),
            ),
            const SizedBox(height: AppDimensions.spacingXL),
            Text(
              title,
              style: AppTypography.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.spacingS),
            Text(
              description,
              style: AppTypography.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppDimensions.spacingXL),
              VoroButton(
                label: actionLabel!,
                onPressed: onAction,
                variant: VoroButtonVariant.primary,
                size: VoroButtonSize.medium,
              ),
            ],
          ],
        ),
      ),
    );
  }
}




