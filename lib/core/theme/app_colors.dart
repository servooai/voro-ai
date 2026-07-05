import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Backgrounds
  static const Color background = Color(0xFF050505);
  static const Color card = Color(0xFF111111);
  static const Color cardSecondary = Color(0xFF181818);
  static const Color surface = Color(0xFF0A0A0A);
  
  // Borders
  static const Color border = Color(0xFF262626);
  static const Color borderLight = Color(0xFF333333);
  static const Color borderSubtle = Color(0xFF1A1A1A);
  
  // Accent
  static const Color primary = Color(0xFF6D5DFB);
  static const Color primaryLight = Color(0xFF8B7BFF);
  static const Color primaryDark = Color(0xFF5A4AE0);
  static const Color primaryGlow = Color(0x336D5DFB);
  
  // Status
  static const Color success = Color(0xFF23D18B);
  static const Color warning = Color(0xFFF6C343);
  static const Color danger = Color(0xFFFF5C5C);
  
  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB5B5B5);
  static const Color textInactive = Color(0xFF707070);
  static const Color textHint = Color(0xFF555555);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight],
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF161616),
      Color(0xFF111111),
    ],
  );
  
  static const LinearGradient glassGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x1AFFFFFF),
      Color(0x0DFFFFFF),
    ],
  );
  
  // Shimmer
  static const Color shimmerBase = Color(0xFF1A1A1A);
  static const Color shimmerHighlight = Color(0xFF2A2A2A);
  
  // Category Colors
  static const Color categoryScreenshots = Color(0xFF6D5DFB);
  static const Color categoryReceipts = Color(0xFF23D18B);
  static const Color categoryShopping = Color(0xFFFF6B9D);
  static const Color categoryCards = Color(0xFFF6C343);
  static const Color categoryIDs = Color(0xFF4ECDC4);
  static const Color categoryPassport = Color(0xFF45B7D1);
  static const Color categoryDriverLicense = Color(0xFFFF8A5C);
  static const Color categoryDocuments = Color(0xFF96CEB4);
  static const Color categoryPDFs = Color(0xFFFF5C5C);
  static const Color categoryTickets = Color(0xFFDDA0DD);
  static const Color categoryWork = Color(0xFF6C7CE0);
  static const Color categoryStudy = Color(0xFF98D8C8);
  static const Color categoryChats = Color(0xFF7EC8E3);
  static const Color categoryLocations = Color(0xFFE8A87C);
  static const Color categoryFood = Color(0xFFFF6B6B);
  static const Color categoryFinance = Color(0xFF4CAF50);
  static const Color categoryHealth = Color(0xFFE91E63);
  static const Color categoryFavorites = Color(0xFFFFD700);
}




