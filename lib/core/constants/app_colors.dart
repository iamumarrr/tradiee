import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1A237E);
  static const Color primaryDark = Color(0xFF0D1446);
  static const Color primaryLight = Color(0xFF3949AB);
  static const Color accent = Color(0xFFFF6B35);
  static const Color accentLight = Color(0xFFFF8E53);
  static const Color background = Color(0xFFF5F7FF);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF1A1F3A);
  static const Color textSecondary = Color(0xFF8892A4);
  static const Color textHint = Color(0xFFB0B8CC);
  static const Color divider = Color(0xFFEEF0F7);
  static const Color success = Color(0xFF2ECC71);
  static const Color successBg = Color(0xFFEAFAF1);
  static const Color warning = Color(0xFFF39C12);
  static const Color error = Color(0xFFE74C3C);
  static const Color star = Color(0xFFF6C90E);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1A237E), Color(0xFF3949AB)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFFF6B35), Color(0xFFFF8E53)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF0D1446), Color(0xFF1A237E)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}