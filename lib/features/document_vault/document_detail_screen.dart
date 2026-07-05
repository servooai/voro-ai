import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/core/constants/app_enums.dart';

class DocumentDetailScreen extends ConsumerWidget {
  final String documentId;

  const DocumentDetailScreen({
    super.key,
    required this.documentId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const docName = 'Car Insurance Policy';
    const docType = DocumentType.insurance;
    const aiSummary =
        'Car insurance policy from XYZ Insurance. Coverage includes comprehensive and collision. Policy number: INS-2024-78901. Valid until December 2025.';
    const ocrText =
        'XYZ Insurance Company\nPolicy Number: INS-2024-78901\nInsured: John Doe\nVehicle: 2023 Toyota Camry\nCoverage: Comprehensive + Collision\nPremium: \$1,200/year\nValid: Jan 2025 - Dec 2025';
    final expiryDate = DateTime.now().add(const Duration(days: 45));
    final daysUntilExpiry = expiryDate.difference(DateTime.now()).inDays;
    const tags = ['Insurance', 'Car', 'XYZ Insurance', '2025'];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(docName, style: AppTypography.headlineSmall),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded, color: AppColors.textSecondary),
            color: AppColors.card,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              side: const BorderSide(color: AppColors.border),
            ),
            onSelected: (value) {},
            itemBuilder: (context) => [
              _buildMenuItem(Icons.share_rounded, 'Share', 'share'),
              _buildMenuItem(Icons.download_rounded, 'Export', 'export'),
              _buildMenuItem(Icons.delete_rounded, 'Delete', 'delete', isDestructive: true),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Document Image Placeholder
            Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                border: Border.all(color: AppColors.border),
              ),
              child: const Center(
                child: Icon(Icons.description_rounded, color: AppColors.textInactive, size: 64),
              ),
            ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.05, end: 0),

            const SizedBox(height: AppDimensions.spacingL),

            // Type + Expiry Badges
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM, vertical: AppDimensions.paddingXS),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                    border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                  ),
                  child: Text(docType.label, style: AppTypography.labelMedium.copyWith(color: AppColors.primary)),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM, vertical: AppDimensions.paddingXS),
                  decoration: BoxDecoration(
                    color: _getExpiryColor(daysUntilExpiry).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                    border: Border.all(color: _getExpiryColor(daysUntilExpiry).withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.timer_rounded, size: 14, color: _getExpiryColor(daysUntilExpiry)),
                      const SizedBox(width: 4),
                      Text(
                        daysUntilExpiry > 0 ? '${AppStrings.expiresIn} $daysUntilExpiry days' : AppStrings.expired,
                        style: AppTypography.labelSmall.copyWith(color: _getExpiryColor(daysUntilExpiry), fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ],
            ).animate().fadeIn(duration: 300.ms, delay: 100.ms),

            const SizedBox(height: AppDimensions.spacingXXL),

            // AI Summary
            _buildSection(
              title: AppStrings.aiSummary,
              icon: Icons.auto_awesome_rounded,
              iconColor: AppColors.primary,
              delay: 200,
              child: Text(aiSummary, style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary, height: 1.6)),
            ),

            const SizedBox(height: AppDimensions.spacingXL),

            // OCR Text
            _buildSection(
              title: AppStrings.detectedText,
              icon: Icons.text_fields_rounded,
              iconColor: AppColors.success,
              delay: 300,
              child: SelectableText(ocrText, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary, fontFamily: 'monospace', height: 1.6)),
            ),

            const SizedBox(height: AppDimensions.spacingXL),

            // Tags
            _buildSection(
              title: AppStrings.tags,
              icon: Icons.label_rounded,
              iconColor: AppColors.warning,
              delay: 400,
              child: Wrap(
                spacing: AppDimensions.spacingS,
                runSpacing: AppDimensions.spacingS,
                children: tags.map((tag) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM, vertical: AppDimensions.paddingXS),
                    decoration: BoxDecoration(
                      color: AppColors.cardSecondary,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(tag, style: AppTypography.tagText),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: AppDimensions.spacingXL),

            // Reminder Toggle
            Container(
              padding: const EdgeInsets.all(AppDimensions.paddingL),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  const Icon(Icons.notifications_rounded, color: AppColors.warning, size: 24),
                  const SizedBox(width: AppDimensions.spacingM),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Expiry Reminder', style: AppTypography.titleMedium),
                        Text('Get notified before expiry', style: AppTypography.caption),
                      ],
                    ),
                  ),
                  Switch(value: true, onChanged: (value) {}),
                ],
              ),
            ).animate().fadeIn(duration: 300.ms, delay: 500.ms),

            const SizedBox(height: AppDimensions.spacingSection),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Color iconColor,
    required int delay,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor, size: 20),
            const SizedBox(width: AppDimensions.spacingS),
            Text(title, style: AppTypography.titleMedium),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingM),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppDimensions.paddingL),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
            border: Border.all(color: AppColors.border),
          ),
          child: child,
        ),
      ],
    ).animate().fadeIn(duration: 300.ms, delay: delay.ms);
  }

  PopupMenuItem<String> _buildMenuItem(IconData icon, String label, String value, {bool isDestructive = false}) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, color: isDestructive ? AppColors.danger : AppColors.textSecondary, size: 20),
          const SizedBox(width: AppDimensions.spacingS),
          Text(label, style: AppTypography.bodyMedium.copyWith(color: isDestructive ? AppColors.danger : AppColors.textPrimary)),
        ],
      ),
    );
  }

  Color _getExpiryColor(int days) {
    if (days <= 0) return AppColors.danger;
    if (days <= 30) return AppColors.warning;
    return AppColors.success;
  }
}




