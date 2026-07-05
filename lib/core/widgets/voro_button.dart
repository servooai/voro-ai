import 'package:flutter/material.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/theme/app_typography.dart';

enum VoroButtonVariant { primary, secondary, ghost, danger }

enum VoroButtonSize { large, medium, small }

class VoroButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final VoroButtonVariant variant;
  final IconData? icon;
  final bool isFullWidth;
  final VoroButtonSize size;

  const VoroButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.variant = VoroButtonVariant.primary,
    this.icon,
    this.isFullWidth = false,
    this.size = VoroButtonSize.large,
  });

  double get _height {
    switch (size) {
      case VoroButtonSize.large:
        return 52.0;
      case VoroButtonSize.medium:
        return 44.0;
      case VoroButtonSize.small:
        return 36.0;
    }
  }

  double get _fontSize {
    switch (size) {
      case VoroButtonSize.large:
        return 16.0;
      case VoroButtonSize.medium:
        return 14.0;
      case VoroButtonSize.small:
        return 12.0;
    }
  }

  double get _iconSize {
    switch (size) {
      case VoroButtonSize.large:
        return 20.0;
      case VoroButtonSize.medium:
        return 18.0;
      case VoroButtonSize.small:
        return 16.0;
    }
  }

  EdgeInsetsGeometry get _padding {
    switch (size) {
      case VoroButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 24.0);
      case VoroButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: 20.0);
      case VoroButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 16.0);
    }
  }

  Color get _textColor {
    switch (variant) {
      case VoroButtonVariant.primary:
        return AppColors.textPrimary;
      case VoroButtonVariant.secondary:
        return AppColors.textPrimary;
      case VoroButtonVariant.ghost:
        return AppColors.primary;
      case VoroButtonVariant.danger:
        return AppColors.textPrimary;
    }
  }

  Color get _splashColor {
    switch (variant) {
      case VoroButtonVariant.primary:
        return Colors.white.withOpacity(0.15);
      case VoroButtonVariant.secondary:
        return AppColors.primary.withOpacity(0.1);
      case VoroButtonVariant.ghost:
        return AppColors.primary.withOpacity(0.1);
      case VoroButtonVariant.danger:
        return Colors.white.withOpacity(0.15);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = onPressed == null || isLoading;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: isDisabled ? 0.5 : 1.0,
      child: SizedBox(
        width: isFullWidth ? double.infinity : null,
        height: _height,
        child: _buildButton(isDisabled),
      ),
    );
  }

  Widget _buildButton(bool isDisabled) {
    final borderRadius = BorderRadius.circular(AppDimensions.buttonRadius);

    switch (variant) {
      case VoroButtonVariant.primary:
        return _buildPrimaryButton(borderRadius, isDisabled);
      case VoroButtonVariant.secondary:
        return _buildSecondaryButton(borderRadius, isDisabled);
      case VoroButtonVariant.ghost:
        return _buildGhostButton(borderRadius, isDisabled);
      case VoroButtonVariant.danger:
        return _buildDangerButton(borderRadius, isDisabled);
    }
  }

  Widget _buildPrimaryButton(BorderRadius borderRadius, bool isDisabled) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: borderRadius,
        boxShadow: isDisabled
            ? null
            : [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isDisabled ? null : onPressed,
          borderRadius: borderRadius,
          splashColor: _splashColor,
          highlightColor: Colors.white.withOpacity(0.05),
          child: _buildContent(),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton(BorderRadius borderRadius, bool isDisabled) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardSecondary,
        borderRadius: borderRadius,
        border: Border.all(
          color: AppColors.border,
          width: 1.0,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isDisabled ? null : onPressed,
          borderRadius: borderRadius,
          splashColor: _splashColor,
          highlightColor: AppColors.primary.withOpacity(0.05),
          child: _buildContent(),
        ),
      ),
    );
  }

  Widget _buildGhostButton(BorderRadius borderRadius, bool isDisabled) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isDisabled ? null : onPressed,
        borderRadius: borderRadius,
        splashColor: _splashColor,
        highlightColor: AppColors.primary.withOpacity(0.05),
        child: _buildContent(),
      ),
    );
  }

  Widget _buildDangerButton(BorderRadius borderRadius, bool isDisabled) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.danger,
        borderRadius: borderRadius,
        boxShadow: isDisabled
            ? null
            : [
                BoxShadow(
                  color: AppColors.danger.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isDisabled ? null : onPressed,
          borderRadius: borderRadius,
          splashColor: _splashColor,
          highlightColor: Colors.white.withOpacity(0.05),
          child: _buildContent(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: _padding,
      child: Center(
        child: isLoading
            ? SizedBox(
                width: _iconSize,
                height: _iconSize,
                child: CircularProgressIndicator(
                  strokeWidth: 2.0,
                  valueColor: AlwaysStoppedAnimation<Color>(_textColor),
                ),
              )
            : Row(
                mainAxisSize:
                    isFullWidth ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(
                      icon,
                      size: _iconSize,
                      color: _textColor,
                    ),
                    SizedBox(width: size == VoroButtonSize.small ? 6.0 : 8.0),
                  ],
                  Text(
                    label,
                    style: AppTypography.buttonText.copyWith(
                      fontSize: _fontSize,
                      color: _textColor,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}




