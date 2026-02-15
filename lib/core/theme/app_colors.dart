import 'package:flutter/material.dart';

/// App Color Palette
/// Primary: Olive Green (representing Beit Mahsir Trees)
/// Secondary: Gold (representing Mansour lineage & Value)
class AppColors {
  // Primary Colors - Olive Green Shades
  static const Color primaryOlive = Color(0xFF556B2F); // Dark Olive Green
  static const Color primaryOliveLight = Color(0xFF6B8E23); // Olive Drab
  static const Color primaryOliveLighter = Color(0xFF8FBC8F); // Dark Sea Green
  static const Color primaryOliveDark = Color(0xFF3D4F1F);
  
  // Secondary Colors - Gold Shades
  static const Color secondaryGold = Color(0xFFFFD700); // Gold
  static const Color secondaryGoldLight = Color(0xFFFFF8DC); // Cornsilk
  static const Color secondaryGoldDark = Color(0xFFDAA520); // Goldenrod
  static const Color secondaryBronze = Color(0xFFCD7F32);
  
  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color greyLight = Color(0xFFE0E0E0);
  static const Color greyDark = Color(0xFF616161);
  
  // Background Colors
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color cardBackgroundDark = Color(0xFF1E1E1E);
  
  // Semantic Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);
  
  // Blood Bank Theme
  static const Color bloodRed = Color(0xFFDC143C); // Crimson
  static const Color bloodRedLight = Color(0xFFFFB6C1); // Light Pink
  static const Color bloodRedDark = Color(0xFF8B0000); // Dark Red
  
  // Transaction Status Colors
  static const Color pending = Color(0xFFFFA726); // Orange
  static const Color approved = Color(0xFF66BB6A); // Green
  static const Color rejected = Color(0xFFEF5350); // Red
  
  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnSecondary = Color(0xFF000000);
  
  // Gradient Colors
  static const LinearGradient oliveGradient = LinearGradient(
    colors: [primaryOlive, primaryOliveLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient goldGradient = LinearGradient(
    colors: [secondaryGold, secondaryGoldDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient bloodGradient = LinearGradient(
    colors: [bloodRed, bloodRedDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
