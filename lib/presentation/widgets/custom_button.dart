// custom_button.dart
// A reusable, styled button widget used across the Outfit Oracle app.
// Supports primary (filled) and outlined variants with loading state.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

/// [CustomButton] provides a consistent button component with:
/// - Primary (filled) and outlined styles
/// - Built-in loading spinner
/// - Icon support
/// - Full-width option
class CustomButton extends StatelessWidget {
  /// The text displayed on the button.
  final String text;

  /// Callback invoked when the button is tapped. Null disables the button.
  final VoidCallback? onPressed;

  /// If true, shows a loading spinner instead of text.
  final bool isLoading;

  /// If true, renders as an outlined button instead of filled.
  final bool isOutlined;

  /// Optional icon displayed before the text.
  final IconData? icon;

  /// If true, the button takes the full available width.
  final bool fullWidth;

  /// Optional custom background colour (overrides default).
  final Color? backgroundColor;

  /// Optional custom text colour (overrides default).
  final Color? textColor;

  /// Creates a [CustomButton] with required [text].
  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.icon,
    this.fullWidth = true,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    // Build the child widget — either a spinner or text with optional icon
    final Widget child = isLoading
        ? SizedBox(
            width: 22.w,
            height: 22.w,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(
                isOutlined ? AppColors.primary : AppColors.textOnPrimary,
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min, // don't stretch the row
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Show icon if provided
              if (icon != null) ...[
                Icon(icon, size: 20.sp),
                SizedBox(width: 8.w), // spacing between icon and text
              ],
              Flexible(
                child: Text(
                  text.toUpperCase(), // all-caps for premium feel
                  style: isOutlined
                      ? AppTextStyles.buttonSecondary.copyWith(
                          color: textColor ?? AppColors.primary,
                        )
                      : AppTextStyles.buttonPrimary.copyWith(
                          color: textColor ?? AppColors.textOnPrimary,
                        ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );

    // Determine button width
    final double? width = fullWidth ? double.infinity : null;

    // Render outlined or filled variant
    if (isOutlined) {
      return SizedBox(
        width: width,
        height: 54.h,
        child: OutlinedButton(
          onPressed: isLoading ? null : onPressed, // disable while loading
          style: OutlinedButton.styleFrom(
            side: BorderSide(
              color: backgroundColor ?? AppColors.primary,
              width: 1.5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.r),
            ),
          ),
          child: child,
        ),
      );
    }

    // Filled (primary) button
    return SizedBox(
      width: width,
      height: 54.h,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed, // disable while loading
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.primary,
          disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.r),
          ),
          elevation: 0, // flat modern look
        ),
        child: child,
      ),
    );
  }
}
