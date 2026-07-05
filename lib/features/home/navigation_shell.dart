import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/providers/navigation_provider.dart';

class NavigationShell extends ConsumerWidget {
  final StatefulNavigationShell navigationShell;

  const NavigationShell({
    super.key,
    required this.navigationShell,
  });

  static const _tabs = [
    _NavTab(icon: Icons.home_rounded, activeIcon: Icons.home_rounded, label: 'Home'),
    _NavTab(icon: Icons.search_rounded, activeIcon: Icons.search_rounded, label: 'Search'),
    _NavTab(icon: Icons.shield_rounded, activeIcon: Icons.shield_rounded, label: 'Vault'),
    _NavTab(icon: Icons.settings_rounded, activeIcon: Icons.settings_rounded, label: 'Settings'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = navigationShell.currentIndex;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: navigationShell,
      extendBody: true,
      floatingActionButton: _buildFab(context),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomBar(context, ref, currentIndex),
    );
  }

  Widget _buildFab(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 24),
      width: AppDimensions.fabSize,
      height: AppDimensions.fabSize,
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.4),
            blurRadius: 16,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.push('/assistant'),
          customBorder: const CircleBorder(),
          child: const Icon(
            Icons.auto_awesome_rounded,
            color: AppColors.textPrimary,
            size: 26,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, WidgetRef ref, int currentIndex) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: AppDimensions.bottomNavHeight + MediaQuery.of(context).padding.bottom,
          decoration: BoxDecoration(
            color: AppColors.background.withOpacity(0.85),
            border: const Border(
              top: BorderSide(
                color: AppColors.borderSubtle,
                width: 0.5,
              ),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Left tabs (Home, Search)
                _buildNavItem(context, ref, 0, currentIndex),
                _buildNavItem(context, ref, 1, currentIndex),
                // Center spacer for FAB
                const SizedBox(width: AppDimensions.fabSize + 8),
                // Right tabs (Vault, Settings)
                _buildNavItem(context, ref, 2, currentIndex),
                _buildNavItem(context, ref, 3, currentIndex),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, WidgetRef ref, int index, int currentIndex) {
    final tab = _tabs[index];
    final isActive = index == currentIndex;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            ref.read(navigationIndexProvider.notifier).state = index;
            navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            );
          },
          child: SizedBox(
            height: AppDimensions.bottomNavHeight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Active indicator
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: isActive ? 24 : 0,
                  height: 3,
                  margin: const EdgeInsets.only(bottom: 6),
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Icon(
                  isActive ? tab.activeIcon : tab.icon,
                  color: isActive ? AppColors.primary : AppColors.textInactive,
                  size: AppDimensions.iconL,
                ),
                const SizedBox(height: 4),
                Text(
                  tab.label,
                  style: AppTypography.labelSmall.copyWith(
                    color: isActive ? AppColors.primary : AppColors.textInactive,
                    fontSize: 10,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavTab {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const _NavTab({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}




