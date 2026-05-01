// profile_screen.dart
// Displays user profile info (name, email) and a logout button.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../controllers/auth_controller.dart';

/// [ProfileScreen] shows the user's profile and provides a logout action.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authCtrl = Get.find<AuthController>();

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 32.h),
            // ── Title ─────────────────────────────────────────────────
            Text(AppStrings.profileTitle, style: AppTextStyles.heading1),
            SizedBox(height: 32.h),

            // ── Avatar ────────────────────────────────────────────────
            Container(
              width: 100.w,
              height: 100.w,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.gradientStart, AppColors.gradientEnd],
                ),
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 16, offset: const Offset(0, 6))],
              ),
              child: Icon(Icons.person_rounded, size: 48.sp, color: AppColors.textOnPrimary),
            ),
            SizedBox(height: 20.h),

            // ── User Name ─────────────────────────────────────────────
            Obx(() => Text(authCtrl.userName, style: AppTextStyles.heading2)),
            SizedBox(height: 4.h),
            Obx(() => Text(authCtrl.userEmail, style: AppTextStyles.bodyMedium)),
            SizedBox(height: 40.h),

            // ── Account Info Section ──────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppStrings.accountInfo.toUpperCase(), style: AppTextStyles.inputLabel),
                TextButton.icon(
                  onPressed: () => _showEditProfileDialog(context, authCtrl),
                  icon: Icon(Icons.edit_outlined, size: 16.sp, color: AppColors.primary),
                  label: Text('Edit', style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary)),
                ),
              ],
            ),
            SizedBox(height: 12.h),

            // Name row
            _buildInfoRow(Icons.person_outline_rounded, AppStrings.fullName, authCtrl.userName),
            SizedBox(height: 8.h),
            // Email row
            _buildInfoRow(Icons.mail_outline_rounded, AppStrings.email, authCtrl.userEmail),
            SizedBox(height: 40.h),

            // ── Logout Button ─────────────────────────────────────────
            SizedBox(
              width: double.infinity,
              height: 54.h,
              child: OutlinedButton.icon(
                onPressed: () => _showLogoutDialog(authCtrl),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.error,
                  side: const BorderSide(color: AppColors.error, width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.r)),
                ),
                icon: const Icon(Icons.logout_rounded),
                label: Text(AppStrings.logout.toUpperCase(), style: AppTextStyles.buttonPrimary.copyWith(color: AppColors.error)),
              ),
            ),
            SizedBox(height: 32.h),

            // ── App branding ──────────────────────────────────────────
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(width: 20.w, height: 1, color: AppColors.accent),
              SizedBox(width: 8.w),
              Icon(Icons.diamond_outlined, size: 10.sp, color: AppColors.accent),
              SizedBox(width: 8.w),
              Container(width: 20.w, height: 1, color: AppColors.accent),
            ]),
            SizedBox(height: 8.h),
            Text(AppStrings.appName, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
            SizedBox(height: 2.h),
            Text(AppStrings.slogan.toUpperCase(), style: AppTextStyles.slogan.copyWith(fontSize: 9.sp, color: AppColors.textHint)),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }

  /// Builds an info row with an icon, label, and value.
  Widget _buildInfoRow(IconData icon, String label, String value) {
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
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textHint)),
          SizedBox(height: 2.h),
          Text(value, style: AppTextStyles.bodyLarge.copyWith(fontSize: 14.sp)),
        ]),
      ]),
    );
  }

  /// Shows a confirmation dialog before logging out.
  void _showLogoutDialog(AuthController authCtrl) {
    Get.defaultDialog(
      title: AppStrings.logout,
      middleText: AppStrings.logoutConfirm,
      titleStyle: AppTextStyles.heading3,
      middleTextStyle: AppTextStyles.bodyMedium,
      backgroundColor: AppColors.surface,
      radius: 16,
      confirm: ElevatedButton(
        onPressed: () {
          Get.back(); // close dialog
          authCtrl.logout(); // perform logout
        },
        style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
        child: Text(AppStrings.yes, style: AppTextStyles.buttonPrimary),
      ),
      cancel: OutlinedButton(
        onPressed: () => Get.back(),
        child: Text(AppStrings.no, style: AppTextStyles.buttonSecondary),
      ),
    );
  }

  /// Shows a dialog to edit the user's profile name.
  void _showEditProfileDialog(BuildContext context, AuthController ctrl) {
    final TextEditingController nameController =
        TextEditingController(text: ctrl.userName);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          title: Text(
            'Edit Profile',
            style: AppTextStyles.heading3,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: AppTextStyles.buttonSecondary.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            Obx(
              () => ElevatedButton(
                onPressed: ctrl.isLoading.value
                    ? null
                    : () async {
                        final newName = nameController.text.trim();
                        if (newName.isNotEmpty && newName != ctrl.userName) {
                          await ctrl.updateProfile(newName);
                        }
                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                ),
                child: ctrl.isLoading.value
                    ? SizedBox(
                        width: 20.w,
                        height: 20.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        'Save',
                        style: AppTextStyles.buttonPrimary,
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}
