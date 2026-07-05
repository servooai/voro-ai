import 'package:flutter/material.dart';
import 'package:voro_ai/core/constants/app_enums.dart';

class CategoryModel {
  final ScreenshotCategory category;
  final int count;
  final Color color;

  const CategoryModel({
    required this.category,
    required this.count,
    required this.color,
  });

  static Color getColorForCategory(ScreenshotCategory category) {
    switch (category) {
      case ScreenshotCategory.screenshots:
        return const Color(0xFF6C63FF);
      case ScreenshotCategory.receipts:
        return const Color(0xFF4CAF50);
      case ScreenshotCategory.shopping:
        return const Color(0xFFFF6B6B);
      case ScreenshotCategory.cards:
        return const Color(0xFFFFB74D);
      case ScreenshotCategory.ids:
        return const Color(0xFF42A5F5);
      case ScreenshotCategory.passport:
        return const Color(0xFF26A69A);
      case ScreenshotCategory.driverLicense:
        return const Color(0xFF7E57C2);
      case ScreenshotCategory.documents:
        return const Color(0xFF78909C);
      case ScreenshotCategory.pdfs:
        return const Color(0xFFEF5350);
      case ScreenshotCategory.tickets:
        return const Color(0xFFAB47BC);
      case ScreenshotCategory.work:
        return const Color(0xFF5C6BC0);
      case ScreenshotCategory.study:
        return const Color(0xFF29B6F6);
      case ScreenshotCategory.chats:
        return const Color(0xFF66BB6A);
      case ScreenshotCategory.locations:
        return const Color(0xFFFF7043);
      case ScreenshotCategory.food:
        return const Color(0xFFFFA726);
      case ScreenshotCategory.finance:
        return const Color(0xFF26C6DA);
      case ScreenshotCategory.health:
        return const Color(0xFFEC407A);
      case ScreenshotCategory.favorites:
        return const Color(0xFFFFCA28);
    }
  }
}




