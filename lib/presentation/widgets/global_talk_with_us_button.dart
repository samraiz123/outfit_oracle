import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';

import '../../routes/app_routes.dart';

class GlobalTalkWithUsButton extends StatefulWidget {
  const GlobalTalkWithUsButton({super.key});

  @override
  State<GlobalTalkWithUsButton> createState() => _GlobalTalkWithUsButtonState();
}

class _GlobalTalkWithUsButtonState extends State<GlobalTalkWithUsButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showSupportMessage() {
    print('Support button tapped. Routing to: ${AppRoutes.supportChat}');
    Get.toNamed(AppRoutes.supportChat);
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomRight,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(right: 16.w, bottom: 16.h),
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: _showSupportMessage,
              child: AnimatedBuilder(
                animation: _pulseAnimation,
                builder: (context, child) {
                  final value = _pulseAnimation.value;
                  return Container(
                    width: (62 + (4 * value)).w,
                    height: (62 + (4 * value)).w,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.accent,
                          const Color(0xFF9C27B0),
                          const Color(0xFFE91E63),
                        ],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFE91E63).withValues(alpha: 0.4 * value),
                          blurRadius: 16 * value,
                          spreadRadius: 4 * value,
                        ),
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        Icons.face_retouching_natural,
                        color: Colors.white,
                        size: 28.sp,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
