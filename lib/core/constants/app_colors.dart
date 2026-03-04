import 'package:flutter/material.dart';

/// Design tokens — Color palette for Bold Beauty Lounge.
class AppColors {
  AppColors._();

  // ─── Primary ──────────────────────────────────────────────
  static const Color primary = Color(0xFF8B5CF6);
  static const Color primaryLight = Color(0xFFA78BFA);
  static const Color primaryDark = Color(0xFF7C3AED);

  // ─── Secondary (Gold) ─────────────────────────────────────
  static const Color secondary = Color(0xFFF59E0B);
  static const Color secondaryLight = Color(0xFFFBBF24);

  // ─── Accent Gradient ──────────────────────────────────────
  static const Color accentPink = Color(0xFFEC4899);
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, accentPink],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
  static const LinearGradient heroOverlay = LinearGradient(
    colors: [Color(0xCC1A1025), Color(0x661A1025)],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );

  // ─── Light Theme ──────────────────────────────────────────
  static const Color backgroundLight = Color(0xFFFAF5FF);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF1F0A33);
  static const Color textSecondaryLight = Color(0xFF6B5B7B);
  static const Color dividerLight = Color(0xFFE8E0F0);

  // ─── Dark Theme ───────────────────────────────────────────
  static const Color backgroundDark = Color(0xFF1A1025);
  static const Color surfaceDark = Color(0xFF2D1F3D);
  static const Color textPrimaryDark = Color(0xFFF3E8FF);
  static const Color textSecondaryDark = Color(0xFFA89BB5);
  static const Color dividerDark = Color(0xFF3D2F50);

  // ─── Semantic ─────────────────────────────────────────────
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // ─── Glass effect ─────────────────────────────────────────
  static Color glassLight = Colors.white.withValues(alpha: 0.15);
  static Color glassDark = Colors.white.withValues(alpha: 0.08);
  static Color glassBorder = Colors.white.withValues(alpha: 0.2);
}
