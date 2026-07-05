import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/features/image_viewer/widgets/metadata_panel.dart';

class ImageViewerScreen extends ConsumerStatefulWidget {
  final String imageId;

  const ImageViewerScreen({
    super.key,
    required this.imageId,
  });

  @override
  ConsumerState<ImageViewerScreen> createState() => _ImageViewerScreenState();
}

class _ImageViewerScreenState extends ConsumerState<ImageViewerScreen> {
  bool _showUI = true;

  void _toggleUI() {
    setState(() => _showUI = !_showUI);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Full Screen Image (placeholder)
          GestureDetector(
            onTap: _toggleUI,
            child: Hero(
              tag: 'screenshot_${widget.imageId}',
              child: Container(
                width: double.infinity,
                height: double.infinity,
                color: AppColors.background,
                child: Center(
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingL),
                    height: MediaQuery.of(context).size.height * 0.5,
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Center(
                      child: Icon(Icons.image_rounded, color: AppColors.textInactive, size: 80),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Top Bar
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            top: _showUI ? 0 : -100,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(
                AppDimensions.paddingS,
                MediaQuery.of(context).padding.top + AppDimensions.paddingS,
                AppDimensions.paddingS,
                AppDimensions.paddingS,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.background.withOpacity(0.9),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.favorite_border_rounded, color: AppColors.textPrimary),
                    onPressed: () {},
                  ),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert_rounded, color: AppColors.textPrimary),
                    color: AppColors.card,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                      side: const BorderSide(color: AppColors.border),
                    ),
                    onSelected: (value) {},
                    itemBuilder: (context) => [
                      _buildMenuItem(Icons.share_rounded, 'Share', 'share'),
                      _buildMenuItem(Icons.drive_file_move_rounded, 'Move', 'move'),
                      _buildMenuItem(Icons.picture_as_pdf_rounded, 'Export PDF', 'pdf'),
                      _buildMenuItem(Icons.content_copy_rounded, 'Copy Text', 'copy'),
                      _buildMenuItem(Icons.delete_rounded, 'Delete', 'delete', isDestructive: true),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Bottom Metadata Panel
          if (_showUI)
            DraggableScrollableSheet(
              initialChildSize: 0.12,
              minChildSize: 0.08,
              maxChildSize: 0.75,
              builder: (context, scrollController) {
                return Container(
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(AppDimensions.metadataPanelRadius),
                    ),
                    border: const Border(top: BorderSide(color: AppColors.border)),
                  ),
                  child: MetadataPanel(
                    scrollController: scrollController,
                    screenshotId: widget.imageId,
                  ),
                );
              },
            ).animate().fadeIn(duration: 300.ms, delay: 200.ms).slideY(begin: 0.1, end: 0),
        ],
      ),
    );
  }

  PopupMenuItem<String> _buildMenuItem(IconData icon, String label, String value, {bool isDestructive = false}) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, color: isDestructive ? AppColors.danger : AppColors.textSecondary, size: 20),
          const SizedBox(width: AppDimensions.spacingS),
          Text(label, style: AppTypography.bodyMedium.copyWith(color: isDestructive ? AppColors.danger : AppColors.textPrimary)),
        ],
      ),
    );
  }
}




