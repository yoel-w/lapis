import 'package:flutter/material.dart';

/// Muted lapis-blue accent on a soft, light neutral background.
class AppTheme {
  AppTheme._();

  static const seed = Color(0xFF3E63DD);

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    ).copyWith(
      surface: const Color(0xFFF7F7FB),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      fontFamily: 'Roboto',
      dividerColor: const Color(0xFFE4E4EC),
      textTheme: const TextTheme(
        titleMedium: TextStyle(
          fontWeight: FontWeight.w600,
          color: Color(0xFF1F2033),
        ),
        bodyMedium: TextStyle(
          color: Color(0xFF44465A),
        ),
        bodySmall: TextStyle(
          color: Color(0xFF8A8CA3),
        ),
      ),
    );
  }
}
