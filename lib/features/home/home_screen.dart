import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/providers/screenshots_provider.dart';
import 'package:voro_ai/providers/auth_provider.dart';
import 'package:voro_ai/providers/notifications_provider.dart';
import 'package:voro_ai/features/home/widgets/home_search_bar.dart';
import 'package:voro_ai/features/home/widgets/categories_grid.dart';
import 'package:voro_ai/features/home/widgets/recent_uploads.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(screenshotsProvider.notifier).loadScreenshots();
      ref.read(notificationsProvider.notifier).loadNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenshots = ref.watch(screenshotsProvider);
    final authState = ref.watch(authProvider);
    final notifications = ref.watch(notificationsProvider);
    final unreadCount = notifications.where((n) => !n.isRead).length;
    final userName = authState.user?.name ?? 'User';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingL,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppDimensions.spacingL),

                // Header: Greeting + Notification
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hello, $userName',
                          style: AppTypography.headlineLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          AppStrings.tagline,
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.textInactive,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => context.push('/notifications'),
                      child: Stack(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: AppColors.card,
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusM,
                              ),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: const Icon(
                              Icons.notifications_outlined,
                              color: AppColors.textSecondary,
                              size: 22,
                            ),
                          ),
                          if (unreadCount > 0)
                            Positioned(
                              top: 6,
                              right: 6,
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: const BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                )
                    .animate()
                    .fadeIn(duration: 400.ms)
                    .slideY(begin: -0.1, end: 0),

                const SizedBox(height: AppDimensions.spacingXL),

                // Search Bar
                const HomeSearchBar()
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 100.ms)
                    .slideY(begin: 0.05, end: 0),

                const SizedBox(height: AppDimensions.spacingXXL),

                // Smart Categories
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppStrings.smartCategories,
                      style: AppTypography.headlineSmall,
                    ),
                    GestureDetector(
                      onTap: () => context.push('/collections'),
                      child: Text(
                        AppStrings.viewAll,
                        style: AppTypography.labelMedium.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 200.ms),

                const SizedBox(height: AppDimensions.spacingL),

                CategoriesGrid(screenshots: screenshots)
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 250.ms),

                const SizedBox(height: AppDimensions.spacingXXL),

                // Recent Uploads
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppStrings.recentUploads,
                      style: AppTypography.headlineSmall,
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        AppStrings.viewAll,
                        style: AppTypography.labelMedium.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 300.ms),

                const SizedBox(height: AppDimensions.spacingL),

                RecentUploads(
                  screenshots: screenshots.take(15).toList(),
                )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 350.ms),

                const SizedBox(height: AppDimensions.spacingSection),
              ],
            ),
          ),
        ),
      ),
    );
  }
}




