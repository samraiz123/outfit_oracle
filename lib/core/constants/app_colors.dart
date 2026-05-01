// app_colors.dart
// Defines all color constants used throughout the Outfit Oracle app.

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ─── Brand / Primary ───────────────────────────────────────────────
  /// Deep Midnight Navy — used for primary surfaces and brand identity.
  static const Color primary = Color(0xFF0A192F);
  static const Color primaryLight = Color(0xFF172A45);
  static const Color primaryDark = Color(0xFF020C1B);

  // ─── Secondary / Accent ────────────────────────────────────────────
  /// Metallic Silk Gold — used for premium accents and call-to-actions.
  static const Color accent = Color(0xFFD4AF37);
  static const Color accentLight = Color(0xFFF1E5AC);

  // ─── Background & Surface ─────────────────────────────────────────
  /// Main scaffold background — high-end off-white.
  static const Color background = Color(0xFFF8F9FA);

  /// Card / elevated surface color.
  static const Color surface = Color(0xFFFFFFFF);

  /// Slightly tinted surface for banners (e.g. Missing pieces banner).
  static const Color surfaceTinted = Color(0xFFE5E5DE);

  // ─── Text ──────────────────────────────────────────────────────────
  /// Primary text — Deep Midnight Navy.
  static const Color textPrimary = Color(0xFF0A192F);

  /// Secondary / subtitle text.
  static const Color textSecondary = Color(0xFF4F5B62);

  /// Hint / placeholder text.
  static const Color textHint = Color(0xFFB0BEC5);

  /// Text on primary-colored backgrounds.
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // ─── Borders & Dividers ────────────────────────────────────────────
  /// Default border color.
  static const Color border = Color(0xFFCFD8DC);
  static const Color borderFocused = Color(0xFF263238);
  static const Color divider = Color(0xFFE0E0E0);

  // ─── Status ────────────────────────────────────────────────────────
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFF9A825);
  static const Color info = Color(0xFF1976D2);

  // ─── Misc ──────────────────────────────────────────────────────────
  static const Color shadow = Color(0x1A000000);
  static const Color overlay = Color(0x80000000);
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);

  static const Color bottomNavBackground = Color(0xFFFFFFFF);
  static const Color bottomNavSelected = Color(0xFF0A192F);
  static const Color bottomNavUnselected = Color(0xFF94A3B8);

  static const Color inputBackground = Color(0xFFEBF0FF); // Light blue input

  // ─── Deprecated / Old Screen Fallbacks ──────────────────────────────
  static const Color gradientStart = Color(0xFF263238);
  static const Color gradientEnd = Color(0xFF4F5B62);
  static const Color skinToneBadgeBg = Color(0xFFE0E0E0);
  static const Color dotActive = Color(0xFF263238);
  static const Color dotInactive = Color(0xFFE0E0E0);
}
