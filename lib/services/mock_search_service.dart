import 'package:voro_ai/models/screenshot_model.dart';
import 'package:voro_ai/models/search_result_model.dart';
import 'package:voro_ai/services/mock_data_service.dart';

class MockSearchService {
  List<SearchResultModel> search(
    String query,
    List<ScreenshotModel> screenshots,
  ) {
    if (query.trim().isEmpty) return [];

    final queryLower = query.toLowerCase().trim();
    final queryTerms = queryLower.split(RegExp(r'\s+'));
    final results = <SearchResultModel>[];

    for (final screenshot in screenshots) {
      double score = 0.0;
      String bestMatchField = '';
      String? bestMatchText;

      // Title matching (highest weight)
      final titleScore = _calculateMatchScore(
        screenshot.title.toLowerCase(),
        queryTerms,
      );
      if (titleScore > 0) {
        score += titleScore * 3.0;
        bestMatchField = 'title';
        bestMatchText = screenshot.title;
      }

      // Tags matching (high weight)
      final tagsText = screenshot.tags.join(' ').toLowerCase();
      final tagsScore = _calculateMatchScore(tagsText, queryTerms);
      if (tagsScore > 0) {
        score += tagsScore * 2.5;
        if (bestMatchField.isEmpty || tagsScore * 2.5 > score * 0.4) {
          bestMatchField = 'tags';
          bestMatchText = screenshot.tags
              .where(
                (tag) => queryTerms.any(
                  (term) => tag.toLowerCase().contains(term),
                ),
              )
              .join(', ');
        }
      }

      // Category matching (medium weight)
      final categoryName = screenshot.category.label.toLowerCase();
      if (queryTerms.any((term) => categoryName.contains(term))) {
        score += 2.0;
        if (bestMatchField.isEmpty) {
          bestMatchField = 'category';
          bestMatchText = screenshot.category.label;
        }
      }

      // OCR text matching (medium weight)
      if (screenshot.ocrText != null) {
        final ocrScore = _calculateMatchScore(
          screenshot.ocrText!.toLowerCase(),
          queryTerms,
        );
        if (ocrScore > 0) {
          score += ocrScore * 1.5;
          if (bestMatchField.isEmpty) {
            bestMatchField = 'ocrText';
            bestMatchText = _extractMatchContext(
              screenshot.ocrText!,
              queryTerms,
            );
          }
        }
      }

      // AI summary matching (lower weight)
      if (screenshot.aiSummary != null) {
        final summaryScore = _calculateMatchScore(
          screenshot.aiSummary!.toLowerCase(),
          queryTerms,
        );
        if (summaryScore > 0) {
          score += summaryScore * 1.0;
          if (bestMatchField.isEmpty) {
            bestMatchField = 'aiSummary';
            bestMatchText = _extractMatchContext(
              screenshot.aiSummary!,
              queryTerms,
            );
          }
        }
      }

      // Detected brands matching
      if (screenshot.detectedBrands != null) {
        final brandsText = screenshot.detectedBrands!.join(' ').toLowerCase();
        if (queryTerms.any((term) => brandsText.contains(term))) {
          score += 2.0;
          if (bestMatchField.isEmpty) {
            bestMatchField = 'detectedBrands';
            bestMatchText = screenshot.detectedBrands!.join(', ');
          }
        }
      }

      // Detected location matching
      if (screenshot.detectedLocation != null) {
        if (queryTerms.any(
          (term) => screenshot.detectedLocation!.toLowerCase().contains(term),
        )) {
          score += 1.5;
          if (bestMatchField.isEmpty) {
            bestMatchField = 'detectedLocation';
            bestMatchText = screenshot.detectedLocation;
          }
        }
      }

      if (score > 0) {
        // Normalize score to 0-1 range
        final normalizedScore = (score / (queryTerms.length * 10.0)).clamp(
          0.0,
          1.0,
        );

        results.add(
          SearchResultModel(
            screenshot: screenshot,
            relevanceScore: normalizedScore,
            matchedField: bestMatchField,
            matchedText: bestMatchText,
          ),
        );
      }
    }

    // Sort by relevance score descending
    results.sort((a, b) => b.relevanceScore.compareTo(a.relevanceScore));

    return results;
  }

  List<String> get searchSuggestions => MockDataService.getSearchSuggestions();

  double _calculateMatchScore(String text, List<String> queryTerms) {
    double score = 0.0;

    for (final term in queryTerms) {
      if (text.contains(term)) {
        score += 1.0;

        // Bonus for exact word match
        if (RegExp('\\b${RegExp.escape(term)}\\b').hasMatch(text)) {
          score += 0.5;
        }

        // Bonus for match at start
        if (text.startsWith(term)) {
          score += 0.3;
        }
      }
    }

    return score;
  }

  String? _extractMatchContext(String text, List<String> queryTerms) {
    final lines = text.split('\n');

    for (final line in lines) {
      final lineLower = line.toLowerCase();
      if (queryTerms.any((term) => lineLower.contains(term))) {
        return line.trim();
      }
    }

    return null;
  }
}




