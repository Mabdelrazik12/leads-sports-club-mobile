import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class AppTypography {
  AppTypography._();

  static TextStyle get displayFont => GoogleFonts.archivo(
    fontWeight: FontWeight.w800,
    letterSpacing: -0.3,
    height: 1.16,
    color: AppColors.ink,
  );

  static TextStyle get uiFont => GoogleFonts.manrope(
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );

  // Hero headline — large, punchy
  static TextStyle get hero => GoogleFonts.archivo(
    fontSize: 42,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
    height: 0.96,
    color: Colors.white,
  );

  // Display sizes
  static TextStyle get display1 => displayFont.copyWith(fontSize: 32);
  static TextStyle get display2 => displayFont.copyWith(fontSize: 26);
  static TextStyle get display3 => displayFont.copyWith(fontSize: 22);

  // UI text
  static TextStyle get titleLg => uiFont.copyWith(fontSize: 17, fontWeight: FontWeight.w700, letterSpacing: -0.2);
  static TextStyle get titleMd => uiFont.copyWith(fontSize: 15, fontWeight: FontWeight.w700);
  static TextStyle get titleSm => uiFont.copyWith(fontSize: 13, fontWeight: FontWeight.w700);
  static TextStyle get body => uiFont.copyWith(fontSize: 15, fontWeight: FontWeight.w500);
  static TextStyle get bodyMd => uiFont.copyWith(fontSize: 14, fontWeight: FontWeight.w500);
  static TextStyle get bodySm => uiFont.copyWith(fontSize: 13, fontWeight: FontWeight.w500);
  static TextStyle get caption => uiFont.copyWith(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink3);
  static TextStyle get eyebrow => uiFont.copyWith(
    fontSize: 11,
    fontWeight: FontWeight.w800,
    letterSpacing: 1.8,
    color: AppColors.goldDeep,
  );
  static TextStyle get mono => const TextStyle(
    fontFamily: 'monospace',
    fontSize: 13,
    letterSpacing: 1.5,
    fontWeight: FontWeight.w600,
  );

  static TextTheme get textTheme => TextTheme(
    displayLarge: hero,
    displayMedium: display1,
    displaySmall: display2,
    headlineLarge: display3,
    headlineMedium: titleLg,
    headlineSmall: titleMd,
    titleLarge: titleLg,
    titleMedium: titleMd,
    titleSmall: titleSm,
    bodyLarge: body,
    bodyMedium: bodyMd,
    bodySmall: bodySm,
    labelLarge: uiFont.copyWith(fontSize: 16, fontWeight: FontWeight.w700),
    labelMedium: uiFont.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
    labelSmall: caption,
  );
}
