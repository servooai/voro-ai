import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/features/auth/widgets/social_sign_in_button.dart';
import 'package:voro_ai/features/auth/widgets/email_form.dart';

final _showEmailFormProvider = StateProvider<bool>((ref) => false);
final _isLoadingProvider = StateProvider<bool>((ref) => false);

class AuthScreen extends ConsumerWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showEmailForm = ref.watch(_showEmailFormProvider);
    final isLoading = ref.watch(_isLoadingProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingXXL,
          ),
          child: Column(
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * 0.08),

              // Logo
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                  gradient: AppColors.primaryGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 30,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    'V',
                    style: AppTypography.displaySmall.copyWith(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                      letterSpacing: -1,
                    ),
                  ),
                ),
              )
                  .animate()
                  .scale(
                    begin: const Offset(0.5, 0.5),
                    end: const Offset(1.0, 1.0),
                    duration: 600.ms,
                    curve: Curves.easeOutBack,
                  )
                  .fadeIn(duration: 500.ms),

              const SizedBox(height: AppDimensions.spacingXXL),

              // Welcome Title
              Text(
                'Welcome to ${AppStrings.appName}',
                style: AppTypography.headlineLarge.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              )
                  .animate()
                  .fadeIn(delay: 200.ms, duration: 500.ms)
                  .slideY(begin: 0.2, end: 0, delay: 200.ms, duration: 500.ms),

              const SizedBox(height: AppDimensions.spacingS),

              // Subtitle
              Text(
                AppStrings.signInTitle,
                style: AppTypography.bodyLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              )
                  .animate()
                  .fadeIn(delay: 300.ms, duration: 500.ms),

              const SizedBox(height: AppDimensions.spacingSection),

              // Social Sign-In Buttons
              if (!showEmailForm) ...[
                // Apple Sign In
                SocialSignInButton(
                  label: AppStrings.signInApple,
                  icon: Icons.apple_rounded,
                  onPressed: () {
                    // TODO: Implement Apple sign in
                    context.go('/home');
                  },
                  variant: SocialButtonVariant.filled,
                )
                    .animate()
                    .fadeIn(delay: 400.ms, duration: 400.ms)
                    .slideY(begin: 0.15, end: 0, delay: 400.ms, duration: 400.ms),

                const SizedBox(height: AppDimensions.spacingM),

                // Google Sign In
                SocialSignInButton(
                  label: AppStrings.signInGoogle,
                  icon: Icons.g_mobiledata_rounded,
                  onPressed: () {
                    // TODO: Implement Google sign in
                    context.go('/home');
                  },
                  variant: SocialButtonVariant.outlined,
                )
                    .animate()
                    .fadeIn(delay: 500.ms, duration: 400.ms)
                    .slideY(begin: 0.15, end: 0, delay: 500.ms, duration: 400.ms),

                const SizedBox(height: AppDimensions.spacingXL),

                // Divider
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 1,
                        color: AppColors.border,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.paddingL,
                      ),
                      child: Text(
                        AppStrings.orContinueWith,
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.textInactive,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 1,
                        color: AppColors.border,
                      ),
                    ),
                  ],
                )
                    .animate()
                    .fadeIn(delay: 600.ms, duration: 400.ms),

                const SizedBox(height: AppDimensions.spacingXL),

                // Email Sign In
                TextButton(
                  onPressed: () {
                    ref.read(_showEmailFormProvider.notifier).state = true;
                  },
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppDimensions.paddingM,
                    ),
                  ),
                  child: Text(
                    AppStrings.signInEmail,
                    style: AppTypography.titleLarge.copyWith(
                      color: AppColors.primaryLight,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
                    .animate()
                    .fadeIn(delay: 700.ms, duration: 400.ms),
              ] else ...[
                // Back to social buttons
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () {
                      ref.read(_showEmailFormProvider.notifier).state = false;
                    },
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      size: AppDimensions.iconM,
                      color: AppColors.textSecondary,
                    ),
                    label: Text(
                      'Back',
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: AppDimensions.spacingL),

                // Email Form
                EmailForm(
                  isLoading: isLoading,
                  onSignIn: (email, password) {
                    ref.read(_isLoadingProvider.notifier).state = true;
                    // TODO: Implement email sign in
                    Future.delayed(const Duration(seconds: 2), () {
                      if (context.mounted) {
                        ref.read(_isLoadingProvider.notifier).state = false;
                        context.go('/home');
                      }
                    });
                  },
                ),
              ],

              const SizedBox(height: AppDimensions.spacingSection),

              // Terms & Privacy
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingL,
                ),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: AppTypography.caption.copyWith(
                      color: AppColors.textInactive,
                      height: 1.6,
                    ),
                    children: [
                      TextSpan(text: '${AppStrings.termsText} '),
                      TextSpan(
                        text: AppStrings.termsOfService,
                        style: AppTypography.caption.copyWith(
                          color: AppColors.primaryLight,
                        ),
                      ),
                      TextSpan(text: ' ${AppStrings.and} '),
                      TextSpan(
                        text: AppStrings.privacyPolicy,
                        style: AppTypography.caption.copyWith(
                          color: AppColors.primaryLight,
                        ),
                      ),
                    ],
                  ),
                ),
              )
                  .animate()
                  .fadeIn(delay: 800.ms, duration: 500.ms),

              const SizedBox(height: AppDimensions.spacingXXL),
            ],
          ),
        ),
      ),
    );
  }
}




