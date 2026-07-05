import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/models/notification_model.dart';
import 'package:voro_ai/providers/notifications_provider.dart';
import 'package:voro_ai/features/notifications/widgets/notification_card.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  String _formatTimeAgo(DateTime createdAt) {
    final now = DateTime.now();
    final diff = now.difference(createdAt);

    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays == 1) return 'Yesterday';
    if (diff.inDays < 7) return '${diff.inDays} days ago';
    return '${createdAt.day}/${createdAt.month}/${createdAt.year}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifications = ref.watch(notificationsProvider);

    final today = DateTime.now();
    final yesterday = today.subtract(const Duration(days: 1));

    final todayNotifications = notifications.where((n) {
      final d = n.createdAt;
      return d.year == today.year &&
          d.month == today.month &&
          d.day == today.day;
    }).toList();

    final yesterdayNotifications = notifications.where((n) {
      final d = n.createdAt;
      return d.year == yesterday.year &&
          d.month == yesterday.month &&
          d.day == yesterday.day;
    }).toList();

    final earlierNotifications = notifications.where((n) {
      final d = n.createdAt;
      return d.isBefore(yesterday);
    }).toList();

    final allEmpty = todayNotifications.isEmpty &&
        yesterdayNotifications.isEmpty &&
        earlierNotifications.isEmpty;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(
          AppStrings.notificationTitle,
          style: AppTypography.headlineSmall,
        ),
        actions: [
          TextButton(
            onPressed: () =>
                ref.read(notificationsProvider.notifier).markAllAsRead(),
            child: Text(
              AppStrings.markAllRead,
              style: AppTypography.labelMedium.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
      body: allEmpty
          ? _buildEmptyState()
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.paddingL),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (todayNotifications.isNotEmpty) ...[
                    _buildDateHeader('Today'),
                    ...todayNotifications.asMap().entries.map((entry) {
                      return NotificationCard(
                        notification: entry.value,
                        timeAgo: _formatTimeAgo(entry.value.createdAt),
                        onTap: () => ref
                            .read(notificationsProvider.notifier)
                            .markAsRead(entry.value.id),
                      )
                          .animate()
                          .fadeIn(
                            duration: 300.ms,
                            delay: (entry.key * 60).ms,
                          )
                          .slideX(begin: 0.05, end: 0);
                    }),
                    const SizedBox(height: AppDimensions.spacingXL),
                  ],
                  if (yesterdayNotifications.isNotEmpty) ...[
                    _buildDateHeader('Yesterday'),
                    ...yesterdayNotifications.asMap().entries.map((entry) {
                      return NotificationCard(
                        notification: entry.value,
                        timeAgo: _formatTimeAgo(entry.value.createdAt),
                        onTap: () => ref
                            .read(notificationsProvider.notifier)
                            .markAsRead(entry.value.id),
                      )
                          .animate()
                          .fadeIn(
                            duration: 300.ms,
                            delay: (200 + entry.key * 60).ms,
                          )
                          .slideX(begin: 0.05, end: 0);
                    }),
                    const SizedBox(height: AppDimensions.spacingXL),
                  ],
                  if (earlierNotifications.isNotEmpty) ...[
                    _buildDateHeader('Earlier'),
                    ...earlierNotifications.asMap().entries.map((entry) {
                      return NotificationCard(
                        notification: entry.value,
                        timeAgo: _formatTimeAgo(entry.value.createdAt),
                        onTap: () => ref
                            .read(notificationsProvider.notifier)
                            .markAsRead(entry.value.id),
                      )
                          .animate()
                          .fadeIn(
                            duration: 300.ms,
                            delay: (400 + entry.key * 60).ms,
                          )
                          .slideX(begin: 0.05, end: 0);
                    }),
                  ],
                ],
              ),
            ),
    );
  }

  Widget _buildDateHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spacingM),
      child: Text(
        title,
        style: AppTypography.titleMedium.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
    ).animate().fadeIn(duration: 200.ms);
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_off_rounded,
            size: 64,
            color: AppColors.textInactive.withOpacity(0.5),
          ),
          const SizedBox(height: AppDimensions.spacingL),
          Text(
            AppStrings.noNotifications,
            style: AppTypography.headlineSmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }
}




