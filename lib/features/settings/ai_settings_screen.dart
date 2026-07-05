import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/features/settings/widgets/settings_tile.dart';
import 'package:voro_ai/features/settings/widgets/settings_section.dart';

class AiSettingsScreen extends ConsumerStatefulWidget {
  const AiSettingsScreen({super.key});

  @override
  ConsumerState<AiSettingsScreen> createState() => _AiSettingsScreenState();
}

class _AiSettingsScreenState extends ConsumerState<AiSettingsScreen> {
  String _processingQuality = 'Balanced';
  bool _autoCategorize = true;
  bool _autoTag = true;
  String _ocrLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(AppStrings.aiSettings, style: AppTypography.headlineSmall),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          children: [
            // Processing Quality
            SettingsSection(
              title: 'Processing Quality',
              children: [_buildQualitySelector()],
            ).animate().fadeIn(duration: 300.ms),
            const SizedBox(height: AppDimensions.spacingXL),

            // Automation
            SettingsSection(
              title: 'Automation',
              children: [
                SettingsTile(
                  title: 'Auto-Categorize',
                  subtitle: 'Automatically categorize new screenshots',
                  leading: Icons.category_rounded,
                  trailing: Switch(value: _autoCategorize, onChanged: (v) => setState(() => _autoCategorize = v)),
                ),
                SettingsTile(
                  title: 'Auto-Tag',
                  subtitle: 'Automatically generate tags from content',
                  leading: Icons.label_rounded,
                  trailing: Switch(value: _autoTag, onChanged: (v) => setState(() => _autoTag = v)),
                ),
              ],
            ).animate().fadeIn(duration: 300.ms, delay: 100.ms),
            const SizedBox(height: AppDimensions.spacingXL),

            // OCR
            SettingsSection(
              title: 'OCR Settings',
              children: [
                SettingsTile(
                  title: 'OCR Language',
                  subtitle: _ocrLanguage,
                  leading: Icons.translate_rounded,
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textInactive),
                  onTap: () => _showLanguagePicker(),
                ),
              ],
            ).animate().fadeIn(duration: 300.ms, delay: 200.ms),
            const SizedBox(height: AppDimensions.spacingXL),

            // AI Model Info
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppDimensions.paddingL),
              decoration: BoxDecoration(
                gradient: AppColors.glassGradient,
                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.auto_awesome_rounded, color: AppColors.primary, size: 20),
                      const SizedBox(width: AppDimensions.spacingS),
                      Text('AI Model', style: AppTypography.titleMedium),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.spacingM),
                  _buildModelInfoRow('Model', 'Voro AI v2.1'),
                  const SizedBox(height: AppDimensions.spacingS),
                  _buildModelInfoRow('OCR Engine', 'Tesseract + ML Kit'),
                  const SizedBox(height: AppDimensions.spacingS),
                  _buildModelInfoRow('Classification', 'On-device ML'),
                  const SizedBox(height: AppDimensions.spacingS),
                  _buildModelInfoRow('Last Updated', 'June 2024'),
                ],
              ),
            ).animate().fadeIn(duration: 300.ms, delay: 300.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildQualitySelector() {
    const options = ['Fast', 'Balanced', 'Thorough'];
    const descriptions = [
      'Quick processing, basic analysis',
      'Good balance of speed and accuracy',
      'Deep analysis, slower processing',
    ];

    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      child: Column(
        children: options.asMap().entries.map((entry) {
          final index = entry.key;
          final option = entry.value;
          final isSelected = option == _processingQuality;
          return GestureDetector(
            onTap: () => setState(() => _processingQuality = option),
            child: Container(
              margin: const EdgeInsets.only(bottom: AppDimensions.spacingS),
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
                borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
              ),
              child: Row(
                children: [
                  Container(
                    width: 20, height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: isSelected ? AppColors.primary : AppColors.textInactive, width: 2),
                    ),
                    child: isSelected
                        ? Center(child: Container(width: 10, height: 10, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.primary)))
                        : null,
                  ),
                  const SizedBox(width: AppDimensions.spacingM),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(option, style: AppTypography.titleSmall.copyWith(color: isSelected ? AppColors.primary : AppColors.textPrimary)),
                        Text(descriptions[index], style: AppTypography.caption),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildModelInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTypography.bodySmall.copyWith(color: AppColors.textInactive)),
        Text(value, style: AppTypography.bodySmall.copyWith(color: AppColors.textPrimary)),
      ],
    );
  }

  void _showLanguagePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40, height: 4,
                margin: const EdgeInsets.symmetric(vertical: AppDimensions.paddingM),
                decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)),
              ),
              ...['English', 'Arabic', 'Spanish', 'French', 'German', 'Chinese', 'Japanese'].map((lang) {
                return ListTile(
                  title: Text(lang, style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary)),
                  trailing: _ocrLanguage == lang ? const Icon(Icons.check_rounded, color: AppColors.primary) : null,
                  onTap: () { setState(() => _ocrLanguage = lang); Navigator.pop(context); },
                );
              }),
              const SizedBox(height: AppDimensions.spacingL),
            ],
          ),
        );
      },
    );
  }
}




