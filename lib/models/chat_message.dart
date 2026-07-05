import 'package:voro_ai/core/constants/app_enums.dart';
import 'package:voro_ai/models/screenshot_model.dart';

class ChatMessage {
  final String id;
  final String content;
  final ChatSender sender;
  final DateTime timestamp;
  final List<ScreenshotModel>? attachedScreenshots;
  final bool isLoading;

  const ChatMessage({
    required this.id,
    required this.content,
    required this.sender,
    required this.timestamp,
    this.attachedScreenshots,
    this.isLoading = false,
  });

  ChatMessage copyWith({
    String? id,
    String? content,
    ChatSender? sender,
    DateTime? timestamp,
    List<ScreenshotModel>? attachedScreenshots,
    bool? isLoading,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      content: content ?? this.content,
      sender: sender ?? this.sender,
      timestamp: timestamp ?? this.timestamp,
      attachedScreenshots: attachedScreenshots ?? this.attachedScreenshots,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}




