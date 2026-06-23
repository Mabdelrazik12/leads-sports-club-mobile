import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand — Leads navy + orange
  static const Color navy = Color(0xFF16243F);
  static const Color navy2 = Color(0xFF1E3257);
  static const Color navyInk = Color(0xFF0C1626);

  // Primary action / accent (orange)
  static const Color orange = Color(0xFFE8772E);
  static const Color orangeDeep = Color(0xFFC8601C);
  static const Color orangeInk = Color(0xFF0C1626);

  // Premium accent ramp (warm orange / gold)
  static const Color gold = Color(0xFFF2913E);
  static const Color goldSoft = Color(0xFFF8C79C);
  static const Color goldDeep = Color(0xFFC8601C);

  // Ink / text ramp
  static const Color ink = Color(0xFF1A2640);
  static const Color ink2 = Color(0xFF44506A);
  static const Color ink3 = Color(0xFF8A93A8);

  // Borders / lines
  static const Color line = Color(0x1F16243F);
  static const Color line2 = Color(0x0F16243F);

  // Backgrounds
  static const Color bg = Color(0xFFF4F6FA);
  static const Color bg2 = Color(0xFFE7ECF4);
  static const Color card = Color(0xFFFFFFFF);
  static const Color card2 = Color(0xFFF7F9FC);

  // Semantic
  static const Color ok = Color(0xFF1E7F5C);
  static const Color okBg = Color(0xFFDEF0E8);
  static const Color warn = Color(0xFFB5740E);
  static const Color warnBg = Color(0xFFFBEED3);
  static const Color info = Color(0xFF1E5FB0);
  static const Color infoBg = Color(0xFFE2ECF8);
  static const Color danger = Color(0xFFC23B2B);
  static const Color dangerBg = Color(0xFFF8E2DE);

  // Dark hero gradient
  static const Color heroStart = Color(0xFF1A2A47);
  static const Color heroEnd = Color(0xFF0A1322);

  static LinearGradient get navyGradient => const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [navy2, navyInk],
  );

  static RadialGradient get heroGradient => const RadialGradient(
    center: Alignment(0, -1),
    radius: 1.4,
    colors: [heroStart, heroEnd],
  );
}
