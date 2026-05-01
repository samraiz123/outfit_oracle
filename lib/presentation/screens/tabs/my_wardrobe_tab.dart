import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../data/models/mock_data.dart';

class MyWardrobeTab extends StatefulWidget {
  const MyWardrobeTab({super.key});

  @override
  State<MyWardrobeTab> createState() => _MyWardrobeTabState();
}

class _MyWardrobeTabState extends State<MyWardrobeTab> {
  String _selectedCategory = 'ALL';

  List<MockItem> get _filteredItems {
    if (_selectedCategory == 'ALL') return MockData.wardrobeItems;
    return MockData.wardrobeItems
        .where((item) => item.category.toUpperCase() == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text('M Y   W A R D R O B E', style: AppTextStyles.subtitle),
            SizedBox(height: 4.h),
            Text('Collection', style: AppTextStyles.displayLarge),
            SizedBox(height: 24.h),

            // Upload Section
            GestureDetector(
              onTap: () => Get.toNamed('/upload'),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 32.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24.r),
                  border: Border.all(color: const Color(0xFFD6D6D6), width: 1.5),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: const BoxDecoration(
                        color: Color(0xFFF4F2EB),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.add_photo_alternate_outlined,
                        color: const Color(0xFF7D838B),
                        size: 28.sp,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text('Upload New Item', style: AppTextStyles.heading3),
                    SizedBox(height: 8.h),
                    Text(
                      'Tap here to add clothes to your wardrobe',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 32.h),

            // Categories
            Text('C A T E G O R I E S', style: AppTextStyles.subtitle),
            SizedBox(height: 16.h),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildChip('ALL'),
                  SizedBox(width: 8.w),
                  _buildChip('SHIRTS'),
                  SizedBox(width: 8.w),
                  _buildChip('TROUSERS'),
                  SizedBox(width: 8.w),
                  _buildChip('SHOES'),
                  SizedBox(width: 8.w),
                  _buildChip('ACCESSORIES'),
                ],
              ),
            ),
            SizedBox(height: 32.h),

            // Items Grid Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('U P L O A D E D   I T E M S', style: AppTextStyles.subtitle),
                Text(
                  '${_filteredItems.length} items',
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
            SizedBox(height: 16.h),

            // Grid or Empty State
            if (_filteredItems.isEmpty)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 40.h),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.checkroom_outlined,
                          size: 48.sp, color: AppColors.textHint),
                      SizedBox(height: 12.h),
                      Text(
                        'No items in this category yet',
                        style: AppTextStyles.bodyMedium
                            .copyWith(color: AppColors.textHint),
                      ),
                    ],
                  ),
                ),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16.w,
                  mainAxisSpacing: 16.h,
                  childAspectRatio: 0.75,
                ),
                itemCount: _filteredItems.length,
                itemBuilder: (context, index) {
                  return _buildItemCard(_filteredItems[index]);
                },
              ),
            SizedBox(height: 100.h), // padding for bottom nav
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String label) {
    final isSelected = _selectedCategory == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedCategory = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.badge.copyWith(
            color: isSelected ? Colors.white : AppColors.textHint,
          ),
        ),
      ),
    );
  }

  Widget _buildItemCard(MockItem item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
              child: Image.network(
                item.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (_, __, ___) => Container(
                  color: AppColors.shimmerBase,
                  child: Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: AppColors.textHint,
                      size: 32.sp,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: AppTextStyles.heading3.copyWith(fontSize: 14.sp),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Text(
                  '${item.category} • ${item.style}',
                  style: AppTextStyles.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
