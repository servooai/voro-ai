import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';

class ActionBar extends StatelessWidget {
  final VoidCallback onShare;
  final VoidCallback onMove;
  final VoidCallback onDelete;
  final VoidCallback onFavorite;
  final VoidCallback onExportPdf;
  final VoidCallback onCopyText;
  final bool isFavorite;

  const ActionBar({
    super.key,
    required this.onShare,
    required this.onMove,
    required this.onDelete,
    required this.onFavorite,
    required this.onExportPdf,
    required this.onCopyText,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _ActionButton(
            icon: Icons.share_rounded,
            label: AppStrings.share,
            onTap: onShare,
          ),
          _ActionButton(
            icon: Icons.drive_file_move_rounded,
            label: AppStrings.move,
            onTap: onMove,
          ),
          _ActionButton(
            icon: isFavorite
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            label: AppStrings.favorite,
            onTap: onFavorite,
            iconColor: isFavorite ? AppColors.danger : null,
          ),
          _ActionButton(
            icon: Icons.picture_as_pdf_rounded,
            label: AppStrings.exportPdf,
            onTap: onExportPdf,
          ),
          _ActionButton(
            icon: Icons.content_copy_rounded,
            label: AppStrings.copyText,
            onTap: onCopyText,
          ),
          _ActionButton(
            icon: Icons.delete_rounded,
            label: AppStrings.delete,
            onTap: onDelete,
            iconColor: AppColors.danger,
          ),
        ]
            .asMap()
            .entries
            .map((entry) => entry.value
                .animate()
                .fadeIn(
                  duration: 200.ms,
                  delay: (entry.key * 50).ms,
                )
                .slideY(begin: 0.1, end: 0))
            .toList(),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingM,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.cardSecondary,
                borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(
                icon,
                color: iconColor ?? AppColors.textSecondary,
                size: AppDimensions.iconM,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTypography.caption.copyWith(fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}




