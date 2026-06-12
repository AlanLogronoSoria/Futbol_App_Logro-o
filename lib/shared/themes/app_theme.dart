import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFFF2CA50);
  static const Color primaryContainer = Color(0xFFD4AF37);
  static const Color primaryFixed = Color(0xFFFFE088);
  static const Color primaryFixedDim = Color(0xFFE9C349);
  static const Color onPrimary = Color(0xFF3C2F00);
  static const Color background = Color(0xFF0D1321);
  static const Color surface = Color(0xFF0D1321);
  static const Color surfaceContainer = Color(0xFF19202D);
  static const Color surfaceContainerHigh = Color(0xFF232A38);
  static const Color surfaceContainerHighest = Color(0xFF2E3543);
  static const Color surfaceVariant = Color(0xFF2E3543);
  static const Color onBackground = Color(0xFFDCE2F5);
  static const Color onSurface = Color(0xFFDCE2F5);
  static const Color onSurfaceVariant = Color(0xFFD0C5AF);
  static const Color outline = Color(0xFF99907C);
  static const Color outlineVariant = Color(0xFF4D4635);
  static const Color error = Color(0xFFFFB4AB);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color secondary = Color(0xFFB4C6F4);

  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.dark(
      primary: primary,
      onPrimary: onPrimary,
      primaryContainer: primaryContainer,
      secondary: secondary,
      onSecondary: const Color(0xFF1D2F55),
      secondaryContainer: const Color(0xFF34466D),
      tertiary: const Color(0xFFE2CE84),
      onTertiary: const Color(0xFF3A3000),
      tertiaryContainer: const Color(0xFFC5B26B),
      error: error,
      onError: const Color(0xFF690005),
      errorContainer: errorContainer,
      onErrorContainer: const Color(0xFFFFDAD6),
      surface: surface,
      onSurface: onSurface,
      surfaceContainerHighest: surfaceContainerHighest,
      onSurfaceVariant: onSurfaceVariant,
      outline: outline,
      outlineVariant: outlineVariant,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      fontFamily: 'Roboto',
      appBarTheme: AppBarTheme(
        backgroundColor: surface.withValues(alpha: 0.95),
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          color: primary,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: 3,
          shadows: [
            Shadow(
              color: primaryContainer.withValues(alpha: 0.4),
              blurRadius: 15,
            ),
          ],
        ),
        iconTheme: const IconThemeData(color: onSurfaceVariant),
      ),
      cardTheme: CardThemeData(
        color: surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 0,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 48,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
          color: onBackground,
        ),
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: onBackground,
        ),
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: onBackground,
        ),
        titleMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: onBackground,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: onSurfaceVariant,
        ),
        labelLarge: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
          color: onSurfaceVariant,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surfaceContainerHighest.withValues(alpha: 0.9),
        selectedItemColor: primary,
        unselectedItemColor: onSurfaceVariant,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
