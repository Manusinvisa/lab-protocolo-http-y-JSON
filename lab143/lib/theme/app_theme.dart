// ═══════════════════════════════════════════════════════════════════
//  theme/app_theme.dart — Tema de la aplicación
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get light {
    const primaryColor = Color(0xFF2E4D9E);
    const secondaryColor = Color(0xFF1B7E4D);

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: secondaryColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF1F3864),
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        color: Colors.white,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFFE8EAF6),
        labelStyle: const TextStyle(fontSize: 11, color: Color(0xFF2E4D9E)),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
