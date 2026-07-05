import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';

class OcrPanel extends StatefulWidget {
  final String text;
  final VoidCallback onCopy;
  final VoidCallback onTranslate;
  final VoidCallback onSummarize;

  const OcrPanel({
    super.key,
    required this.text,
    required this.onCopy,
    required this.onTranslate,
    required this.onSummarize,
  });

  @override
  State<OcrPanel> createState() => _OcrPanelState();
}

class _OcrPanelState extends State<OcrPanel> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        GestureDetector(
          onTap: () => setState(() => _isExpanded = !_isExpanded),
          child: Row(
            children: [
              const Icon(
                Icons.text_fields_rounded,
                color: AppColors.success,
                size: 18,
              ),
              const SizedBox(width: AppDimensions.spacingS),
              Text(AppStrings.detectedText, style: AppTypography.titleMedium),
              const Spacer(),
              AnimatedRotation(
                turns: _isExpanded ? 0.5 : 0,
                duration: const Duration(milliseconds: 200),
                child: const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColors.textInactive,
                  size: 24,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppDimensions.spacingS),

        // Text Content
        AnimatedCrossFade(
          firstChild: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            decoration: BoxDecoration(
              color: AppColors.cardSecondary,
              borderRadius: BorderRadius.circular(AppDimensions.radiusS),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              widget.text.length > 100
                  ? '${widget.text.substring(0, 100)}...'
                  : widget.text,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textSecondary,
                fontFamily: 'monospace',
                height: 1.5,
              ),
            ),
          ),
          secondChild: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            decoration: BoxDecoration(
              color: AppColors.cardSecondary,
              borderRadius: BorderRadius.circular(AppDimensions.radiusS),
              border: Border.all(color: AppColors.border),
            ),
            child: SelectableText(
              widget.text,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textSecondary,
                fontFamily: 'monospace',
                height: 1.5,
              ),
            ),
          ),
          crossFadeState: _isExpanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 300),
        ),

        const SizedBox(height: AppDimensions.spacingM),

        // Quick Action Buttons
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _QuickActionButton(
                icon: Icons.copy_rounded,
                label: 'Copy',
                onTap: () {
                  Clipboard.setData(ClipboardData(text: widget.text));
                  widget.onCopy();
                },
              ),
              const SizedBox(width: AppDimensions.spacingS),
              _QuickActionButton(
                icon: Icons.translate_rounded,
                label: AppStrings.translate,
                onTap: widget.onTranslate,
              ),
              const SizedBox(width: AppDimensions.spacingS),
              _QuickActionButton(
                icon: Icons.auto_awesome_rounded,
                label: AppStrings.summarize,
                onTap: widget.onSummarize,
              ),
              const SizedBox(width: AppDimensions.spacingS),
              _QuickActionButton(
                icon: Icons.link_rounded,
                label: AppStrings.extractLinks,
                onTap: () {},
              ),
              const SizedBox(width: AppDimensions.spacingS),
              _QuickActionButton(
                icon: Icons.email_rounded,
                label: AppStrings.extractEmails,
                onTap: () {},
              ),
              const SizedBox(width: AppDimensions.spacingS),
              _QuickActionButton(
                icon: Icons.phone_rounded,
                label: AppStrings.extractPhones,
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingM,
          vertical: AppDimensions.paddingS,
        ),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.textSecondary, size: 14),
            const SizedBox(width: 4),
            Text(
              label,
              style: AppTypography.labelSmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}




