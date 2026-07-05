import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/core/widgets/empty_state.dart';
import 'package:voro_ai/providers/vault_provider.dart';
import 'package:voro_ai/features/document_vault/vault_lock_screen.dart';
import 'package:voro_ai/features/document_vault/widgets/document_card.dart';

class VaultScreen extends ConsumerStatefulWidget {
  const VaultScreen({super.key});

  @override
  ConsumerState<VaultScreen> createState() => _VaultScreenState();
}

class _VaultScreenState extends ConsumerState<VaultScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vault = ref.read(vaultProvider);
      if (!vault.isLocked) {
        ref.read(vaultProvider.notifier).loadDocuments();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final vault = ref.watch(vaultProvider);

    if (vault.isLocked) {
      return VaultLockScreen(
        onUnlocked: () {
          ref.read(vaultProvider.notifier).unlock('1234');
        },
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingL),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppDimensions.spacingL),
                    Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                          ),
                          child: const Icon(
                            Icons.shield_rounded,
                            color: AppColors.primary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: AppDimensions.spacingL),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppStrings.documentVault,
                              style: AppTypography.headlineLarge,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppStrings.vaultDescription,
                              style: AppTypography.bodyMedium.copyWith(
                                color: AppColors.textInactive,
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: -0.1, end: 0),

                    const SizedBox(height: AppDimensions.spacingXL),

                    // Lock button
                    GestureDetector(
                      onTap: () => ref.read(vaultProvider.notifier).lock(),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingL,
                          vertical: AppDimensions.paddingS,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.danger.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                          border: Border.all(
                            color: AppColors.danger.withOpacity(0.3),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.lock_rounded,
                              color: AppColors.danger,
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Lock Vault',
                              style: AppTypography.labelMedium.copyWith(
                                color: AppColors.danger,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 300.ms, delay: 100.ms),
                  ],
                ),
              ),
            ),

            // Documents list
            if (vault.documents.isEmpty)
              SliverFillRemaining(
                child: EmptyState(
                  icon: Icons.folder_special_rounded,
                  title: AppStrings.emptyVault,
                  description: AppStrings.emptyVaultDesc,
                  actionLabel: AppStrings.addDocument,
                  onAction: () => context.push('/add-document'),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingL,
                ),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final doc = vault.documents[index];
                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppDimensions.spacingM,
                        ),
                        child: DocumentCard(
                          document: doc,
                          onTap: () => context.push('/document/${doc.id}'),
                        ),
                      )
                          .animate()
                          .fadeIn(
                            duration: 300.ms,
                            delay: (index * AppDimensions.animStaggerDelay).ms,
                          )
                          .slideX(begin: 0.05, end: 0);
                    },
                    childCount: vault.documents.length,
                  ),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: vault.documents.isNotEmpty
          ? FloatingActionButton(
              onPressed: () => context.push('/add-document'),
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.add_rounded, color: Colors.white),
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 400.ms)
                .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1))
          : null,
    );
  }
}




