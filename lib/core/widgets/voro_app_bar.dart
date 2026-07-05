import 'package:flutter/material.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';

class VoroAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showBack;
  final List<Widget>? actions;
  final bool transparent;
  final Widget? titleWidget;
  final VoidCallback? onBackPressed;

  const VoroAppBar({
    super.key,
    this.title,
    this.showBack = false,
    this.actions,
    this.transparent = false,
    this.titleWidget,
    this.onBackPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56.0);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: transparent ? Colors.transparent : AppColors.background,
        border: transparent
            ? null
            : Border(
                bottom: BorderSide(
                  color: AppColors.border.withOpacity(0.5),
                  width: 0.5,
                ),
              ),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: preferredSize.height,
          child: Row(
            children: [
              // Leading / Back button
              if (showBack)
                GestureDetector(
                  onTap: onBackPressed ?? () => Navigator.of(context).pop(),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    width: 56,
                    height: 56,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: AppColors.textPrimary,
                      size: 20,
                    ),
                  ),
                )
              else
                const SizedBox(width: 16),

              // Title
              Expanded(
                child: titleWidget ??
                    (title != null
                        ? Text(
                            title!,
                            style: AppTypography.headlineSmall,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        : const SizedBox.shrink()),
              ),

              // Actions
              if (actions != null && actions!.isNotEmpty)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: actions!,
                )
              else
                SizedBox(width: showBack ? 56 : 16),
            ],
          ),
        ),
      ),
    );
  }
}




