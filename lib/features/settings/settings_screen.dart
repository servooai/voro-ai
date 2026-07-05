import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/features/settings/widgets/settings_tile.dart';
import 'package:voro_ai/features/settings/widgets/settings_section.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _cloudSync = true;
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(AppStrings.settings, style: AppTypography.headlineSmall),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          children: [
            // Profile Card
            _buildProfileCard().animate().fadeIn(duration: 300.ms).slideY(begin: -0.05, end: 0),
            const SizedBox(height: AppDimensions.spacingXL),

            // Storage
            _buildStorageCard().animate().fadeIn(duration: 300.ms, delay: 100.ms),
            const SizedBox(height: AppDimensions.spacingXL),

            // General
            SettingsSection(
              title: 'General',
              children: [
                SettingsTile(
                  title: AppStrings.cloudSync,
                  subtitle: 'Sync your data across devices',
                  leading: Icons.cloud_sync_rounded,
                  trailing: Switch(value: _cloudSync, onChanged: (v) => setState(() => _cloudSync = v)),
                ),
                SettingsTile(
                  title: AppStrings.security,
                  subtitle: 'PIN, biometrics, encryption',
                  leading: Icons.security_rounded,
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textInactive),
                  onTap: () => context.push('/security-settings'),
                ),
                SettingsTile(
                  title: AppStrings.notifications,
                  subtitle: 'Manage notification preferences',
                  leading: Icons.notifications_rounded,
                  trailing: Switch(value: _notifications, onChanged: (v) => setState(() => _notifications = v)),
                ),
                SettingsTile(
                  title: AppStrings.language,
                  subtitle: 'English',
                  leading: Icons.language_rounded,
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textInactive),
                  onTap: () {},
                ),
              ],
            ).animate().fadeIn(duration: 300.ms, delay: 200.ms),
            const SizedBox(height: AppDimensions.spacingXL),

            // AI
            SettingsSection(
              title: 'AI & Processing',
              children: [
                SettingsTile(
                  title: AppStrings.aiSettings,
                  subtitle: 'Processing quality, OCR, auto-categorize',
                  leading: Icons.auto_awesome_rounded,
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textInactive),
                  onTap: () => context.push('/ai-settings'),
                ),
              ],
            ).animate().fadeIn(duration: 300.ms, delay: 300.ms),
            const SizedBox(height: AppDimensions.spacingXL),

            // Data & Privacy
            SettingsSection(
              title: 'Data & Privacy',
              children: [
                SettingsTile(
                  title: AppStrings.exportData,
                  subtitle: 'Export all your data',
                  leading: Icons.download_rounded,
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textInactive),
                  onTap: () {},
                ),
                SettingsTile(
                  title: AppStrings.privacy,
                  subtitle: 'Privacy policy and data handling',
                  leading: Icons.privacy_tip_rounded,
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textInactive),
                  onTap: () {},
                ),
              ],
            ).animate().fadeIn(duration: 300.ms, delay: 400.ms),
            const SizedBox(height: AppDimensions.spacingXL),

            // Other
            SettingsSection(
              title: 'Other',
              children: [
                SettingsTile(
                  title: AppStrings.appearance,
                  subtitle: 'Dark mode only',
                  leading: Icons.palette_rounded,
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                    ),
                    child: Text('Dark', style: AppTypography.labelSmall.copyWith(color: AppColors.primary)),
                  ),
                ),
                SettingsTile(
                  title: AppStrings.help,
                  subtitle: 'FAQ, contact support',
                  leading: Icons.help_outline_rounded,
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textInactive),
                  onTap: () {},
                ),
                SettingsTile(
                  title: AppStrings.about,
                  subtitle: '${AppStrings.version} 1.0.0',
                  leading: Icons.info_outline_rounded,
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textInactive),
                  onTap: () {},
                ),
              ],
            ).animate().fadeIn(duration: 300.ms, delay: 500.ms),
            const SizedBox(height: AppDimensions.spacingXXL),

            // Sign Out
            SizedBox(
              width: double.infinity,
              height: AppDimensions.buttonHeight,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.danger,
                  side: const BorderSide(color: AppColors.danger),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.buttonRadius)),
                ),
                child: Text(AppStrings.signOut, style: AppTypography.buttonText.copyWith(color: AppColors.danger)),
              ),
            ).animate().fadeIn(duration: 300.ms, delay: 600.ms),
            const SizedBox(height: AppDimensions.spacingSection),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return GestureDetector(
      onTap: () => context.push('/profile'),
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        decoration: BoxDecoration(
          gradient: AppColors.glassGradient,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              ),
              child: const Icon(Icons.person_rounded, color: AppColors.primary, size: 28),
            ),
            const SizedBox(width: AppDimensions.spacingL),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('John Doe', style: AppTypography.titleLarge),
                  const SizedBox(height: 2),
                  Text('john@example.com', style: AppTypography.bodySmall.copyWith(color: AppColors.textInactive)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
              ),
              child: Text('Premium', style: AppTypography.labelSmall.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStorageCard() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppStrings.storage, style: AppTypography.titleMedium),
              Text('2.4 GB / 10 GB', style: AppTypography.bodySmall.copyWith(color: AppColors.textInactive)),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingM),
          LinearPercentIndicator(
            padding: EdgeInsets.zero,
            lineHeight: 8,
            percent: 0.24,
            backgroundColor: AppColors.cardSecondary,
            linearGradient: AppColors.primaryGradient,
            barRadius: const Radius.circular(4),
            animation: true,
            animationDuration: 1000,
          ),
        ],
      ),
    );
  }
}




