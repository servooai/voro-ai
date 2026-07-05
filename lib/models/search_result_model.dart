import 'package:voro_ai/models/screenshot_model.dart';

class SearchResultModel {
  final ScreenshotModel screenshot;
  final double relevanceScore;
  final String matchedField;
  final String? matchedText;

  const SearchResultModel({
    required this.screenshot,
    required this.relevanceScore,
    required this.matchedField,
    this.matchedText,
  });
}




