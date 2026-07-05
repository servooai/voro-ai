import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(AppStrings.profile, style: AppTypography.headlineSmall),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          children: [
            const SizedBox(height: AppDimensions.spacingXL),

            // Avatar
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
                border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 2),
              ),
              child: const Icon(Icons.person_rounded, color: AppColors.primary, size: 48),
            ).animate().fadeIn(duration: 400.ms).scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),

            const SizedBox(height: AppDimensions.spacingXL),
            Text('John Doe', style: AppTypography.headlineMedium).animate().fadeIn(duration: 300.ms, delay: 100.ms),
            const SizedBox(height: AppDimensions.spacingXS),
            Text('john@example.com', style: AppTypography.bodyMedium.copyWith(color: AppColors.textInactive))
                .animate().fadeIn(duration: 300.ms, delay: 150.ms),
            const SizedBox(height: AppDimensions.spacingM),

            // Plan Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
              ),
              child: Text('Premium Plan', style: AppTypography.labelMedium.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
            ).animate().fadeIn(duration: 300.ms, delay: 200.ms),

            const SizedBox(height: AppDimensions.spacingXXL),

            // Edit Profile
            SizedBox(
              width: double.infinity,
              height: AppDimensions.buttonHeightSmall,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.buttonRadius)),
                ),
                child: Text('Edit Profile', style: AppTypography.labelLarge.copyWith(color: AppColors.primary)),
              ),
            ).animate().fadeIn(duration: 300.ms, delay: 250.ms),

            const SizedBox(height: AppDimensions.spacingXXL),

            // Account Info
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppDimensions.paddingL),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  _buildInfoRow('Member Since', 'January 2024'),
                  const Divider(color: AppColors.border, height: AppDimensions.spacingXL),
                  _buildInfoRow('Screenshots', '247'),
                  const Divider(color: AppColors.border, height: AppDimensions.spacingXL),
                  _buildInfoRow('Documents', '18'),
                  const Divider(color: AppColors.border, height: AppDimensions.spacingXL),
                  _buildInfoRow('Collections', '6'),
                ],
              ),
            ).animate().fadeIn(duration: 300.ms, delay: 300.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTypography.bodyMedium.copyWith(color: AppColors.textInactive)),
        Text(value, style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary)),
      ],
    );
  }
}




