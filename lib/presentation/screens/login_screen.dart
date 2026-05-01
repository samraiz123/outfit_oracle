import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/helpers.dart';
import '../../routes/app_routes.dart';
import '../controllers/auth_controller.dart';
import '../widgets/custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthController _authController = Get.find<AuthController>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    _authController.login(
      _emailController.text.trim(),
      _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            child: Icon(Icons.arrow_back_ios_new, size: 12.sp, color: AppColors.primary),
          ),
          onPressed: () => Get.back(),
        ),
        title: RichText(
          text: TextSpan(
            style: AppTextStyles.heading3,
            children: [
              TextSpan(
                text: 'Outfit',
                style: TextStyle(color: AppColors.primary),
              ),
              TextSpan(
                text: 'Oracle',
                style: TextStyle(color: AppColors.accent),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.toNamed(AppRoutes.signup),
            child: Text(
              'SIGN UP',
              style: AppTextStyles.buttonSecondary.copyWith(
                fontSize: 10.sp,
                letterSpacing: 1.5,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16.h),
                Container(
                  width: double.infinity,
                  height: 160.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CachedNetworkImage(
                          imageUrl: 'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?w=800&auto=format&fit=crop&q=80',
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: AppColors.shimmerBase,
                            child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: AppColors.shimmerBase,
                            child: const Icon(Icons.error),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.4),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 16.h,
                          left: 16.w,
                          child: Text(
                            'WELCOME BACK',
                            style: AppTextStyles.buttonPrimary.copyWith(
                              color: Colors.white,
                              fontSize: 10.sp,
                              letterSpacing: 2.0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 32.h),
                Text(AppStrings.login, style: AppTextStyles.heading1),
                SizedBox(height: 4.h),
                Text(AppStrings.loginSubtitle, style: AppTextStyles.bodyMedium),
                SizedBox(height: 32.h),
                
                CustomTextField(
                  controller: _emailController,
                  label: 'EMAIL',
                  hint: AppStrings.emailHint,
                  prefixIcon: Icons.mail_outline_rounded,
                  keyboardType: TextInputType.emailAddress,
                  validator: Helpers.validateEmail,
                ),
                SizedBox(height: 24.h),
                
                Stack(
                  alignment: Alignment.topRight,
                  children: [
                    CustomTextField(
                      controller: _passwordController,
                      label: 'PASSWORD',
                      hint: AppStrings.passwordHint,
                      prefixIcon: Icons.lock_outline_rounded,
                      isPassword: true,
                      validator: Helpers.validatePassword,
                    ),
                    Positioned(
                      top: 0,
                      child: GestureDetector(
                        onTap: () => Helpers.showInfoSnackbar('Password reset link sent to your email!'),
                        child: Text(
                          'FORGOT?',
                          style: AppTextStyles.inputLabel.copyWith(
                            color: AppColors.primary,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                
                SizedBox(height: 32.h),
                Obx(
                  () => Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 56.h,
                        child: ElevatedButton(
                          onPressed: _authController.isLoading.value ? null : _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                            elevation: 8,
                            shadowColor: AppColors.primary.withValues(alpha: 0.3),
                          ),
                          child: _authController.isLoading.value
                              ? SizedBox(
                                  width: 20.w,
                                  height: 20.w,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: Colors.white,
                                  ),
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.login_rounded, size: 18.sp, color: Colors.white),
                                    SizedBox(width: 12.w),
                                    Text(
                                      'SIGN IN',
                                      style: AppTextStyles.buttonPrimary.copyWith(color: Colors.white),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      SizedBox(
                        width: double.infinity,
                        height: 56.h,
                        child: OutlinedButton(
                          onPressed: _authController.isLoading.value ? null : () => _authController.loginAsGuest(),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: AppColors.primary, width: 1.5),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.person_outline_rounded, size: 18.sp, color: AppColors.primary),
                              SizedBox(width: 12.w),
                              Text(
                                'CONTINUE AS GUEST',
                                style: AppTextStyles.buttonPrimary.copyWith(color: AppColors.primary),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 40.h),
                Row(
                  children: [
                    Expanded(child: Divider(color: AppColors.border.withValues(alpha: 0.5), thickness: 1)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Text(
                        'OR CONNECT WITH',
                        style: AppTextStyles.subtitle.copyWith(fontSize: 9.sp, letterSpacing: 1.5),
                      ),
                    ),
                    Expanded(child: Divider(color: AppColors.border.withValues(alpha: 0.5), thickness: 1)),
                  ],
                ),
                SizedBox(height: 24.h),
                Row(
                  children: [
                    Expanded(
                      child: _buildSocialButton(
                        'Google',
                        'https://img.icons8.com/color/48/000000/google-logo.png',
                        () => _authController.loginWithGoogle(),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: _buildSocialButton(
                        'Apple',
                        null,
                        () => Helpers.showInfoSnackbar('Apple ID sign-in coming soon!'),
                        icon: Icons.apple,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 48.h),
                Center(
                  child: GestureDetector(
                    onTap: () => Get.toNamed(AppRoutes.signup),
                    child: RichText(
                      text: TextSpan(
                        style: AppTextStyles.bodySmall.copyWith(fontSize: 13.sp),
                        children: [
                          TextSpan(text: AppStrings.noAccount),
                          TextSpan(
                            text: ' ' + AppStrings.signUpLink,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Center(
                  child: GestureDetector(
                    onTap: () => Get.toNamed('/adminLogin'),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: AppColors.accent.withValues(alpha: 0.1)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.admin_panel_settings_outlined, color: AppColors.accent, size: 14.sp),
                          SizedBox(width: 8.w),
                          Text(
                            'ADMINISTRATOR ACCESS',
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.accent,
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton(String label, String? imageUrl, VoidCallback onTap, {IconData? icon}) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          height: 56.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (imageUrl != null)
                Image.network(imageUrl, height: 18.h)
              else if (icon != null)
                Icon(icon, size: 20.sp, color: Colors.black),
              SizedBox(width: 12.w),
              Text(
                label,
                style: AppTextStyles.bodySmall.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
