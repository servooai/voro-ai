import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:voro_ai/core/constants/app_enums.dart';
import 'package:voro_ai/models/chat_message.dart';
import 'package:voro_ai/models/screenshot_model.dart';
import 'package:voro_ai/services/mock_data_service.dart';

class AssistantNotifier extends StateNotifier<List<ChatMessage>> {
  final MockDataService _dataService;

  AssistantNotifier(this._dataService) : super([]);

  Future<void> sendMessage(String content) async {
    if (content.trim().isEmpty) return;

    // Add user message
    final userMessage = ChatMessage(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      content: content,
      sender: ChatSender.user,
      timestamp: DateTime.now(),
    );
    state = [...state, userMessage];

    // Add loading indicator
    final loadingMessage = ChatMessage(
      id: 'msg_loading_${DateTime.now().millisecondsSinceEpoch}',
      content: '',
      sender: ChatSender.assistant,
      timestamp: DateTime.now(),
      isLoading: true,
    );
    state = [...state, loadingMessage];

    // Simulate AI response
    await Future.delayed(const Duration(milliseconds: 1500));

    // Remove loading and add response
    state = state.where((m) => !m.isLoading).toList();

    final response = await _generateResponse(content);
    final assistantMessage = ChatMessage(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}_ai',
      content: response,
      sender: ChatSender.assistant,
      timestamp: DateTime.now(),
    );
    state = [...state, assistantMessage];
  }

  Future<String> _generateResponse(String query) async {
    final lowerQuery = query.toLowerCase();
    final screenshots = await _dataService.getScreenshots();

    // Search through screenshots for relevant content
    final matches = screenshots.where((s) {
      final matchesSummary =
          s.aiSummary?.toLowerCase().contains(lowerQuery) ?? false;
      final matchesText =
          s.ocrText?.toLowerCase().contains(lowerQuery) ?? false;
      final matchesTags =
          s.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
      final matchesTitle =
          s.title.toLowerCase().contains(lowerQuery);
      return matchesSummary || matchesText || matchesTags || matchesTitle;
    }).toList();

    if (matches.isNotEmpty) {
      final match = matches.first;
      return 'I found something relevant in your library!\n\n'
          '${match.category.emoji} **${match.category.label}**\n'
          '${match.aiSummary ?? "No summary available."}\n\n'
          'Detected text:\n"${match.ocrText ?? "N/A"}"\n\n'
          'I found ${matches.length} related item${matches.length > 1 ? "s" : ""} in total.';
    }

    // Default responses for common queries
    if (lowerQuery.contains('help') || lowerQuery.contains('what can you do')) {
      return 'I can help you with:\n\n'
          '- **Search** your screenshots by content, text, or category\n'
          '- **Summarize** information from your saved items\n'
          '- **Find** receipts, tickets, or any saved documents\n'
          '- **Organize** your library with smart suggestions\n\n'
          'Just ask me anything about your screenshots!';
    }

    if (lowerQuery.contains('receipt') || lowerQuery.contains('spending')) {
      return 'Looking at your receipts, I found recent purchases:\n\n'
          '- Amazon wireless headphones: \$79.99\n\n'
          'Would you like me to search for more specific receipts?';
    }

    return 'I searched your library but couldn\'t find an exact match for "$query". '
        'Try asking about specific items like receipts, tickets, work notes, or any text you remember seeing in a screenshot.';
  }

  void clearChat() {
    state = [];
  }
}

final assistantProvider =
    StateNotifierProvider<AssistantNotifier, List<ChatMessage>>((ref) {
  return AssistantNotifier(MockDataService());
});




