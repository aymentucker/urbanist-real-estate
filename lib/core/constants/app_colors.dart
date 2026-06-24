import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color background = Color(0xFFF5F5F3);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF0F0EF);
  static const Color textPrimary = Color(0xFF101010);
  static const Color textSecondary = Color(0xFF6F6F6F);
  static const Color textTertiary = Color(0xFFA1A0A0);
  static const Color stroke = Color(0xFFE9E9E7);
  static const Color black = Color(0xFF000000);
  static const Color success = Color(0xFFC9F24C);
  static const Color danger = Color(0xFFFF4949);
  static const Color orange = Color(0xFFFF9270);
  static const Color blue = Color(0xFFACCEE9);
  static const Color yellow = Color(0xFFFFE784);
  static const Color mapGreen = Color(0xFFBFEFD1);

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF9270), Color(0xFFFFE784), Color(0xFFC9F24C)],
  );

  static const LinearGradient softAccentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFD0BF), Color(0xFFFFF1A7), Color(0xFFD9FF64)],
  );

  static LinearGradient glassGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Colors.white.withOpacity(.62),
      Colors.white.withOpacity(.28),
    ],
  );
}
