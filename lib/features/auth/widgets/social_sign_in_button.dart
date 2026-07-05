import 'package:flutter/material.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';

enum SocialButtonVariant { filled, outlined }

class SocialSignInButton extends StatelessWidget {
  const SocialSignInButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.variant = SocialButtonVariant.filled,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final SocialButtonVariant variant;

  @override
  Widget build(BuildContext context) {
    final isFilled = variant == SocialButtonVariant.filled;

    return SizedBox(
      width: double.infinity,
      height: AppDimensions.buttonHeight,
      child: Material(
        color: isFilled ? AppColors.cardSecondary : Colors.transparent,
        borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
          splashColor: AppColors.primary.withOpacity(0.1),
          highlightColor: AppColors.primary.withOpacity(0.05),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
              border: Border.all(
                color: isFilled
                    ? AppColors.border
                    : AppColors.borderLight,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                const SizedBox(width: AppDimensions.paddingL),
                Icon(
                  icon,
                  size: AppDimensions.iconL,
                  color: AppColors.textPrimary,
                ),
                Expanded(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: AppTypography.titleLarge.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: AppDimensions.paddingL + AppDimensions.iconL),
              ],
            ),
          ),
        ),
      ),
    );
  }
}




