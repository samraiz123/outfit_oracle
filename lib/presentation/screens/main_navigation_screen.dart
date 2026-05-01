import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import 'tabs/home_tab.dart';
import 'tabs/outfits_tab.dart';
import 'tabs/brands_tab.dart';
import 'tabs/profile_tab.dart';
import 'tabs/my_wardrobe_tab.dart';
import '../controllers/auth_controller.dart';
import '../widgets/global_talk_with_us_button.dart';

class MainNavigationController extends GetxController {
  var currentIndex = 0.obs; // Home tab selected by default

  void changeTab(int index) {
    currentIndex.value = index;
  }
}

class MainNavigationScreen extends StatelessWidget {
  MainNavigationScreen({super.key});

  final MainNavigationController ctrl = Get.put(MainNavigationController());
  final AuthController authController = Get.find<AuthController>();

  final List<Widget> _tabs = [
    const HomeTab(),
    const OutfitsTab(),
    const MyWardrobeTab(),
    const BrandsTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Obx(
            () => AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: Container(
                key: ValueKey<int>(ctrl.currentIndex.value),
                child: _tabs[ctrl.currentIndex.value],
              ),
            ),
          ),
          const GlobalTalkWithUsButton(),
        ],
      ),
      bottomNavigationBar: Obx(() => _buildBottomNavBar(context)),
    );
  }

  Widget _buildBottomNavBar(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.bottomNavBackground.withValues(alpha: 0.85),
            border: Border(
              top: BorderSide(
                color: AppColors.accent.withValues(alpha: 0.2),
                width: 0.5,
              ),
            ),
          ),
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.home_outlined, 'HOME'),
                _buildNavItem(1, Icons.auto_awesome_outlined, 'OUTFITS'),
                _buildNavItem(2, Icons.checkroom_outlined, 'WARDROBE'),
                _buildNavItem(3, Icons.shopping_bag_outlined, 'BRANDS'),
                _buildNavItem(4, Icons.person_outline, 'PROFILE'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = ctrl.currentIndex.value == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          ctrl.changeTab(index);
        },
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? AppColors.accent : Colors.transparent,
              ),
              child: Icon(
                icon,
                size: 24.sp,
                color:
                    isSelected
                        ? AppColors.bottomNavSelected
                        : AppColors.bottomNavUnselected,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: AppTextStyles.navLabel.copyWith(
                color:
                    isSelected
                        ? AppColors.bottomNavSelected
                        : AppColors.bottomNavUnselected,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 9.sp, // Reduce font size slightly for 5 items
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
