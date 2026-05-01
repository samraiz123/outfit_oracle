import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('A C C O U N T', style: AppTextStyles.subtitle),
                    SizedBox(height: 4.h),
                    Text(
                      'Profile',
                      style: AppTextStyles.displayLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 16.w),
              OutlinedButton.icon(
                onPressed: () => _showEditProfileDialog(context, authController),
                icon: Icon(
                  Icons.edit_outlined,
                  size: 16.sp,
                  color: const Color(0xFF7D838B),
                ),
                label: Text(
                  'EDIT',
                  style: TextStyle(
                    fontSize: 12.sp,
                    letterSpacing: 1.5,
                    color: const Color(0xFF7D838B),
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  side: const BorderSide(color: Color(0xFFD6D6D6)),
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),

          // Profile Card
          Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Row(
              children: [
                Container(
                  width: 80.w,
                  height: 80.w,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&auto=format&fit=crop&q=60',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 20.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(authController.userName, style: AppTextStyles.heading2),
                      SizedBox(height: 4.h),
                      Text(
                        authController.userEmail,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF8E9296),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Fashion enthusiast. Minimalist at heart.',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontStyle: FontStyle.italic,
                          color: const Color(0xFF8E9296),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),

          // Stats Row
          Row(
            children: [
              Expanded(child: _buildStatCard(Icons.checkroom, '16', 'ITEMS')),
              SizedBox(width: 12.w),
              Expanded(child: _buildStatCard(Icons.auto_awesome, '6', 'LOOKS')),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildStatCard(Icons.favorite_border, '1', 'SAVED'),
              ),
            ],
          ),
          SizedBox(height: 16.h),

          // Style Preferences
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'S T Y L E   P R E F E R E N C E S',
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.5,
                    color: const Color(0xFF7D838B),
                  ),
                ),
                SizedBox(height: 16.h),
                Wrap(
                  spacing: 10.w,
                  runSpacing: 10.h,
                  children: [
                    _buildChip('CASUAL', true, false),
                    _buildChip('FORMAL', false, false),
                    _buildChip('FUNKY', false, false),
                    _buildChip('WEDDING', false, false),
                    _buildChip('MINIMALIST', true, false),
                    _buildChip('BOHEMIAN', false, false),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),

          // Preferred Occasions
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'P R E F E R R E D   O C C A S I O N S',
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.5,
                    color: const Color(0xFF7D838B),
                  ),
                ),
                SizedBox(height: 16.h),
                Wrap(
                  spacing: 10.w,
                  runSpacing: 10.h,
                  children: [
                    _buildChip('OFFICE', true, true),
                    _buildChip('WEDDING', false, true),
                    _buildChip('PARTY', false, true),
                    _buildChip('CASUAL', true, true),
                    _buildChip('FORMAL', false, true),
                    _buildChip('FUNKY', false, true),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),

          // Bottom Section (Notifications / Logout)
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.accent.withValues(alpha: 0.1),
                    child: Icon(
                      Icons.admin_panel_settings_outlined,
                      size: 20.sp,
                      color: AppColors.accent,
                    ),
                  ),
                  title: Text(
                    'Admin Panel',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF2D3136),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                    color: Color(0xFFD6D6D6),
                  ),
                  onTap: () => Get.toNamed('/adminLogin'),
                ),
                const Divider(color: Color(0xFFF4F2EB), height: 1),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFF4F2EB),
                    child: Icon(
                      Icons.notifications_none,
                      size: 20.sp,
                      color: const Color(0xFF2D3136),
                    ),
                  ),
                  title: Text(
                    'Notifications',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF2D3136),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                    color: Color(0xFFD6D6D6),
                  ),
                  onTap: () {},
                ),
                const Divider(color: Color(0xFFF4F2EB), height: 1),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFFFEAEA),
                    child: Icon(
                      Icons.logout,
                      size: 20.sp,
                      color: Colors.redAccent,
                    ),
                  ),
                  title: Text(
                    'Logout',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.redAccent,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                    color: Color(0xFFD6D6D6),
                  ),
                  onTap: () => authController.logout(),
                ),
              ],
            ),
          ),
          SizedBox(height: 100.h), // Padding for bottom nav
        ],
      ),
    ),
    );
  }

  Widget _buildStatCard(IconData icon, String value, String label) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFF4F2EB),
            radius: 20.r,
            child: Icon(icon, color: const Color(0xFF7D838B), size: 18.sp),
          ),
          SizedBox(height: 16.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 24.sp,
              fontFamily: 'Georgia',
              color: const Color(0xFF2D3136),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 10.sp,
              letterSpacing: 1.5,
              color: const Color(0xFF7D838B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, bool isSelected, bool isLightSelected) {
    Color bgColor = Colors.transparent;
    Color textColor = const Color(0xFFB0B0B0);
    Color borderColor = const Color(0xFFE5E5E5);

    if (isSelected) {
      if (isLightSelected) {
        bgColor = const Color(0xFFDDE3DC);
        textColor = const Color(0xFF5A635A);
        borderColor = const Color(0xFFDDE3DC);
      } else {
        bgColor = const Color(0xFF2D3136);
        textColor = Colors.white;
        borderColor = const Color(0xFF2D3136);
      }
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: borderColor),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          letterSpacing: 1.2,
          color: textColor,
        ),
      ),
    );
  }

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
