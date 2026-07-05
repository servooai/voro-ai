import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/features/image_viewer/widgets/action_bar.dart';
import 'package:voro_ai/features/image_viewer/widgets/ocr_panel.dart';

class MetadataPanel extends StatelessWidget {
  final ScrollController scrollController;
  final String screenshotId;

  const MetadataPanel({
    super.key,
    required this.scrollController,
    required this.screenshotId,
  });

  // Mock data
  static const String _aiSummary =
      'A screenshot of a shopping receipt from Nike Store showing a purchase of Air Max 90 sneakers for \$129.99. Transaction date: March 15, 2024.';
  static const String _ocrText =
      'NIKE STORE\nReceipt #: NK-2024-78901\n\nAir Max 90 - White/Black\nSize: US 10\nQty: 1\nPrice: \$129.99\n\nSubtotal: \$129.99\nTax (8.5%): \$11.05\nTotal: \$141.04\n\nPayment: Visa ****4521\nDate: 03/15/2024';
  static const List<String> _tags = [
    'Receipt',
    'Nike',
    'Shopping',
    'Shoes',
    'Air Max',
  ];
  static const String _category = 'Shopping';
  static const String _collection = 'Receipts 2024';
  static const String _date = 'March 15, 2024';

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingL,
      ),
      children: [
        // Drag Handle
        Center(
          child: Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(
              vertical: AppDimensions.paddingM,
            ),
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),

        // AI Summary
        _buildSectionHeader(
          AppStrings.aiSummary,
          Icons.auto_awesome_rounded,
          AppColors.primary,
        ),
        const SizedBox(height: AppDimensions.spacingS),
        Text(
          _aiSummary,
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.textPrimary,
            height: 1.6,
          ),
        ),

        const SizedBox(height: AppDimensions.spacingXL),

        // Detected Text (expandable)
        OcrPanel(
          text: _ocrText,
          onCopy: () {},
          onTranslate: () {},
          onSummarize: () {},
        ),

        const SizedBox(height: AppDimensions.spacingXL),

        // Tags
        _buildSectionHeader(
          AppStrings.tags,
          Icons.label_rounded,
          AppColors.warning,
        ),
        const SizedBox(height: AppDimensions.spacingS),
        Wrap(
          spacing: AppDimensions.spacingS,
          runSpacing: AppDimensions.spacingS,
          children: _tags.map((tag) {
            return Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingM,
                vertical: AppDimensions.paddingXS,
              ),
              decoration: BoxDecoration(
                color: AppColors.cardSecondary,
                borderRadius:
                    BorderRadius.circular(AppDimensions.radiusFull),
                border: Border.all(color: AppColors.border),
              ),
              child: Text(tag, style: AppTypography.tagText),
            );
          }).toList(),
        ),

        const SizedBox(height: AppDimensions.spacingXL),

        // Info Rows
        _buildInfoRow('Date', _date),
        _buildInfoRow('Category', _category),
        _buildInfoRow('Collection', _collection),

        const SizedBox(height: AppDimensions.spacingXL),

        // Action Buttons
        ActionBar(
          onShare: () {},
          onMove: () {},
          onDelete: () {},
          onFavorite: () {},
          onExportPdf: () {},
          onCopyText: () {},
          isFavorite: false,
        ),

        const SizedBox(height: AppDimensions.spacingSection),
      ],
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: AppDimensions.spacingS),
        Text(title, style: AppTypography.titleMedium),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spacingM),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.textInactive,
            ),
          ),
          Text(
            value,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}




