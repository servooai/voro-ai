import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_enums.dart';
import 'package:voro_ai/models/chat_message.dart';

class ChatBubble extends StatelessWidget {
  final ChatMessage message;

  const ChatBubble({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final isUser = message.sender == ChatSender.user;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spacingM),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                color: AppColors.primary,
                size: 16,
              ),
            ),
            const SizedBox(width: AppDimensions.spacingS),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment:
                  isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingL,
                    vertical: AppDimensions.paddingM,
                  ),
                  decoration: BoxDecoration(
                    color: isUser ? AppColors.primary : AppColors.card,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(AppDimensions.radiusM),
                      topRight: const Radius.circular(AppDimensions.radiusM),
                      bottomLeft: Radius.circular(
                        isUser ? AppDimensions.radiusM : 4,
                      ),
                      bottomRight: Radius.circular(
                        isUser ? 4 : AppDimensions.radiusM,
                      ),
                    ),
                    border: isUser ? null : Border.all(color: AppColors.border),
                  ),
                  child: message.isLoading
                      ? _buildLoadingDots()
                      : Text(
                          message.content,
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.textPrimary,
                            height: 1.5,
                          ),
                        ),
                ),
                if (message.attachedScreenshots != null &&
                    message.attachedScreenshots!.isNotEmpty) ...[
                  const SizedBox(height: AppDimensions.spacingS),
                  SizedBox(
                    height: 80,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: message.attachedScreenshots!.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(width: AppDimensions.spacingS),
                      itemBuilder: (context, index) {
                        return Container(
                          width: 60,
                          height: 80,
                          decoration: BoxDecoration(
                            color: AppColors.cardSecondary,
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusS,
                            ),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.image_rounded,
                              color: AppColors.textInactive,
                              size: 20,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
                if (!message.isLoading) ...[
                  const SizedBox(height: 4),
                  Text(
                    _formatTime(message.timestamp),
                    style: AppTypography.caption.copyWith(
                      color: AppColors.textInactive,
                      fontSize: 10,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (isUser) const SizedBox(width: AppDimensions.spacingS),
        ],
      ),
    );
  }

  Widget _buildLoadingDots() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.textInactive,
              shape: BoxShape.circle,
            ),
          )
              .animate(
                onPlay: (controller) => controller.repeat(),
              )
              .fadeIn(
                duration: 400.ms,
                delay: (index * 200).ms,
              )
              .then()
              .fadeOut(
                duration: 400.ms,
              ),
        );
      }),
    );
  }

  String _formatTime(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}