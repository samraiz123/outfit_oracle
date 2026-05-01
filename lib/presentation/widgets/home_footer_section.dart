import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class HomeFooterSection extends StatelessWidget {
  const HomeFooterSection({super.key});

  Widget _buildLinkColumn(String title, List<String> items) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.subtitle.copyWith(
              fontSize: 10.sp,
              letterSpacing: 2.6,
              color: AppColors.textOnPrimary.withValues(alpha: 0.42),
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 14.h),
          for (final item in items) ...[
            Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: Text(
                item,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textOnPrimary.withValues(alpha: 0.82),
                  height: 1.25,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Container(
      width: 34.w,
      height: 34.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.textOnPrimary.withValues(alpha: 0.7),
        ),
      ),
      child: Icon(
        icon,
        size: 16.sp,
        color: AppColors.textOnPrimary.withValues(alpha: 0.88),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final footerLineColor = AppColors.textOnPrimary.withValues(alpha: 0.32);

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 30.h),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 38.h),
      color: AppColors.primary,
      child: Column(
        children: [
          Text(
            'OutfitOracle',
            style: AppTextStyles.heading2.copyWith(
              color: AppColors.textOnPrimary.withValues(alpha: 0.88),
              letterSpacing: 2.8,
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 26.w,
                height: 1,
                color: AppColors.accent.withValues(alpha: 0.45),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Icon(
                  Icons.diamond_outlined,
                  size: 11.sp,
                  color: AppColors.accent.withValues(alpha: 0.65),
                ),
              ),
              Container(
                width: 26.w,
                height: 1,
                color: AppColors.accent.withValues(alpha: 0.45),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            'Style smarter, dress better.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textOnPrimary.withValues(alpha: 0.76),
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Your AI-powered wardrobe companion.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textOnPrimary.withValues(alpha: 0.62),
            ),
          ),
          SizedBox(height: 22.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialIcon(Icons.camera_alt_outlined),
              SizedBox(width: 12.w),
              _buildSocialIcon(Icons.radio_button_checked),
              SizedBox(width: 12.w),
              _buildSocialIcon(Icons.music_note),
              SizedBox(width: 12.w),
              _buildSocialIcon(Icons.close),
            ],
          ),
          SizedBox(height: 24.h),
          Divider(color: footerLineColor, height: 1),
          SizedBox(height: 24.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLinkColumn('PRODUCT', const [
                  'Smart Wardrobe',
                  'AI Recommendations',
                  'Occasion Planner',
                  'Brand Suggestions',
                ]),
                SizedBox(width: 20.w),
                _buildLinkColumn('COMPANY', const [
                  'About Us',
                  'Careers',
                  'Style Guide',
                  'Help Center',
                ]),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          Divider(color: footerLineColor, height: 1),
          SizedBox(height: 12.h),
          Text(
            '© 2026 OutfitOracle. All rights reserved.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 10.sp,
              color: AppColors.textOnPrimary.withValues(alpha: 0.36),
            ),
          ),
          SizedBox(height: 4.h),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16.w,
            runSpacing: 8.h,
            children: [
              Text(
                'Privacy Policy',
                style: AppTextStyles.bodySmall.copyWith(
                  fontSize: 10.sp,
                  color: AppColors.textOnPrimary.withValues(alpha: 0.34),
                ),
              ),
              Text(
                'Terms of Service',
                style: AppTextStyles.bodySmall.copyWith(
                  fontSize: 10.sp,
                  color: AppColors.textOnPrimary.withValues(alpha: 0.34),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
