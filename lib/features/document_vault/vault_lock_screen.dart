import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';

class VaultLockScreen extends ConsumerStatefulWidget {
  final VoidCallback? onUnlocked;

  const VaultLockScreen({
    super.key,
    this.onUnlocked,
  });

  @override
  ConsumerState<VaultLockScreen> createState() => _VaultLockScreenState();
}

class _VaultLockScreenState extends ConsumerState<VaultLockScreen>
    with SingleTickerProviderStateMixin {
  String _pin = '';
  bool _hasError = false;
  late AnimationController _shakeController;

  static const String _correctPin = '1234';

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _onDigitPressed(int digit) {
    if (_pin.length >= 4) return;
    HapticFeedback.lightImpact();
    setState(() {
      _pin += digit.toString();
      _hasError = false;
    });
    if (_pin.length == 4) _verifyPin();
  }

  void _onBackspace() {
    if (_pin.isEmpty) return;
    HapticFeedback.lightImpact();
    setState(() {
      _pin = _pin.substring(0, _pin.length - 1);
      _hasError = false;
    });
  }

  void _onBiometric() {
    widget.onUnlocked?.call();
  }

  void _verifyPin() {
    if (_pin == _correctPin) {
      HapticFeedback.mediumImpact();
      widget.onUnlocked?.call();
    } else {
      HapticFeedback.heavyImpact();
      _shakeController.forward(from: 0);
      setState(() => _hasError = true);
      Future.delayed(const Duration(milliseconds: 600), () {
        if (mounted) setState(() => _pin = '');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 2),

            // Lock Icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
              ),
              child: const Icon(
                Icons.lock_rounded,
                color: AppColors.primary,
                size: 40,
              ),
            )
                .animate()
                .fadeIn(duration: 400.ms)
                .scale(
                  begin: const Offset(0.8, 0.8),
                  end: const Offset(1, 1),
                ),

            const SizedBox(height: AppDimensions.spacingXL),

            Text(AppStrings.enterPin, style: AppTypography.headlineMedium)
                .animate()
                .fadeIn(duration: 300.ms, delay: 100.ms),

            const SizedBox(height: AppDimensions.spacingS),

            Text(
              'Enter PIN to unlock your vault',
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textInactive,
              ),
            ).animate().fadeIn(duration: 300.ms, delay: 150.ms),

            const SizedBox(height: AppDimensions.spacingXXL),

            // PIN Dots
            AnimatedBuilder(
              animation: _shakeController,
              builder: (context, child) {
                final progress = _shakeController.value;
                final shake = _hasError
                    ? 15.0 * (1 - progress) * (progress < 0.5 ? 1 : -1)
                    : 0.0;
                return Transform.translate(
                  offset: Offset(shake, 0),
                  child: child,
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) {
                  final isFilled = index < _pin.length;
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.spacingS,
                    ),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _hasError
                            ? AppColors.danger
                            : isFilled
                                ? AppColors.primary
                                : Colors.transparent,
                        border: Border.all(
                          color: _hasError
                              ? AppColors.danger
                              : isFilled
                                  ? AppColors.primary
                                  : AppColors.border,
                          width: 2,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ).animate().fadeIn(duration: 300.ms, delay: 200.ms),

            if (_hasError) ...[
              const SizedBox(height: AppDimensions.spacingM),
              Text(
                'Incorrect PIN. Try again.',
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.danger,
                ),
              ).animate().fadeIn(duration: 200.ms),
            ],

            const Spacer(flex: 1),

            // Number Pad
            _buildNumberPad()
                .animate()
                .fadeIn(duration: 400.ms, delay: 300.ms)
                .slideY(begin: 0.1, end: 0),

            const Spacer(flex: 1),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberPad() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingSection,
      ),
      child: Column(
        children: [
          _buildNumberRow([1, 2, 3]),
          const SizedBox(height: AppDimensions.spacingM),
          _buildNumberRow([4, 5, 6]),
          const SizedBox(height: AppDimensions.spacingM),
          _buildNumberRow([7, 8, 9]),
          const SizedBox(height: AppDimensions.spacingM),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _NumberPadButton(
                child: const Icon(
                  Icons.fingerprint_rounded,
                  color: AppColors.primary,
                  size: 28,
                ),
                onTap: _onBiometric,
              ),
              _NumberPadButton(
                child: Text('0', style: AppTypography.headlineLarge),
                onTap: () => _onDigitPressed(0),
              ),
              _NumberPadButton(
                child: const Icon(
                  Icons.backspace_rounded,
                  color: AppColors.textSecondary,
                  size: 24,
                ),
                onTap: _onBackspace,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNumberRow(List<int> digits) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: digits.map((digit) {
        return _NumberPadButton(
          child: Text(digit.toString(), style: AppTypography.headlineLarge),
          onTap: () => _onDigitPressed(digit),
        );
      }).toList(),
    );
  }
}

class _NumberPadButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;

  const _NumberPadButton({required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          color: AppColors.card,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border),
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}




