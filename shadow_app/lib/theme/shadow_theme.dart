import 'package:material_ui/material_ui.dart';

/// Centralized Crimson Red + Deep Black cybersecurity SaaS theme for SHADOW.
class ShadowTheme {
  ShadowTheme._();

  // Deep Black & Charcoal Backgrounds
  static const Color bgDeep = Color(0xFF050508);
  static const Color bgBase = Color(0xFF08090D);
  static const Color bgSurface = Color(0xFF111217);
  static const Color bgCard = Color(0xFF17151B);
  static const Color bgCardElevated = Color(0xFF1F1A22);

  // Crimson Red & Neon Accents
  static const Color accentPrimary = Color(0xFFDC143C);
  static const Color accentBright = Color(0xFFFF304F);
  static const Color accentDeep = Color(0xFF8B001F);
  static const Color accentElectric = Color(0xFFDC143C);
  static const Color accentIndigo = Color(0xFFA30D2D);

  // Borders & Glass Highlights
  static const Color borderSubtle = Color(0xFF27212B);
  static const Color borderAccent = Color(0xFF6B1426);
  static const Color borderGlow = Color(0xFFFF304F);

  // Semantic Risk Colors (preserved)
  static const Color riskHigh = Color(0xFFFF304F);
  static const Color riskMedium = Color(0xFFFBBF24);
  static const Color riskLow = Color(0xFF10B981);
  static const Color infoCyan = Color(0xFFFF304F);

  // Text Hierarchy
  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color textSecondary = Color(0xFFA1A1AA);
  static const Color textMuted = Color(0xFF71717A);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xD91F1219),
      Color(0xD0111217),
      Color(0xDC08090D),
    ],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFF304F),
      Color(0xFFDC143C),
      Color(0xFF8B001F),
    ],
  );

  static const LinearGradient glassGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xBE17151B),
      Color(0xCC111217),
    ],
  );

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bgBase,
      colorScheme: const ColorScheme.dark(
        primary: accentPrimary,
        secondary: accentBright,
        surface: bgSurface,
        error: riskHigh,
        onPrimary: Color(0xFFF5F5F5),
        onSecondary: Color(0xFFF5F5F5),
        onSurface: textPrimary,
      ),
      cardTheme: CardThemeData(
        color: bgCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: borderSubtle),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: bgDeep.withValues(alpha: 0.90),
        hintStyle: const TextStyle(color: textMuted, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: accentBright, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentPrimary,
          foregroundColor: textPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.6,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: bgCard,
        selectedColor: accentPrimary.withValues(alpha: 0.22),
        side: const BorderSide(color: borderSubtle),
        labelStyle: const TextStyle(fontSize: 12.5, color: textSecondary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: bgCardElevated,
        contentTextStyle: const TextStyle(color: textPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: borderAccent),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      dividerTheme: const DividerThemeData(
        color: borderSubtle,
        thickness: 1,
      ),
    );
  }
}
