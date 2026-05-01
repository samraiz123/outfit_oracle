// custom_textfield.dart
// A reusable, styled text input widget used across the Outfit Oracle app.
// Wraps Material [TextFormField] with consistent styling and validation.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

/// [CustomTextField] provides a uniformly styled text input with:
/// - Floating label text
/// - Hint text
/// - Prefix and suffix icons
/// - Password visibility toggle
/// - Form validation support
class CustomTextField extends StatefulWidget {
  /// Controller for the text field's value.
  final TextEditingController controller;

  /// Label text displayed above the input.
  final String label;

  /// Hint text displayed when the field is empty.
  final String hint;

  /// Optional prefix icon (e.g. email icon, lock icon).
  final IconData? prefixIcon;

  /// If true, the field obscures text and shows a visibility toggle.
  final bool isPassword;

  /// Keyboard type (e.g. emailAddress, text).
  final TextInputType keyboardType;

  /// Optional validator function for form validation.
  final String? Function(String?)? validator;

  /// Optional callback invoked when text changes.
  final ValueChanged<String>? onChanged;

  /// If false, the field is non-interactive.
  final bool enabled;

  /// Creates a [CustomTextField] with required [controller], [label], and [hint].
  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.prefixIcon,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.enabled = true,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  /// Tracks whether the password is currently visible.
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Label ───────────────────────────────────────────────────
        Text(
          widget.label.toUpperCase(), // uppercase label for premium feel
          style: AppTextStyles.inputLabel,
        ),
        SizedBox(height: 8.h), // spacing between label and field

        // ── Text Field ──────────────────────────────────────────────
        TextFormField(
          controller: widget.controller, // bind to controller
          obscureText: widget.isPassword ? _obscureText : false, // toggle visibility
          keyboardType: widget.keyboardType, // keyboard layout
          validator: widget.validator, // form validation
          onChanged: widget.onChanged, // change callback
          enabled: widget.enabled, // enabled/disabled state
          style: AppTextStyles.input, // input text style
          decoration: InputDecoration(
            hintText: widget.hint, // placeholder text
            hintStyle: AppTextStyles.inputHint, // placeholder style

            // Prefix icon if provided
            prefixIcon: widget.prefixIcon != null
                ? Icon(
                    widget.prefixIcon,
                    color: AppColors.textHint,
                    size: 20.sp,
                  )
                : null,

            // Suffix icon — password toggle or nothing
            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      _obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppColors.textHint,
                      size: 20.sp,
                    ),
                    onPressed: () {
                      // Toggle password visibility
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                  )
                : null,

            // Content padding
            contentPadding: EdgeInsets.symmetric(
              horizontal: 20.w,
              vertical: 16.h,
            ),

            // Border styling
            filled: true,
            fillColor: AppColors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(
                color: AppColors.borderFocused,
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColors.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(
                color: AppColors.error,
                width: 1.5,
              ),
            ),
            errorStyle: AppTextStyles.errorText, // error message style
          ),
        ),
      ],
    );
  }
}
