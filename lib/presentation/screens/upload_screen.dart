// upload_screen.dart
// Allows user to pick a photo from camera or gallery, preview it, and analyze with AI.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../controllers/recommendation_controller.dart';
import '../widgets/custom_button.dart';

/// [UploadScreen] lets the user capture or select a photo then analyze it.
class UploadScreen extends StatelessWidget {
  const UploadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final RecommendationController ctrl = Get.find<RecommendationController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppStrings.uploadTitle, style: AppTextStyles.heading3),
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () {
            ctrl.clearSelectedImage();
            Get.back();
          },
        ),
      ),
      body: Obx(() {
        // Show loading overlay while analyzing
        if (ctrl.isLoading.value) {
          return _buildAnalyzingState();
        }

        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                SizedBox(height: 16.h),
                // Instructions text
                Text(AppStrings.uploadInstructions,
                    style: AppTextStyles.bodyMedium,
                    textAlign: TextAlign.center),
                SizedBox(height: 24.h),

                // Image preview or picker options
                if (ctrl.selectedImageBytes.value != null) ...[
                  // ── Image Preview ─────────────────────────────────────
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: Image.memory(
                      ctrl.selectedImageBytes.value!,
                      width: double.infinity,
                      height: 350.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  // Analyze button
                  CustomButton(
                    text: AppStrings.confirmAndAnalyze,
                    onPressed: () => ctrl.analyzeImage(),
                    icon: Icons.auto_awesome_rounded,
                  ),
                  SizedBox(height: 12.h),
                  // Retake button
                  CustomButton(
                    text: AppStrings.retakePhoto,
                    onPressed: () => ctrl.clearSelectedImage(),
                    isOutlined: true,
                    icon: Icons.refresh_rounded,
                  ),
                ] else ...[
                  // ── Pick Options ──────────────────────────────────────
                  SizedBox(height: 20.h),
                  // Camera option card
                  _buildPickOption(
                    icon: Icons.camera_alt_rounded,
                    title: AppStrings.chooseFromCamera,
                    subtitle: 'Take a new photo with your camera',
                    onTap: () => ctrl.pickFromCamera(),
                  ),
                  SizedBox(height: 16.h),
                  // Gallery option card
                  _buildPickOption(
                    icon: Icons.photo_library_rounded,
                    title: AppStrings.chooseFromGallery,
                    subtitle: 'Select an existing photo',
                    onTap: () => ctrl.pickFromGallery(),
                  ),
                ],

                // Error message display
                if (ctrl.errorMessage.value.isNotEmpty) ...[
                  SizedBox(height: 24.h),
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(children: [
                      Icon(Icons.error_outline,
                          color: AppColors.error, size: 20.sp),
                      SizedBox(width: 12.w),
                      Expanded(
                          child: Text(ctrl.errorMessage.value,
                              style: AppTextStyles.bodySmall
                                  .copyWith(color: AppColors.error))),
                    ]),
                  ),
                ],
                SizedBox(height: 32.h),
              ],
            ),
          ),
        );
      }),
    );
  }

  /// Loading state shown while AI is analyzing the photo.
  Widget _buildAnalyzingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animated progress indicator
          SizedBox(
            width: 80.w,
            height: 80.w,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
          SizedBox(height: 32.h),
          Text(
            'Analyzing Your Style...',
            style: AppTextStyles.heading3,
          ),
          SizedBox(height: 8.h),
          Text(
            'Our AI is studying your features\nto create perfect recommendations',
            style: AppTextStyles.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  /// Builds a pick option card (camera or gallery).
  Widget _buildPickOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
                color: AppColors.shadow,
                blurRadius: 8,
                offset: const Offset(0, 2))
          ],
        ),
        child: Row(children: [
          Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Icon(icon, size: 28.sp, color: AppColors.primary),
          ),
          SizedBox(width: 16.w),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(title,
                    style: AppTextStyles.heading3.copyWith(fontSize: 16.sp)),
                SizedBox(height: 4.h),
                Text(subtitle, style: AppTextStyles.bodySmall),
              ])),
          Icon(Icons.arrow_forward_ios_rounded,
              size: 16.sp, color: AppColors.textHint),
        ]),
      ),
    );
  }
}
