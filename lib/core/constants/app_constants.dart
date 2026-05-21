import 'package:flutter/material.dart';

/// Constantes de design et couleurs de l'application
class AppColors {
  // Primary Green Theme
  static const Color darkGreen = Color(0xFF1B5E20);
  static const Color primaryGreen = Color(0xFF2E7D32);
  static const Color lightGreen = Color(0xFFC8E6C9);
  static const Color paleGreen = Color(0xFFF1F8E9);

  // Secondary Colors
  static const Color red = Color(0xFFD32F2F);
  static const Color orange = Color(0xFFF57C00);
  static const Color green = Color(0xFF388E3C);

  // Neutral
  static const Color white = Colors.white;
  static const Color black = Colors.black;
}

/// Constantes de dimension
class AppDimensions {
  static const double paddingXSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double padding = 16.0;
  static const double paddingMedium = 20.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  static const double borderRadiusSmall = 8.0;
  static const double borderRadius = 12.0;
  static const double borderRadiusMedium = 16.0;
  static const double borderRadiusLarge = 20.0;

  static const double buttonHeight = 56.0;
  static const double buttonHeightSmall = 44.0;

  static const double iconSizeSmall = 18.0;
  static const double iconSize = 24.0;
  static const double iconSizeLarge = 32.0;
}

/// Constantes de durée pour animations
class AppDurations {
  static const Duration snackBar = Duration(seconds: 3);
  static const Duration snackBarShort = Duration(seconds: 2);
  static const Duration animation = Duration(milliseconds: 300);
  static const Duration networkTimeout = Duration(seconds: 10);
}
