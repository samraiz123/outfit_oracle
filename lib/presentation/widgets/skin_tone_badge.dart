// skin_tone_badge.dart
// A small badge widget that displays the detected skin tone colour
// alongside a human-readable label (e.g. "Fair", "Medium", "Deep").

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/helpers.dart';

/// [SkinToneBadge] shows a circular colour swatch and a text label
/// derived from the provided hex colour string.
class SkinToneBadge extends StatelessWidget {
  /// The hex colour string for the skin tone (e.g. "#E5C8A6").
  final String hexColor;

  /// Creates a [SkinToneBadge] displaying the colour from [hexColor].
  const SkinToneBadge({super.key, required this.hexColor});

  @override
  Widget build(BuildContext context) {
    // Convert hex string to a Flutter Color
    final Color color = Helpers.hexToColor(hexColor);
    // Get a human-readable label for the tone
    final String label = Helpers.skinToneLabel(hexColor);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.skinToneBadgeBg, // soft background
        borderRadius: BorderRadius.circular(30.r), // pill shape
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, // shrink to content
        children: [
          // ── Colour Swatch Circle ──────────────────────────────────
          Container(
            width: 24.w,
            height: 24.w,
            decoration: BoxDecoration(
              color: color, // actual skin tone colour
              shape: BoxShape.circle, // circular swatch
              border: Border.all(
                color: AppColors.border,
                width: 1.5,
              ),
              // Subtle shadow for depth
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.3),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
          ),
          SizedBox(width: 10.w), // spacing between swatch and text

          // ── Label & Hex ───────────────────────────────────────────
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Human-readable label
              Text(
                label,
                style: AppTextStyles.badge,
              ),
              // Hex code in smaller text
              Text(
                hexColor.toUpperCase(),
                style: AppTextStyles.bodySmall.copyWith(
                  fontSize: 10.sp,
                  color: AppColors.textHint,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
