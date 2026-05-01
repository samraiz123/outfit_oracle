// splash_screen.dart
// The first screen shown when the app launches.
// Displays the Outfit Oracle logo, app name, and slogan with fade animation.
// Auto-navigates based on Supabase session state.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../controllers/auth_controller.dart';
import '../../routes/app_routes.dart';

/// [SplashScreen] shows the brand identity with a fade-in animation
/// and then routes the user based on authentication state.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  /// Animation controller for the fade-in effect.
  late AnimationController _animController;

  /// Fade animation applied to logo, name, and slogan.
  late Animation<double> _fadeAnimation;

  /// Slide-up animation for the content.
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // Initialise the animation controller with 2-second duration
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    // Fade from 0 (invisible) to 1 (fully visible)
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    // Slide from below to its natural position
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animController,
        curve: const Interval(0.3, 0.8, curve: Curves.easeOut),
      ),
    );

    // Start the animation
    _animController.forward();

    // Navigate after a delay
    _navigateAfterDelay();
  }

  /// Waits briefly then routes based on verified authentication status or onboarding.
  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 3));

    final authController = Get.find<AuthController>();
    if (authController.hasVerifiedSession) {
      authController.refreshCurrentUser();
      Get.offAllNamed(AppRoutes.home);
    } else {
      // Check if onboarding has been seen
      final prefs = await SharedPreferences.getInstance();
      final bool onboardingSeen = prefs.getBool('onboarding_seen') ?? false;

      if (!onboardingSeen) {
        Get.offAllNamed(AppRoutes.onboarding);
      } else {
        Get.offAllNamed(AppRoutes.landing);
      }
    }
  }

  @override
  void dispose() {
    _animController.dispose(); // clean up the animation controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background, // warm off-white background
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation, // apply fade
          child: SlideTransition(
            position: _slideAnimation, // apply slide
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ── App Logo Icon ─────────────────────────────────────
                  Container(
                    width: 100.w,
                    height: 100.w,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.gradientStart,
                          AppColors.gradientEnd,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(24.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.checkroom_rounded, // fashion/hanger icon
                      size: 48.sp,
                      color: AppColors.textOnPrimary,
                    ),
                  ),
                  SizedBox(height: 32.h),

                  // ── App Name ──────────────────────────────────────────
                  Text(
                    AppStrings.appName,
                    style: AppTextStyles.displayLarge.copyWith(
                      color: AppColors.primary,
                      letterSpacing: 3.0,
                    ),
                  ),
                  SizedBox(height: 12.h),

                  // ── Decorative Divider ────────────────────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 30.w,
                        height: 1,
                        color: AppColors.accent,
                      ),
                      SizedBox(width: 8.w),
                      Icon(
                        Icons.diamond_outlined,
                        size: 12.sp,
                        color: AppColors.accent,
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        width: 30.w,
                        height: 1,
                        color: AppColors.accent,
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),

                  // ── Slogan ────────────────────────────────────────────
                  Text(
                    AppStrings.slogan.toUpperCase(),
                    style: AppTextStyles.slogan.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 48.h),

                  // ── Loading Indicator ─────────────────────────────────
                  SizedBox(
                    width: 24.w,
                    height: 24.w,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
