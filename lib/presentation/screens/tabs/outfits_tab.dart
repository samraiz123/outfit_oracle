// outfits_tab.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../data/models/mock_data.dart';
import '../main_navigation_screen.dart';

class OutfitsTab extends StatefulWidget {
  const OutfitsTab({super.key});

  @override
  State<OutfitsTab> createState() => _OutfitsTabState();
}

class _OutfitsTabState extends State<OutfitsTab> {
  String _selectedCategory = 'ALL';
  final Set<String> _favoriteOutfits = {};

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
            Text('AI POWERED', style: AppTextStyles.subtitle),
            Text('Outfit Viewer', style: AppTextStyles.displayLarge),
            SizedBox(height: 24.h),

            // Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildIconChip('ALL', Icons.grid_view_rounded),
                  _buildIconChip('CASUAL', Icons.eco_outlined),
                  _buildIconChip('FORMAL', Icons.work_outline),
                  _buildIconChip('WEDDING', Icons.favorite_outline),
                  _buildIconChip('PARTY', Icons.music_note_outlined),
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // Missing Pieces Banner
            GestureDetector(
              onTap: () {
                // Navigate to the Brands tab (index 3) in main navigation
                try {
                  final navCtrl = Get.find<MainNavigationController>();
                  navCtrl.changeTab(3);
                } catch (_) {
                  Get.snackbar(
                    'Tip',
                    'Head to the Brands tab to complete your look!',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                }
              },
              child: Container(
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
                        color: AppColors.accent,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.shopping_bag_outlined, color: AppColors.primary, size: 20.sp),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('MISSING PIECES?', style: AppTextStyles.subtitle.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
                          SizedBox(height: 4.h),
                          Text('Discover brand suggestions to complete your look', style: AppTextStyles.bodySmall),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, size: 16.sp, color: AppColors.textHint),
                  ],
                ),
              ),
            ),
            SizedBox(height: 32.h),

            Text('6 LOOKS CURATED FOR YOU', style: AppTextStyles.subtitle),
            SizedBox(height: 16.h),

            // Outfit List
            Builder(
              builder: (context) {
                final filteredOutfits = _selectedCategory == 'ALL'
                    ? MockData.outfits
                    : MockData.outfits.where((o) => o.category.toUpperCase() == _selectedCategory).toList();

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredOutfits.length,
                  separatorBuilder: (_, __) => SizedBox(height: 24.h),
                  itemBuilder: (context, index) {
                    return _buildOutfitCard(filteredOutfits[index]);
                  },
                );
              }
            ),
            SizedBox(height: 100.h), // padding for bottom nav
          ],
        ),
      ),
    );
  }

  Widget _buildIconChip(String label, IconData icon) {
    bool isSelected = _selectedCategory == label;
    Color bgColor = isSelected ? AppColors.accent : Colors.white;
    Color textColor = isSelected ? AppColors.primary : AppColors.textSecondary;
    Color iconColor = isSelected ? AppColors.primary : AppColors.textSecondary;
    BorderSide border = isSelected ? BorderSide.none : BorderSide(color: AppColors.border);

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = label;
        });
      },
      child: Container(
        margin: EdgeInsets.only(right: 12.w),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: border.color, style: border.style),
        ),
        child: Column(
          children: [
            Icon(icon, color: iconColor, size: 20.sp),
            SizedBox(height: 8.h),
            Text(label, style: AppTextStyles.badge.copyWith(color: textColor, fontSize: 10.sp)),
          ],
        ),
      ),
    );
  }

  Widget _buildOutfitCard(MockOutfit outfit) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColors.border),
      ),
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
                    Text(outfit.category, style: AppTextStyles.subtitle),
                    Text(outfit.title, style: AppTextStyles.heading2),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (_favoriteOutfits.contains(outfit.title)) {
                      _favoriteOutfits.remove(outfit.title);
                    } else {
                      _favoriteOutfits.add(outfit.title);
                    }
                  });
                },
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Icon(
                    _favoriteOutfits.contains(outfit.title) ? Icons.favorite : Icons.favorite_border,
                    color: _favoriteOutfits.contains(outfit.title) ? AppColors.accent : AppColors.textSecondary,
                    size: 20.sp,
                  ),
                ),
              )
            ],
          ),
          SizedBox(height: 20.h),

          // Items Row
          Row(
            children: [
              _buildSmallItemCard(outfit.top, 'TOP'),
              SizedBox(width: 8.w),
              _buildSmallItemCard(outfit.bottom, 'BOTTOM'),
              SizedBox(width: 8.w),
              _buildSmallItemCard(outfit.shoes, 'SHOES'),
              SizedBox(width: 8.w),
              _buildSmallItemCard(outfit.accessory, 'ACCESSORY'),
            ],
          ),
          SizedBox(height: 24.h),

          Divider(color: AppColors.border),
          SizedBox(height: 16.h),

          // Footer (AI MATCH)
          Row(
            children: [
              Icon(Icons.auto_awesome, color: AppColors.accent, size: 16.sp),
              SizedBox(width: 8.w),
              Flexible(
                child: Text(
                  'AI POWERED MATCH',
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Spacer(),
              // Score bar
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(5, (index) {
                  return Container(
                    width: 18.w,
                    height: 4.h,
                    margin: EdgeInsets.only(left: 4.w),
                    decoration: BoxDecoration(
                      color: index < outfit.matchScore ? AppColors.accent : AppColors.border.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  );
                }),
              ),
              SizedBox(width: 8.w),
              Text('${outfit.matchScore.toInt()}/5', style: AppTextStyles.bodySmall),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSmallItemCard(MockItem item, String label) {
    return Expanded(
      child: GestureDetector(
        onTap: () => _launchUrl(item.websiteUrl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: AspectRatio(
                aspectRatio: 0.8,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(item.imageUrl, fit: BoxFit.cover),
                    Positioned(
                      bottom: 4.h,
                      right: 4.w,
                      child: Container(
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.open_in_browser, color: Colors.white, size: 12.sp),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Text(label, style: AppTextStyles.subtitle.copyWith(fontSize: 8.sp, color: AppColors.textHint)),
            Text(item.title, style: AppTextStyles.bodySmall.copyWith(fontSize: 10.sp), maxLines: 2, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}
