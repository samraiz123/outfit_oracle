// onboarding_screen.dart
// Displays a 3-slide introduction to the Outfit Oracle app.
// Each slide explains a key feature. After completion, marks onboarding
// as seen in SharedPreferences and navigates to the login screen.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../routes/app_routes.dart';
import '../widgets/custom_button.dart';

/// [OnboardingScreen] shows 3 pages highlighting key app features.
/// User can swipe through or skip. Completing marks onboarding as seen.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  /// PageView controller to track and control the current slide.
  final PageController _pageController = PageController();

  /// Current page index (0-based).
  int _currentPage = 0;

  /// Data for each onboarding slide: icon, title, description.
  final List<_OnboardingData> _slides = const [
    _OnboardingData(
      icon: Icons.camera_alt_rounded,
      title: AppStrings.onboardingTitle1,
      description: AppStrings.onboardingDesc1,
    ),
    _OnboardingData(
      icon: Icons.palette_rounded,
      title: AppStrings.onboardingTitle2,
      description: AppStrings.onboardingDesc2,
    ),
    _OnboardingData(
      icon: Icons.checkroom_rounded,
      title: AppStrings.onboardingTitle3,
      description: AppStrings.onboardingDesc3,
    ),
  ];

  /// Marks onboarding as completed and navigates to the login screen.
  Future<void> _completeOnboarding() async {
    // Persist that onboarding has been seen
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_seen', true);

    // Navigate to login and clear the stack
    Get.offAllNamed(AppRoutes.login);
  }

  /// Advances to the next page, or completes if on the last page.
  void _nextPage() {
    if (_currentPage < _slides.length - 1) {
      // Animate to the next slide
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      // Last slide — complete onboarding
      _completeOnboarding();
    }
  }

  @override
  void dispose() {
    _pageController.dispose(); // clean up controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Skip Button ─────────────────────────────────────────
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: EdgeInsets.only(top: 16.h, right: 24.w),
                child: TextButton(
                  onPressed: _completeOnboarding, // skip to login
                  child: Text(
                    AppStrings.skip,
                    style: AppTextStyles.buttonSecondary,
                  ),
                ),
              ),
            ),

            // ── Page View ───────────────────────────────────────────
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (index) {
                  // Update the current page indicator
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  return _buildSlide(_slides[index]); // build each slide
                },
              ),
            ),

            // ── Slogan ──────────────────────────────────────────────
            Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Text(
                AppStrings.slogan.toUpperCase(),
                style: AppTextStyles.slogan.copyWith(
                  fontSize: 11.sp,
                  color: AppColors.textHint,
                ),
              ),
            ),

            // ── Dot Indicators ──────────────────────────────────────
            Padding(
              padding: EdgeInsets.only(bottom: 24.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _slides.length,
                  (index) => _buildDot(index), // build each dot
                ),
              ),
            ),

            // ── Next / Get Started Button ───────────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.w),
              child: CustomButton(
                text: _currentPage == _slides.length - 1
                    ? AppStrings.getStarted // last slide
                    : AppStrings.next, // other slides
                onPressed: _nextPage,
                icon: _currentPage == _slides.length - 1
                    ? Icons.arrow_forward_rounded
                    : null,
              ),
            ),
            SizedBox(height: 32.h), // bottom spacing
          ],
        ),
      ),
    );
  }

  /// Builds a single onboarding slide with icon, title, and description.
  Widget _buildSlide(_OnboardingData data) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 40.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 60.h), // add top spacing
          // ── Icon Circle ───────────────────────────────────────────
          Container(
            width: 140.w,
            height: 140.w,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primary.withValues(alpha: 0.1),
                  AppColors.primaryLight.withValues(alpha: 0.15),
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              data.icon,
              size: 64.sp,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 48.h),

          // ── Title ─────────────────────────────────────────────────
          Text(
            data.title,
            style: AppTextStyles.onboardingTitle,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16.h),

          // ── Description ───────────────────────────────────────────
          Text(
            data.description,
            style: AppTextStyles.onboardingDesc,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 60.h), // add bottom spacing
        ],
      ),
    );
  }

  /// Builds a single dot indicator for the page position.
  /// The active dot is wider and uses the primary colour.
  Widget _buildDot(int index) {
    final bool isActive = index == _currentPage;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300), // smooth transition
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      width: isActive ? 28.w : 8.w, // active dot is wider
      height: 8.w,
      decoration: BoxDecoration(
        color: isActive ? AppColors.dotActive : AppColors.dotInactive,
        borderRadius: BorderRadius.circular(4.r),
      ),
    );
  }
}

/// Internal data class for onboarding slide content.
class _OnboardingData {
  /// Icon displayed in the circle.
  final IconData icon;

  /// Slide title text.
  final String title;

  /// Slide description text.
  final String description;

  /// Creates an [_OnboardingData] with [icon], [title], and [description].
  const _OnboardingData({
    required this.icon,
    required this.title,
    required this.description,
  });
}
