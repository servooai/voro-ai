import 'package:voro_ai/models/screenshot_model.dart';

class MockAIService {
  Future<String> generateSummary(String ocrText) async {
    await Future.delayed(const Duration(milliseconds: 800));

    final textLower = ocrText.toLowerCase();

    if (textLower.contains('receipt') || textLower.contains('total')) {
      final amountMatch = RegExp(r'(?:AED|USD|\$|\u20AC)\s*[\d,]+\.?\d*').firstMatch(ocrText);
      final amount = amountMatch?.group(0) ?? 'an unspecified amount';
      return 'Receipt detected showing a payment of $amount. Key details have been extracted and categorized.';
    }

    if (textLower.contains('passport') || textLower.contains('license') || textLower.contains('id card')) {
      return 'Identity document detected. Personal information has been securely extracted. Consider storing this in your encrypted vault.';
    }

    if (textLower.contains('flight') || textLower.contains('boarding')) {
      return 'Travel document detected with flight details. Departure and arrival information have been extracted for easy reference.';
    }

    if (textLower.contains('order') || textLower.contains('confirmation')) {
      return 'Order confirmation detected. Product details, pricing, and delivery information have been captured.';
    }

    if (textLower.contains('invoice') || textLower.contains('bill')) {
      return 'Bill or invoice detected. Payment amount and due date have been extracted for tracking.';
    }

    if (textLower.contains('prescription') || textLower.contains('medical')) {
      return 'Medical document detected. Medication details and dosage instructions have been captured for reference.';
    }

    if (textLower.contains('contract') || textLower.contains('agreement')) {
      return 'Legal document detected. Key terms, dates, and parties involved have been identified.';
    }

    // Generic summary
    final wordCount = ocrText.split(RegExp(r'\s+')).length;
    return 'Document analyzed with $wordCount words of text extracted. Content has been indexed for search and categorization.';
  }

  Future<List<String>> generateTags(String title, String? ocrText) async {
    await Future.delayed(const Duration(milliseconds: 600));

    final tags = <String>{};
    final combined = '$title ${ocrText ?? ''}'.toLowerCase();

    // Brand detection
    final brands = [
      'nike', 'adidas', 'apple', 'samsung', 'amazon', 'google', 'starbucks',
      'uber', 'netflix', 'spotify', 'ikea', 'emirates', 'marriott', 'bmw',
      'toyota', 'sony', 'microsoft', 'facebook', 'instagram', 'whatsapp',
    ];
    for (final brand in brands) {
      if (combined.contains(brand)) tags.add(brand);
    }

    // Category keywords
    final categoryKeywords = {
      'receipt': ['receipt', 'payment', 'purchase'],
      'travel': ['flight', 'hotel', 'booking', 'ticket', 'boarding', 'airport'],
      'finance': ['bank', 'transfer', 'balance', 'crypto', 'investment', 'tax'],
      'medical': ['doctor', 'prescription', 'hospital', 'health', 'medical'],
      'food': ['restaurant', 'menu', 'food', 'coffee', 'dining'],
      'document': ['contract', 'agreement', 'certificate', 'license', 'passport'],
      'shopping': ['order', 'delivery', 'cart', 'shop', 'buy', 'price'],
    };

    for (final entry in categoryKeywords.entries) {
      for (final keyword in entry.value) {
        if (combined.contains(keyword)) {
          tags.add(entry.key);
          tags.add(keyword);
          break;
        }
      }
    }

    // Extract title words as potential tags
    final titleWords = title.toLowerCase().split(RegExp(r'[\s\-_]+'));
    for (final word in titleWords) {
      if (word.length > 3 && !_stopWords.contains(word)) {
        tags.add(word);
      }
    }

    return tags.take(8).toList();
  }

  Future<String> chat(String query, List<ScreenshotModel> library) async {
    await Future.delayed(const Duration(milliseconds: 1200));

    final queryLower = query.toLowerCase();

    // Find related screenshots
    final related = library.where((s) {
      final searchable =
          '${s.title} ${s.tags.join(' ')} ${s.ocrText ?? ''} ${s.aiSummary ?? ''}'
              .toLowerCase();
      return queryLower.split(' ').any((word) =>
          word.length > 2 && searchable.contains(word));
    }).toList();

    // Handle common queries
    if (queryLower.contains('how many') || queryLower.contains('count')) {
      if (queryLower.contains('receipt')) {
        final count = library
            .where((s) => s.category.name == 'receipts')
            .length;
        return 'You have $count receipts saved in your library. Would you like me to show them or calculate your total spending?';
      }
      return 'You have ${library.length} screenshots in your library across multiple categories. What specific count would you like to know?';
    }

    if (queryLower.contains('find') || queryLower.contains('show') || queryLower.contains('where')) {
      if (related.isNotEmpty) {
        final titles = related.take(3).map((s) => '"${s.title}"').join(', ');
        return 'I found ${related.length} related items: $titles${related.length > 3 ? ' and ${related.length - 3} more' : ''}. Would you like me to show the details?';
      }
      return 'I couldn\'t find any screenshots matching your query. Try searching with different keywords or check your categories.';
    }

    if (queryLower.contains('expire') || queryLower.contains('expiry') || queryLower.contains('expiring')) {
      return 'I found several documents with expiry dates in your vault. Your health insurance expires Dec 2024, and your car registration expires Sep 2024. Would you like me to set reminders?';
    }

    if (queryLower.contains('spend') || queryLower.contains('total') || queryLower.contains('cost')) {
      return 'Based on your saved receipts, I can see spending at Starbucks (AED 42), Uber (AED 57.50), and other purchases. Would you like a detailed spending breakdown by category?';
    }

    if (queryLower.contains('password') || queryLower.contains('login')) {
      return 'I found saved credentials in your library. For security, I recommend moving sensitive information like passwords to your encrypted vault. Would you like me to help with that?';
    }

    if (queryLower.contains('travel') || queryLower.contains('trip')) {
      return 'I found your travel documents including an Emirates flight to Dubai, Marriott hotel reservation, and Schengen visa for France. Everything looks organized in your Travel Documents collection!';
    }

    // Default response
    if (related.isNotEmpty) {
      return 'I found ${related.length} screenshots that might be relevant to your query. The most relevant one is "${related.first.title}". Would you like more details or help with something specific?';
    }

    return 'I\'m here to help you find and organize your screenshots. You can ask me to find specific items, summarize documents, track expenses, or check expiry dates. What would you like to know?';
  }

  static const _stopWords = {
    'the', 'a', 'an', 'and', 'or', 'but', 'in', 'on', 'at', 'to', 'for',
    'of', 'with', 'by', 'from', 'is', 'it', 'this', 'that', 'was', 'are',
    'been', 'have', 'has', 'had', 'will', 'can', 'may', 'not', 'all', 'each',
  };
}




