// outfit_detail_screen.dart
// Shows full outfit details: topwear, bottomwear, footwear images with colors.

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../data/models/outfit_model.dart';

/// [OutfitDetailScreen] displays a single outfit with all clothing items.
class OutfitDetailScreen extends StatelessWidget {
  const OutfitDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Extract arguments passed from recommendation screen
    final Map<String, dynamic> args = Get.arguments as Map<String, dynamic>;
    final OutfitModel outfit = args['outfit'] as OutfitModel;
    final String category = args['category'] as String;
    final int index = args['index'] as int;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('${category == 'western' ? 'Western' : 'Eastern'} Outfit ${index + 1}', style: AppTextStyles.heading3),
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Get.back()),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            // ── Outfit pieces in a row ──────────────────────────────
            Row(
              children: [
                _buildPieceCard(AppStrings.topwear, outfit.topwearImg, outfit.topwearColor),
                SizedBox(width: 10.w),
                _buildPieceCard(AppStrings.bottomwear, outfit.bottomwearImg, outfit.bottomwearColor),
                SizedBox(width: 10.w),
                _buildPieceCard(AppStrings.footwear, outfit.footwearImg, null),
              ],
            ),
            SizedBox(height: 28.h),

            // ── Details Section ──────────────────────────────────────
            Text('Outfit Details', style: AppTextStyles.heading2),
            SizedBox(height: 16.h),

            // Topwear detail row
            _buildDetailRow(AppStrings.topwear, outfit.topwearColor ?? 'N/A', Icons.checkroom_rounded),
            SizedBox(height: 12.h),
            // Bottomwear detail row
            _buildDetailRow(AppStrings.bottomwear, outfit.bottomwearColor ?? 'N/A', Icons.straighten_rounded),
            SizedBox(height: 12.h),
            // Category row
            _buildDetailRow('Category', category == 'western' ? 'Western Wear' : 'Eastern Wear', Icons.style_rounded),
            SizedBox(height: 32.h),

            // ── Individual large previews ────────────────────────────
            Text('Item Previews', style: AppTextStyles.heading3),
            SizedBox(height: 16.h),
            _buildLargePreview(AppStrings.topwear, outfit.topwearImg, outfit.topwearColor),
            SizedBox(height: 16.h),
            _buildLargePreview(AppStrings.bottomwear, outfit.bottomwearImg, outfit.bottomwearColor),
            SizedBox(height: 16.h),
            _buildLargePreview(AppStrings.footwear, outfit.footwearImg, null),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }

  /// Builds a small card with image and label for the top row.
  Widget _buildPieceCard(String label, String imageUrl, String? colorLabel) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
              child: AspectRatio(
                aspectRatio: 0.8,
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(color: AppColors.shimmerBase, child: const Center(child: CircularProgressIndicator(strokeWidth: 2))),
                  errorWidget: (_, __, ___) => Container(color: AppColors.shimmerBase, child: Icon(Icons.image_not_supported_outlined, color: AppColors.textHint)),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.w),
              child: Column(children: [
                Text(
                  label,
                  style: AppTextStyles.bodySmall
                      .copyWith(fontWeight: FontWeight.w600, fontSize: 11.sp),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (colorLabel != null)
                  Text(
                    colorLabel,
                    style: AppTextStyles.bodySmall
                        .copyWith(fontSize: 10.sp, color: AppColors.textHint),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds a detail info row with icon, label, and value.
  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(children: [
        Icon(icon, size: 20.sp, color: AppColors.primary),
        SizedBox(width: 12.w),
        Text(label, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w500)),
        const Spacer(),
        Text(value, style: AppTextStyles.badge.copyWith(color: AppColors.primary)),
      ]),
    );
  }

  /// Builds a large image preview card for a single clothing piece.
  Widget _buildLargePreview(String label, String imageUrl, String? colorLabel) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              width: double.infinity,
              height: 200.h,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(height: 200.h, color: AppColors.shimmerBase, child: const Center(child: CircularProgressIndicator(strokeWidth: 2))),
              errorWidget: (_, __, ___) => Container(height: 200.h, color: AppColors.shimmerBase, child: Center(child: Icon(Icons.image_not_supported_outlined, size: 40.sp, color: AppColors.textHint))),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(children: [
              Text(label, style: AppTextStyles.heading3.copyWith(fontSize: 16.sp)),
              const Spacer(),
              if (colorLabel != null)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                  decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20.r)),
                  child: Text(colorLabel, style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
                ),
            ]),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.w),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.open_in_browser),
                label: const Text('VIEW SOURCE'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: BorderSide(color: AppColors.primary),
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                ),
                onPressed: () async {
                  final Uri url = Uri.parse(imageUrl);
                  if (!await launchUrl(url)) {
                    Get.snackbar('Error', 'Could not open the link');
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
