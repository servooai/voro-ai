import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/theme/app_typography.dart';

class VoroSearchBar extends StatelessWidget {
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextEditingController? controller;
  final bool autofocus;
  final bool readOnly;
  final String hint;
  final FocusNode? focusNode;

  const VoroSearchBar({
    super.key,
    this.onTap,
    this.onChanged,
    this.onSubmitted,
    this.controller,
    this.autofocus = false,
    this.readOnly = false,
    this.hint = 'Search your memory...',
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    final searchField = ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.searchBarRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: AppDimensions.searchBarHeight,
          decoration: BoxDecoration(
            gradient: AppColors.glassGradient,
            borderRadius:
                BorderRadius.circular(AppDimensions.searchBarRadius),
            border: Border.all(
              color: AppColors.border.withOpacity(0.5),
              width: 1.0,
            ),
          ),
          child: Row(
            children: [
              const SizedBox(width: 16.0),
              Icon(
                Icons.search_rounded,
                color: AppColors.textInactive,
                size: AppDimensions.iconL,
              ),
              const SizedBox(width: 12.0),
              Expanded(
                child: readOnly
                    ? Text(
                        hint,
                        style: AppTypography.searchInput.copyWith(
                          color: AppColors.textInactive,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      )
                    : TextField(
                        controller: controller,
                        focusNode: focusNode,
                        autofocus: autofocus,
                        onChanged: onChanged,
                        onSubmitted: onSubmitted,
                        style: AppTypography.searchInput,
                        cursorColor: AppColors.primary,
                        decoration: InputDecoration(
                          hintText: hint,
                          hintStyle: AppTypography.searchInput.copyWith(
                            color: AppColors.textInactive,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          isDense: true,
                        ),
                      ),
              ),
              const SizedBox(width: 16.0),
            ],
          ),
        ),
      ),
    );

    if (readOnly && onTap != null) {
      return GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: searchField,
      );
    }

    return searchField;
  }
}




