import 'package:flutter/material.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/models/document_model.dart';

class DocumentCard extends StatelessWidget {
  final DocumentModel document;
  final VoidCallback onTap;

  const DocumentCard({
    super.key,
    required this.document,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final daysUntilExpiry = document.expiryDate != null
        ? document.expiryDate!.difference(DateTime.now()).inDays
        : null;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        decoration: BoxDecoration(
          gradient: AppColors.glassGradient,
          borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(AppDimensions.radiusS),
              ),
              child: Icon(
                _getDocumentIcon(),
                color: AppColors.primary,
                size: AppDimensions.iconL,
              ),
            ),
            const SizedBox(width: AppDimensions.spacingM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    document.title,
                    style: AppTypography.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (document.aiSummary != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      document.aiSummary!,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textInactive,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: AppDimensions.spacingS),
            if (daysUntilExpiry != null)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingS,
                  vertical: AppDimensions.paddingXS,
                ),
                decoration: BoxDecoration(
                  color: _getExpiryColor(daysUntilExpiry).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                ),
                child: Text(
                  _getExpiryText(daysUntilExpiry),
                  style: AppTypography.labelSmall.copyWith(
                    color: _getExpiryColor(daysUntilExpiry),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  IconData _getDocumentIcon() {
    switch (document.documentType.label.toLowerCase()) {
      case 'passport':
        return Icons.badge_outlined;
      case 'national id':
        return Icons.credit_card_rounded;
      case 'driver license':
        return Icons.directions_car_rounded;
      case 'insurance':
        return Icons.health_and_safety_rounded;
      case 'warranty':
        return Icons.verified_user_rounded;
      case 'birth certificate':
        return Icons.cake_rounded;
      case 'contract':
        return Icons.description_rounded;
      case 'tax paper':
        return Icons.receipt_long_rounded;
      case 'invoice':
        return Icons.receipt_rounded;
      case 'medical report':
        return Icons.medical_information_rounded;
      case 'certificate':
        return Icons.school_rounded;
      case 'visa':
        return Icons.flight_rounded;
      default:
        return Icons.description_rounded;
    }
  }

  Color _getExpiryColor(int days) {
    if (days <= 0) return AppColors.danger;
    if (days <= 30) return AppColors.warning;
    return AppColors.success;
  }

  String _getExpiryText(int days) {
    if (days <= 0) return AppStrings.expired;
    return '${days}d';
  }
}




