// outfit_card.dart
// A card widget that displays a single outfit recommendation preview.
// Shows topwear, bottomwear, and footwear images in a horizontal layout
// with optional colour labels and a "View Details" action.

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../data/models/outfit_model.dart';

/// [OutfitCard] renders a single outfit recommendation as a Material card.
/// Tapping the card or the "View Details" button triggers [onTap].
class OutfitCard extends StatelessWidget {
  /// The outfit data to display.
  final OutfitModel outfit;

  /// Index of this outfit in the list (used for label like "Outfit 1").
  final int index;

  /// Callback when the card or "View Details" is tapped.
  final VoidCallback? onTap;

  /// Creates an [OutfitCard] for the given [outfit] at [index].
  const OutfitCard({
    super.key,
    required this.outfit,
    required this.index,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // handle tap on entire card
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
          color: AppColors.surface, // white card background
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ────────────────────────────────────────────────
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
              child: Row(
                children: [
                  // Outfit number indicator
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      'Outfit ${index + 1}', // e.g. "Outfit 1"
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(), // push view details to the right
                  // View details link
                  Text(
                    AppStrings.viewDetails,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 12.sp,
                    color: AppColors.primary,
                  ),
                ],
              ),
            ),

            // ── Images Row ────────────────────────────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Row(
                children: [
                  // Topwear image
                  _buildImageTile(
                    imageUrl: outfit.topwearImg,
                    label: AppStrings.topwear,
                    colorLabel: outfit.topwearColor,
                  ),
                  SizedBox(width: 8.w), // spacing between tiles
                  // Bottomwear image
                  _buildImageTile(
                    imageUrl: outfit.bottomwearImg,
                    label: AppStrings.bottomwear,
                    colorLabel: outfit.bottomwearColor,
                  ),
                  SizedBox(width: 8.w),
                  // Footwear image
                  _buildImageTile(
                    imageUrl: outfit.footwearImg,
                    label: AppStrings.footwear,
                    colorLabel: null, // footwear colour not in API
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h), // bottom padding
          ],
        ),
      ),
    );
  }

  /// Builds a single image tile with a network image, label, and optional colour.
  ///
  /// [imageUrl] — URL of the clothing item image.
  /// [label] — category name (e.g. "Topwear").
  /// [colorLabel] — optional colour name (e.g. "Pink").
  Widget _buildImageTile({
    required String imageUrl,
    required String label,
    String? colorLabel,
  }) {
    return Expanded(
      child: Column(
        children: [
          // ── Image ─────────────────────────────────────────────────
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: AspectRatio(
              aspectRatio: 0.85, // slightly taller than wide
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover, // fill the container
                placeholder: (context, url) => Container(
                  color: AppColors.shimmerBase, // placeholder colour
                  child: Center(
                    child: SizedBox(
                      width: 20.w,
                      height: 20.w,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.shimmerBase, // fallback colour
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    color: AppColors.textHint,
                    size: 24.sp,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 6.h),

          // ── Label ─────────────────────────────────────────────────
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 10.sp,
              color: AppColors.textHint,
            ),
          ),

          // ── Color Label (if available) ────────────────────────────
          if (colorLabel != null && colorLabel.isNotEmpty)
            Text(
              colorLabel,
              style: AppTextStyles.bodySmall.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 11.sp,
                color: AppColors.textPrimary,
              ),
            ),
        ],
      ),
    );
  }
}
