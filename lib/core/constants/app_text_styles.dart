import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens — Typography scale using Outfit font.
class AppTextStyles {
  AppTextStyles._();

  static TextStyle _outfit({
    required double size,
    required FontWeight weight,
    Color? color,
    double? height,
  }) {
    return GoogleFonts.outfit(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }

  // ─── Headlines ────────────────────────────────────────────
  static TextStyle headlineLarge({Color? color}) => _outfit(
        size: 32,
        weight: FontWeight.w700,
        color: color,
        height: 1.2,
      );

  static TextStyle headlineMedium({Color? color}) => _outfit(
        size: 24,
        weight: FontWeight.w600,
        color: color,
        height: 1.3,
      );

  static TextStyle headlineSmall({Color? color}) => _outfit(
        size: 20,
        weight: FontWeight.w600,
        color: color,
        height: 1.3,
      );

  // ─── Body ─────────────────────────────────────────────────
  static TextStyle bodyLarge({Color? color}) => _outfit(
        size: 16,
        weight: FontWeight.w400,
        color: color,
        height: 1.5,
      );

  static TextStyle bodyMedium({Color? color}) => _outfit(
        size: 14,
        weight: FontWeight.w400,
        color: color,
        height: 1.5,
      );

  static TextStyle bodySmall({Color? color}) => _outfit(
        size: 12,
        weight: FontWeight.w400,
        color: color,
        height: 1.4,
      );

  // ─── Labels ───────────────────────────────────────────────
  static TextStyle labelLarge({Color? color}) => _outfit(
        size: 16,
        weight: FontWeight.w500,
        color: color,
      );

  static TextStyle labelMedium({Color? color}) => _outfit(
        size: 14,
        weight: FontWeight.w500,
        color: color,
      );

  static TextStyle labelSmall({Color? color}) => _outfit(
        size: 12,
        weight: FontWeight.w500,
        color: color,
      );

  // ─── Special ──────────────────────────────────────────────
  static TextStyle price({Color? color}) => _outfit(
        size: 18,
        weight: FontWeight.w700,
        color: color,
      );

  static TextStyle buttonText({Color? color}) => _outfit(
        size: 16,
        weight: FontWeight.w600,
        color: color ?? Colors.white,
      );
}
