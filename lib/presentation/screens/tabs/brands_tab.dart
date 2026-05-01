// brands_tab.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import 'package:get/get.dart';
import '../../../data/models/mock_data.dart';
import '../../controllers/content_controller.dart';

class BrandsTab extends StatefulWidget {
  const BrandsTab({super.key});

  @override
  State<BrandsTab> createState() => _BrandsTabState();
}

class _BrandsTabState extends State<BrandsTab> {
  String _selectedCategory = 'ALL';
  final ContentController contentCtrl = Get.put(ContentController());

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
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
                      Text('CURATED FOR YOU', style: AppTextStyles.subtitle),
                      Text(
                        'Brand Picks',
                        style: AppTextStyles.displayLarge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 16.w),
                Obx(() => Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    '${contentCtrl.brandList.length} Picks',
                    style: AppTextStyles.badge.copyWith(
                      color: AppColors.textPrimary,
                      fontSize: 10.sp,
                    ),
                  ),
                )),
              ],
            ),
            SizedBox(height: 24.h),

            // Banner
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppColors.surfaceTinted,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.info_outline,
                      color: AppColors.primary,
                      size: 20.sp,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Text(
                      "Your wardrobe may be missing a few pieces. We've handpicked brand suggestions to complete your looks.",
                      style: AppTextStyles.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildChip('ALL'),
                  _buildChip('CASUAL'),
                  _buildChip('FORMAL'),
                  _buildChip('WEDDING'),
                  _buildChip('PARTY'),
                ],
              ),
            ),
            SizedBox(height: 32.h),

            // Brands List
            Obx(() {
                final filteredBrands = _selectedCategory == 'ALL'
                    ? contentCtrl.brandList
                    : contentCtrl.brandList
                        .where((b) => b.category.toUpperCase() == _selectedCategory.toUpperCase() ||
                                      (b.subtitle.toUpperCase().contains(_selectedCategory.toUpperCase())))
                        .toList();
                
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${filteredBrands.length} SUGGESTIONS', style: AppTextStyles.subtitle),
                    SizedBox(height: 16.h),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredBrands.length,
                      separatorBuilder: (_, __) => SizedBox(height: 24.h),
                      itemBuilder: (context, index) {
                        return _buildBrandCard(filteredBrands[index]);
                      },
                    ),
                  ],
                );
              }
            ),
            SizedBox(height: 100.h), // padding for bottom nav
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String label) {
    bool isSelected = _selectedCategory == label;
    Color bgColor = isSelected ? AppColors.accent : Colors.white;
    Color textColor = isSelected ? AppColors.primary : AppColors.textSecondary;
    BorderSide border =
        isSelected ? BorderSide.none : BorderSide(color: AppColors.border);

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = label;
        });
      },
      child: Container(
        margin: EdgeInsets.only(right: 8.w),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: border.color, style: border.style),
        ),
        child: Text(label, style: AppTextStyles.badge.copyWith(color: textColor)),
      ),
    );
  }

  Widget _buildBrandCard(MockBrand brand) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
            child: SizedBox(
              height: 200.h,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(brand.imageUrl, fit: BoxFit.cover),
                  // Overlay to make logo pop
                  Container(color: Colors.black.withValues(alpha: 0.1)),
                  // Tag
                  Positioned(
                    top: 16.h,
                    left: 16.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(brand.category, style: AppTextStyles.badge),
                    ),
                  ),
                  // Logo Text in center (Mocking the ZARA logo on the wall)
                  Center(
                    child: Text(
                      brand.name,
                      style: AppTextStyles.displayLarge.copyWith(
                        color: AppColors.primary,
                        letterSpacing: 4.0,
                        fontSize: 40.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Details
          Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(brand.name, style: AppTextStyles.heading2),
                    ),
                    SizedBox(width: 8.w),
                    Row(
                    children: [
                      GestureDetector(
                        onTap: () => _launchUrl(brand.websiteUrl),
                        child: Row(
                          children: [
                            Icon(
                              Icons.shopping_bag_outlined,
                              color: AppColors.textHint,
                              size: 16.sp,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              'SHOP',
                              style: AppTextStyles.subtitle.copyWith(
                                color: AppColors.textHint,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  ],
                ),
                SizedBox(height: 8.h),
                Text(
                  brand.subtitle,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(brand.description, style: AppTextStyles.bodyMedium),
                SizedBox(height: 24.h),

                // Footer row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 10.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accentLight,
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              size: 16.sp,
                              color: AppColors.textSecondary,
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: Text(
                                'MISSING: ${brand.missingPiece}',
                                style: AppTextStyles.badge.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    ElevatedButton(
                      onPressed: () => _launchUrl(brand.websiteUrl),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                          vertical: 12.h,
                        ),
                      ),
                      child: Row(
                        children: [
                          Text('EXPLORE', style: AppTextStyles.buttonPrimary),
                          SizedBox(width: 8.w),
                          Icon(Icons.arrow_outward, size: 16.sp),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
