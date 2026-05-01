// signup_screen.dart
// Signup / registration screen for the Outfit Oracle app.
// Collects name, email, password, and confirm password.
// Currently uses static registration — TODO: Replace with Supabase signup later.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/helpers.dart';
import '../controllers/auth_controller.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

/// [SignupScreen] provides a registration form with validation.
/// TODO: Replace with Supabase signup later.
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get or register the auth controller
    final AuthController authController = Get.find<AuthController>();

    // Text editing controllers for form fields
    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final TextEditingController confirmPasswordController =
        TextEditingController();

    // Form key for validation
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: AppColors.background,
      // ── App Bar ──────────────────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Get.back(), // navigate back to login
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 28.w),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16.h),

                // ── Header ────────────────────────────────────────────
                Text(
                  AppStrings.signup,
                  style: AppTextStyles.heading1,
                ),
                SizedBox(height: 4.h),
                Text(
                  AppStrings.signupSubtitle,
                  style: AppTextStyles.bodyMedium,
                ),
                SizedBox(height: 32.h),

                // ── Full Name Field ───────────────────────────────────
                CustomTextField(
                  controller: nameController,
                  label: AppStrings.fullName,
                  hint: AppStrings.fullNameHint,
                  prefixIcon: Icons.person_outline_rounded,
                  validator: (value) => Helpers.validateRequired(
                    value,
                    minLength: 2,
                    fieldName: 'Name',
                  ),
                ),
                SizedBox(height: 20.h),

                // ── Email Field ───────────────────────────────────────
                CustomTextField(
                  controller: emailController,
                  label: AppStrings.email,
                  hint: AppStrings.emailHint,
                  prefixIcon: Icons.mail_outline_rounded,
                  keyboardType: TextInputType.emailAddress,
                  validator: Helpers.validateEmail,
                ),
                SizedBox(height: 20.h),

                // ── Password Field ────────────────────────────────────
                CustomTextField(
                  controller: passwordController,
                  label: AppStrings.password,
                  hint: AppStrings.passwordHint,
                  prefixIcon: Icons.lock_outline_rounded,
                  isPassword: true,
                  validator: Helpers.validatePassword,
                ),
                SizedBox(height: 20.h),

                // ── Confirm Password Field ────────────────────────────
                CustomTextField(
                  controller: confirmPasswordController,
                  label: AppStrings.confirmPassword,
                  hint: AppStrings.confirmPasswordHint,
                  prefixIcon: Icons.lock_outline_rounded,
                  isPassword: true,
                  validator: (value) => Helpers.validateConfirmPassword(
                    value,
                    passwordController.text,
                  ),
                ),
                SizedBox(height: 32.h),

                // ── Signup Button ─────────────────────────────────────
                Obx(
                  () => CustomButton(
                    text: AppStrings.signup,
                    isLoading: authController.isLoading.value,
                    onPressed: () {
                      // Validate all fields
                      if (formKey.currentState?.validate() ?? false) {
                        // Attempt signup with entered data
                        authController.signup(
                          nameController.text.trim(),
                          emailController.text.trim(),
                          passwordController.text,
                        );
                      }
                    },
                    icon: Icons.person_add_alt_1_rounded,
                  ),
                ),
                SizedBox(height: 24.h),

                // ── Google Signup ───────────────────────────────────────
                SizedBox(
                  width: double.infinity,
                  height: 54.h,
                  child: OutlinedButton.icon(
                    onPressed: () => authController.loginWithGoogle(),
                    icon: Text(
                      'G',
                      style: AppTextStyles.heading3.copyWith(
                        color: Colors.red,
                        fontSize: 18.sp,
                      ),
                    ),
                    label: Text(
                      'Sign up with Google',
                      style: AppTextStyles.buttonPrimary.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.border, width: 1.5),
                    ),
                  ),
                ),
                SizedBox(height: 24.h),

                // ── Login Link ────────────────────────────────────────
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppStrings.haveAccount,
                        style: AppTextStyles.bodyMedium,
                      ),
                      GestureDetector(
                        onTap: () => Get.back(), // go back to login
                        child: Text(
                          AppStrings.signInLink,
                          style: AppTextStyles.buttonSecondary.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 32.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
