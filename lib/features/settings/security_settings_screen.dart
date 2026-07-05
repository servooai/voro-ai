import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/features/settings/widgets/settings_tile.dart';
import 'package:voro_ai/features/settings/widgets/settings_section.dart';

class SecuritySettingsScreen extends ConsumerStatefulWidget {
  const SecuritySettingsScreen({super.key});

  @override
  ConsumerState<SecuritySettingsScreen> createState() => _SecuritySettingsScreenState();
}

class _SecuritySettingsScreenState extends ConsumerState<SecuritySettingsScreen> {
  bool _faceId = true;
  bool _fingerprint = true;
  String _autoLock = 'Immediately';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(AppStrings.security, style: AppTypography.headlineSmall),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          children: [
            SettingsSection(
              title: 'Biometrics',
              children: [
                SettingsTile(
                  title: 'Face ID',
                  subtitle: 'Unlock with Face ID',
                  leading: Icons.face_rounded,
                  trailing: Switch(value: _faceId, onChanged: (v) => setState(() => _faceId = v)),
                ),
                SettingsTile(
                  title: 'Fingerprint',
                  subtitle: 'Unlock with fingerprint',
                  leading: Icons.fingerprint_rounded,
                  trailing: Switch(value: _fingerprint, onChanged: (v) => setState(() => _fingerprint = v)),
                ),
              ],
            ).animate().fadeIn(duration: 300.ms),
            const SizedBox(height: AppDimensions.spacingXL),

            SettingsSection(
              title: 'PIN',
              children: [
                SettingsTile(
                  title: 'Change PIN',
                  subtitle: 'Update your vault PIN',
                  leading: Icons.pin_rounded,
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textInactive),
                  onTap: () {},
                ),
              ],
            ).animate().fadeIn(duration: 300.ms, delay: 100.ms),
            const SizedBox(height: AppDimensions.spacingXL),

            SettingsSection(
              title: 'Encryption',
              children: [
                SettingsTile(
                  title: 'Encryption Status',
                  subtitle: 'AES-256 encryption enabled',
                  leading: Icons.enhanced_encryption_rounded,
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.success.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                    ),
                    child: Text('Active', style: AppTypography.labelSmall.copyWith(color: AppColors.success, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ).animate().fadeIn(duration: 300.ms, delay: 200.ms),
            const SizedBox(height: AppDimensions.spacingXL),

            SettingsSection(
              title: 'Auto-Lock',
              children: [
                SettingsTile(
                  title: 'Auto-Lock Timing',
                  subtitle: _autoLock,
                  leading: Icons.lock_clock_rounded,
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textInactive),
                  onTap: () => _showAutoLockPicker(),
                ),
              ],
            ).animate().fadeIn(duration: 300.ms, delay: 300.ms),
          ],
        ),
      ),
    );
  }

  void _showAutoLockPicker() {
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
              ...['Immediately', 'After 1 minute', 'After 5 minutes', 'After 15 minutes', 'Never'].map((option) {
                return ListTile(
                  title: Text(option, style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary)),
                  trailing: _autoLock == option ? const Icon(Icons.check_rounded, color: AppColors.primary) : null,
                  onTap: () { setState(() => _autoLock = option); Navigator.pop(context); },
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




