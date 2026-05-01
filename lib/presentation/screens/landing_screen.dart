import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../routes/app_routes.dart';
import '../widgets/global_talk_with_us_button.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image with sophisticated overlay
          CachedNetworkImage(
            imageUrl: 'https://images.unsplash.com/photo-1616683693504-3ea7e9ad6fec?w=1200&auto=format&fit=crop&q=90',
            fit: BoxFit.cover,
            color: Colors.black.withValues(alpha: 0.35),
            colorBlendMode: BlendMode.darken,
            placeholder: (context, url) => Container(color: Colors.black),
            errorWidget: (context, url, error) => Container(color: Colors.black),
          ),

          // Gradient overlay for better text readability
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.4),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.7),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top - MediaQuery.of(context).padding.bottom,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Top Branding
                      Padding(
                        padding: EdgeInsets.only(top: 32.h),
                        child: Column(
                          children: [
                            Icon(
                              Icons.diamond_outlined,
                              color: AppColors.accent,
                              size: 24.sp,
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              'YOUR AI FASHION ORACLE',
                              style: AppTextStyles.subtitle.copyWith(
                                color: AppColors.accent,
                                fontSize: 9.sp,
                                letterSpacing: 5.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Central Brand Identity
                      Column(
                        children: [
                          RichText(
                            text: TextSpan(
                              style: AppTextStyles.displayLarge.copyWith(
                                fontSize: 48.sp,
                                height: 1.1,
                                letterSpacing: -1,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Outfit\n',
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w300),
                                ),
                                TextSpan(
                                  text: 'Oracle',
                                  style: TextStyle(color: AppColors.accent, fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 24.h),
                          Container(
                            height: 1.5,
                            width: 60.w,
                            color: AppColors.accent.withValues(alpha: 0.6),
                          ),
                          SizedBox(height: 24.h),
                          Text(
                            'ELEGANCE MEETS INTELLIGENCE.',
                            style: AppTextStyles.slogan.copyWith(
                              color: Colors.white.withValues(alpha: 0.9),
                              letterSpacing: 2.5,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),

                      // Interactive CTA Section
                      Padding(
                        padding: EdgeInsets.only(bottom: 40.h),
                        child: Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              height: 64.h,
                              child: ElevatedButton(
                                onPressed: () => Get.toNamed(AppRoutes.signup),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.accent,
                                  foregroundColor: AppColors.primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(100.r),
                                  ),
                                  elevation: 0,
                                ),
                                child: Text(
                                  'CREATE EXCLUSIVE ACCOUNT',
                                  style: AppTextStyles.buttonPrimary.copyWith(
                                    fontSize: 12.sp,
                                    letterSpacing: 1.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 16.h),
                            SizedBox(
                              width: double.infinity,
                              height: 64.h,
                              child: OutlinedButton(
                                onPressed: () => Get.toNamed(AppRoutes.login),
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: Colors.white, width: 1.5),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(100.r),
                                  ),
                                  backgroundColor: Colors.white.withValues(alpha: 0.05),
                                ),
                                child: Text(
                                  'SIGN IN',
                                  style: AppTextStyles.buttonPrimary.copyWith(
                                    color: Colors.white,
                                    fontSize: 12.sp,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 32.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'POWERED BY GENERATIVE FASHION AI',
                                  style: AppTextStyles.subtitle.copyWith(
                                    fontSize: 8.sp,
                                    color: Colors.white.withValues(alpha: 0.5),
                                    letterSpacing: 2.0,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const GlobalTalkWithUsButton(),
        ],
      ),
    );
  }
}
