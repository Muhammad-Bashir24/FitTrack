import 'package:flutter/material.dart';

/// Kinetic Obsidian design tokens and theme configuration.
class AppColors {
  AppColors._();

  // Surfaces
  static const Color background = Color(0xFF111413);
  static const Color surface = Color(0xFF151817);
  static const Color surfaceContainerLow = Color(0xFF191C1B);
  static const Color surfaceContainer = Color(0xFF1D201F);
  static const Color cardTier1 = Color(0xFF242A27);
  static const Color cardTier2 = Color(0xFF2D3531);
  static const Color surfaceBright = Color(0xFF373A39);
  static const Color inputFill = Color(0xFF1A1F1D);

  // Accents
  static const Color kineticLime = Color(0xFFB7F34A);
  static const Color kineticLimeDim = Color(0xFF9ED830);
  static const Color onPrimary = Color(0xFF151817);

  // Text & Neutrals
  static const Color textPrimary = Color(0xFFE1E3E1);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFF858D88);
  static const Color textVariant = Color(0xFFC3C9B0);

  // Borders & Dividers
  static const Color borderSubtle = Color(0x14FFFFFF); // ~8% white
  static const Color borderMedium = Color(0x1FFFFFFF); // ~12% white
  static const Color borderFaint = Color(0x0DFFFFFF); // ~5% white
  static const Color limeBorder = Color(0x4DB7F34A); // 30% lime
  static const Color limeTint = Color(0x1FB7F34A); // 12% lime

  // Semantic
  static const Color danger = Color(0xFFFF5757);
  static const Color dangerTint = Color(0x26FF5757);
  static const Color dangerBorder = Color(0x4DFF5757);
}

class AppTextStyles {
  AppTextStyles._();

  static const String fontFamily = 'Inter';

  static const TextStyle displayHero = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.w800,
    color: AppColors.textWhite,
    letterSpacing: -1.0,
    height: 1.15,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle metricLarge = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w700,
    color: AppColors.textWhite,
    letterSpacing: -0.6,
    height: 1.15,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle headlineLg = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textWhite,
    letterSpacing: -0.5,
    height: 1.2,
  );

  static const TextStyle headlineMd = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textWhite,
    letterSpacing: -0.3,
    height: 1.25,
  );

  static const TextStyle headlineSm = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textWhite,
    letterSpacing: -0.2,
    height: 1.3,
  );

  static const TextStyle bodyMd = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static const TextStyle bodySm = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
    height: 1.35,
  );

  static const TextStyle labelBold = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.4,
    height: 1.2,
  );

  static const TextStyle labelCaps = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    color: AppColors.textMuted,
    letterSpacing: 0.9,
    height: 1.2,
  );

  static const TextStyle metricUnit = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textMuted,
    letterSpacing: 0.2,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}

class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        surface: AppColors.surface,
        primary: AppColors.kineticLime,
        onPrimary: AppColors.onPrimary,
        secondary: AppColors.textMuted,
        error: AppColors.danger,
        onSurface: AppColors.textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      dividerColor: AppColors.borderFaint,
    );
  }
}
