import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../controllers/content_controller.dart';
import '../../../data/models/mock_data.dart';

class AdminPanelScreen extends StatelessWidget {
  AdminPanelScreen({super.key});

  final ContentController contentCtrl = Get.put(ContentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary, // Deep Navy
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'ORACLE ADMIN',
          style: AppTextStyles.heading3.copyWith(color: AppColors.accent, letterSpacing: 2),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatSection(),
            SizedBox(height: 32.h),
            Text('CONTENT MANAGEMENT', style: AppTextStyles.subtitle.copyWith(color: Colors.white70)),
            SizedBox(height: 16.h),
            _buildManagementCard(
              title: 'Home Brands',
              subtitle: 'Manage trending brands and links',
              icon: Icons.storefront_outlined,
              onTap: () => _showBrandManager(context),
            ),
            SizedBox(height: 16.h),
            _buildManagementCard(
              title: 'Outfit Collections',
              subtitle: 'Edit AI-curated outfit sets',
              icon: Icons.auto_awesome_outlined,
              onTap: () => _showOutfitManager(context),
            ),
            SizedBox(height: 16.h),
            _buildManagementCard(
              title: 'App Analytics',
              subtitle: 'Detailed user behavior and trends',
              icon: Icons.analytics_outlined,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatSection() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ACTIVE USERS', style: AppTextStyles.subtitle.copyWith(color: AppColors.accent)),
                SizedBox(height: 8.h),
                Obx(() => Text(
                  contentCtrl.totalUsers.value.toString(),
                  style: AppTextStyles.displayLarge.copyWith(color: Colors.white, fontSize: 32.sp),
                )),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.people_alt_outlined, color: AppColors.accent, size: 28.sp),
          ),
        ],
      ),
    );
  }

  Widget _buildManagementCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 24.sp),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.bodyLarge.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text(subtitle, style: AppTextStyles.bodySmall.copyWith(color: Colors.white70)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.accent, size: 20.sp),
          ],
        ),
      ),
    );
  }

  void _showBrandManager(BuildContext context) {
    Get.bottomSheet(
      Container(
        height: 0.8.sh,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
        ),
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            Text('MANAGE BRANDS', style: AppTextStyles.heading2),
            SizedBox(height: 24.h),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: contentCtrl.brandList.length,
                itemBuilder: (context, index) {
                  final brand = contentCtrl.brandList[index];
                  return ListTile(
                    title: Text(brand.name),
                    subtitle: Text(brand.subtitle),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => _editBrand(context, index, brand),
                    ),
                  );
                },
              )),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _editBrand(BuildContext context, int index, MockBrand brand) {
    final nameCtrl = TextEditingController(text: brand.name);
    final subtitleCtrl = TextEditingController(text: brand.subtitle);

    Get.defaultDialog(
      title: 'Edit Brand',
      content: Column(
        children: [
          TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Brand Name')),
          TextField(controller: subtitleCtrl, decoration: const InputDecoration(labelText: 'Subtitle')),
        ],
      ),
      onConfirm: () {
        contentCtrl.updateBrand(index, MockBrand(
          name: nameCtrl.text,
          subtitle: subtitleCtrl.text,
          description: brand.description,
          missingPiece: brand.missingPiece,
          category: brand.category,
          imageUrl: brand.imageUrl,
          websiteUrl: brand.websiteUrl,
        ));
        Get.back();
      },
    );
  }

  void _showOutfitManager(BuildContext context) {
    // Similar implementation for outfits
    Get.snackbar('Coming Soon', 'Outfit management will be available in the next update.');
  }
}
