// app_text_styles.dart
// Defines all text styles used throughout the Outfit Oracle app.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  // ─── Display / Hero (Serif) ─────────────────────────────────────────
  static TextStyle displayLarge = GoogleFonts.cormorantGaramond(
    fontSize: 36.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    letterSpacing: 1.5,
  );

  static TextStyle slogan = GoogleFonts.jost(
    fontSize: 10.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    letterSpacing: 3.0,
  );

  // ─── Headings (Serif) ──────────────────────────────────────────────
  static TextStyle heading1 = GoogleFonts.cormorantGaramond(
    fontSize: 32.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    height: 1.2,
  );

  static TextStyle heading2 = GoogleFonts.cormorantGaramond(
    fontSize: 24.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    height: 1.2,
  );

  static TextStyle heading3 = GoogleFonts.cormorantGaramond(
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.2,
  );

  // ─── Body (Sans Serif) ─────────────────────────────────────────────
  static TextStyle bodyLarge = GoogleFonts.jost(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle bodyMedium = GoogleFonts.jost(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  static TextStyle bodySmall = GoogleFonts.jost(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  // ─── Buttons ───────────────────────────────────────────────────────
  static TextStyle buttonPrimary = GoogleFonts.jost(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.textOnPrimary,
    letterSpacing: 2.0,
  );

  static TextStyle buttonSecondary = GoogleFonts.jost(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.primary,
    letterSpacing: 1.0,
  );

  // ─── Input ─────────────────────────────────────────────────────────
  static TextStyle input = GoogleFonts.jost(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );

  static TextStyle inputLabel = GoogleFonts.jost(
    fontSize: 11.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    letterSpacing: 2.0,
  );

  static TextStyle inputHint = GoogleFonts.jost(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textHint,
  );

  // ─── Navigation ────────────────────────────────────────────────────
  static TextStyle navLabel = GoogleFonts.jost(
    fontSize: 10.sp,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.0,
  );

  // ─── Badge / Chip ──────────────────────────────────────────────────
  static TextStyle badge = GoogleFonts.jost(
    fontSize: 11.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    letterSpacing: 1.5,
  );
  
  static TextStyle subtitle = GoogleFonts.jost(
    fontSize: 11.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    letterSpacing: 2.0,
  );

  static const TextStyle errorText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.error,
  );

  static TextStyle tabLabel = GoogleFonts.jost(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static TextStyle onboardingTitle = GoogleFonts.cormorantGaramond(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static TextStyle onboardingDesc = GoogleFonts.jost(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );
}
