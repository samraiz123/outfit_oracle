// recommendation_screen.dart
// Shows AI-generated fashion analysis results with Markdown rendering.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../controllers/recommendation_controller.dart';

/// [RecommendationScreen] displays AI-powered fashion analysis results.
class RecommendationScreen extends StatelessWidget {
  const RecommendationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final RecommendationController ctrl = Get.find<RecommendationController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppStrings.recommendationTitle,
            style: AppTextStyles.heading3),
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Re-analyze',
            onPressed: () {
              Get.back();
            },
          ),
        ],
      ),
      body: Obx(() {
        if (ctrl.analysisResult.value.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.auto_awesome_outlined,
                    size: 64.sp, color: AppColors.textHint),
                SizedBox(height: 16.h),
                Text('No analysis results yet.',
                    style: AppTextStyles.bodyMedium),
              ],
            ),
          );
        }

        return Column(
          children: [
            // ── Image Preview Header ──────────────────────────────
            if (ctrl.selectedImageBytes.value != null)
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                height: 120.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  image: DecorationImage(
                    image: MemoryImage(ctrl.selectedImageBytes.value!),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.r),
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.6),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  alignment: Alignment.bottomLeft,
                  padding: EdgeInsets.all(16.w),
                  child: Text(
                    'Your Style Analysis',
                    style: AppTextStyles.heading3
                        .copyWith(color: Colors.white, fontSize: 18.sp),
                  ),
                ),
              ),
            SizedBox(height: 8.h),

            // ── Markdown Result ─────────────────────────────────
            Expanded(
              child: Markdown(
                data: ctrl.analysisResult.value,
                padding: EdgeInsets.all(20.w),
                styleSheet: MarkdownStyleSheet(
                  h1: AppTextStyles.heading2.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 22.sp,
                  ),
                  h2: AppTextStyles.heading3.copyWith(
                    color: AppColors.primary,
                    fontSize: 18.sp,
                  ),
                  h3: AppTextStyles.heading3.copyWith(
                    fontSize: 16.sp,
                  ),
                  p: AppTextStyles.bodyMedium.copyWith(
                    height: 1.6,
                    fontSize: 14.sp,
                  ),
                  strong: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                  listBullet: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.primary,
                  ),
                  blockquoteDecoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border(
                      left: BorderSide(
                        color: AppColors.primary,
                        width: 3,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // ── Bottom Actions ────────────────────────────────────
            SafeArea(
              top: false,
              child: Container(
                padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        ctrl.resetState();
                        Get.back();
                      },
                      icon: const Icon(Icons.camera_alt_outlined),
                      label: const Text('NEW PHOTO'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: BorderSide(color: AppColors.primary),
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Get.offAllNamed('/home');
                      },
                      icon: const Icon(Icons.home_outlined),
                      label: const Text('HOME'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          ],
        );
      }),
    );
  }
}
