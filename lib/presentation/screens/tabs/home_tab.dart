import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import 'package:get/get.dart';
import '../../../data/models/mock_data.dart';
import '../../controllers/content_controller.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final ContentController contentCtrl = Get.put(ContentController());

  final List<Map<String, String>> _suggestedDresses = [
    {
      'title': 'Silk Evening Gown',
      'brand': 'ZARA',
      'price': '\$120',
      'imageUrl': 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=800&auto=format&fit=crop&q=80',
      'websiteUrl': 'https://www.zara.com',
    },
    {
      'title': 'Floral Summer Midi',
      'brand': 'H&M',
      'price': '\$45',
      'imageUrl': 'https://images.unsplash.com/photo-1572804013307-f9a8a97ee417?w=800&auto=format&fit=crop&q=80',
      'websiteUrl': 'https://www2.hm.com',
    },
    {
      'title': 'Velvet Cocktail Dress',
      'brand': 'MANGO',
      'price': '\$89',
      'imageUrl': 'https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?w=800&auto=format&fit=crop&q=80',
      'websiteUrl': 'https://shop.mango.com',
    },
    {
      'title': 'Satin Slip Dress',
      'brand': 'GUCCI',
      'price': '\$850',
      'imageUrl': 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=800&auto=format&fit=crop&q=80',
      'websiteUrl': 'https://www.gucci.com',
    },
  ];

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildAnimatedItem(Widget child, double start, double end) {
    final animation = CurvedAnimation(
      parent: _controller,
      curve: Interval(start, end, curve: Curves.easeOutCubic),
    );

    return AnimatedBuilder(
      animation: animation,
      builder: (context, childWidget) {
        return Opacity(
          opacity: animation.value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - animation.value)),
            child: childWidget,
          ),
        );
      },
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          _buildAnimatedItem(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'D I S C O V E R',
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'The Collection',
                  style: AppTextStyles.displayLarge.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            0.0,
            0.3,
          ),
          SizedBox(height: 32.h),

          // Highlighted Suggestion
          _buildAnimatedItem(_buildHeroDressCard(), 0.2, 0.6),
          SizedBox(height: 32.h),

          // Trending Dresses Header
          _buildAnimatedItem(
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'T R E N D I N G   B R A N D S',
                    style: AppTextStyles.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 16.w),
                Text(
                  'SEE ALL',
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.accent,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.accent.withValues(alpha: 0.5),
                    decorationThickness: 1,
                  ),
                ),
              ],
            ),
            0.4,
            0.8,
          ),
          SizedBox(height: 16.h),

          // Horizontal list of brand dresses
          _buildAnimatedItem(
            SizedBox(
              height: 280.h,
              child: Obx(() => ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: contentCtrl.brandList.length,
                itemBuilder: (context, index) {
                  final brand = contentCtrl.brandList[index];
                  return _buildDressCard({
                    'brand': brand.name,
                    'title': brand.subtitle,
                    'imageUrl': brand.imageUrl,
                    'websiteUrl': brand.websiteUrl,
                    'price': 'New Collection', // Placeholder for dynamic price if needed
                  });
                },
              )),
            ),
            0.5,
            1.0,
          ),
          SizedBox(height: 80.h),
        ],
      ),
    ),
    );
  }

  Widget _buildHeroDressCard() {
    return GestureDetector(
      onTap: () => _launchUrl('https://www.zara.com'),
      child: Container(
        width: double.infinity,
        height: 400.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32.r),
          image: const DecorationImage(
            image: NetworkImage('https://images.unsplash.com/photo-1581044777550-4cfa60707c03?w=800&auto=format&fit=crop&q=80'),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 30,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32.r),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withValues(alpha: 0.9), Colors.transparent],
                  stops: const [0.0, 0.5],
                ),
              ),
            ),
            Positioned(
              top: 20.h,
              right: 20.w,
              child: Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
                ),
                child: Icon(Icons.open_in_browser, color: Colors.white, size: 20.sp),
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        borderRadius: BorderRadius.circular(20.r),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.accent.withValues(alpha: 0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Text(
                        'EXCLUSIVE COLLECTION',
                        style: TextStyle(
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2.0,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Midnight Silk Gown',
                      style: AppTextStyles.displayLarge.copyWith(color: Colors.white, fontSize: 32.sp),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Drape yourself in luxury for unforgettable evenings.',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDressCard(Map<String, String> dress) {
    return GestureDetector(
      onTap: () => _launchUrl(dress['websiteUrl']!),
      child: Container(
        width: 180.w,
        margin: EdgeInsets.only(right: 16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.08),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
                      image: DecorationImage(
                        image: NetworkImage(dress['imageUrl']!),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12.h,
                    right: 12.w,
                    child: Container(
                      padding: EdgeInsets.all(6.w),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.4),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.open_in_new, color: Colors.white, size: 14.sp),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    dress['brand']!,
                    style: AppTextStyles.subtitle.copyWith(fontSize: 10.sp, color: AppColors.primary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    dress['title']!,
                    style: AppTextStyles.heading3.copyWith(fontSize: 14.sp),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    dress['price']!,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
