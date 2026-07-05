import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/features/onboarding/onboarding_page.dart';
import 'package:voro_ai/features/onboarding/widgets/page_indicator.dart';

final _currentPageProvider = StateProvider<int>((ref) => 0);

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  static const _pages = [
    _OnboardingData(
      title: AppStrings.onboarding1Title,
      description: AppStrings.onboarding1Description,
      icon: Icons.auto_awesome_rounded,
      color: AppColors.primary,
    ),
    _OnboardingData(
      title: AppStrings.onboarding2Title,
      description: AppStrings.onboarding2Description,
      icon: Icons.search_rounded,
      color: AppColors.success,
    ),
    _OnboardingData(
      title: AppStrings.onboarding3Title,
      description: AppStrings.onboarding3Description,
      icon: Icons.shield_rounded,
      color: AppColors.categoryPassport,
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(_currentPageProvider);
    final pageController = PageController();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Page View
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  ref.read(_currentPageProvider.notifier).state = index;
                },
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return OnboardingPage(
                    title: page.title,
                    description: page.description,
                    iconData: page.icon,
                    accentColor: page.color,
                  );
                },
              ),
            ),

            // Bottom Section
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingXXL,
              ),
              child: Column(
                children: [
                  // Page Indicator
                  PageIndicator(
                    pageCount: _pages.length,
                    currentPage: currentPage,
                  ),

                  const SizedBox(height: AppDimensions.spacingXXL),

                  // Buttons
                  if (currentPage < _pages.length - 1) ...[
                    // Next Button
                    SizedBox(
                      width: double.infinity,
                      height: AppDimensions.buttonHeight,
                      child: ElevatedButton(
                        onPressed: () {
                          pageController.nextPage(
                            duration: const Duration(
                              milliseconds: AppDimensions.animDurationNormal,
                            ),
                            curve: Curves.easeInOut,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.textPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppDimensions.buttonRadius,
                            ),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          AppStrings.next,
                          style: AppTypography.buttonText,
                        ),
                      ),
                    ),

                    const SizedBox(height: AppDimensions.spacingM),

                    // Skip Button
                    TextButton(
                      onPressed: () => context.go('/auth'),
                      child: Text(
                        AppStrings.skip,
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.textInactive,
                        ),
                      ),
                    ),
                  ] else ...[
                    // Get Started Button
                    SizedBox(
                      width: double.infinity,
                      height: AppDimensions.buttonHeight,
                      child: ElevatedButton(
                        onPressed: () => context.go('/auth'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.textPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppDimensions.buttonRadius,
                            ),
                          ),
                          elevation: 0,
                          shadowColor: AppColors.primary.withOpacity(0.4),
                        ),
                        child: Text(
                          AppStrings.getStarted,
                          style: AppTypography.buttonText,
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .scale(
                          begin: const Offset(0.95, 0.95),
                          end: const Offset(1.0, 1.0),
                          duration: 400.ms,
                          curve: Curves.easeOut,
                        ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spacingXXL),
          ],
        ),
      ),
    );
  }
}

class _OnboardingData {
  const _OnboardingData({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
}




