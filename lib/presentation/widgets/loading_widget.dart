// loading_widget.dart
// A reusable loading indicator widget with an animated appearance.
// Shows a centered spinner with an optional message below it.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';

/// [LoadingWidget] displays a centered circular progress indicator
/// with an optional descriptive [message] underneath.
/// Used as a full-screen or inline loading state.
class LoadingWidget extends StatelessWidget {
  /// Optional message displayed below the spinner (e.g. "Analyzing your photo...").
  final String? message;

  /// Creates a [LoadingWidget] with an optional [message].
  const LoadingWidget({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // vertically center
        mainAxisSize: MainAxisSize.min, // don't expand unnecessarily
        children: [
          // ── Lottie Animation ────────────────────────────────────────
          Lottie.asset(
            'assets/animations/loading.json',
            width: 150.w,
            height: 150.w,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 12.h), // spacing between animation and message

          // ── Message ─────────────────────────────────────────────────
          Text(
            message ?? AppStrings.loading, // fallback to generic "Loading..."
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// [ErrorWidget] displays an error state with a message and retry button.
/// Used when API calls or data loading fails.
class ErrorStateWidget extends StatelessWidget {
  /// Error message to display.
  final String message;

  /// Callback invoked when the retry button is tapped.
  final VoidCallback? onRetry;

  /// Creates an [ErrorStateWidget] with a [message] and optional [onRetry].
  const ErrorStateWidget({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Error Icon ──────────────────────────────────────────
            Icon(
              Icons.error_outline_rounded,
              size: 64.sp,
              color: AppColors.error.withValues(alpha: 0.7),
            ),
            SizedBox(height: 16.h),

            // ── Error Message ───────────────────────────────────────
            Text(
              message,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),

            // ── Retry Button ────────────────────────────────────────
            if (onRetry != null)
              TextButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: Text(
                  AppStrings.retry,
                  style: AppTextStyles.buttonSecondary,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// [EmptyStateWidget] displays a message when there is no data to show.
class EmptyStateWidget extends StatelessWidget {
  /// Message describing what's empty.
  final String message;

  /// Optional icon to display above the message.
  final IconData icon;

  /// Creates an [EmptyStateWidget] with a [message] and optional [icon].
  const EmptyStateWidget({
    super.key,
    required this.message,
    this.icon = Icons.inbox_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Icon ────────────────────────────────────────────────
            Icon(
              icon,
              size: 64.sp,
              color: AppColors.textHint.withValues(alpha: 0.5),
            ),
            SizedBox(height: 16.h),

            // ── Message ─────────────────────────────────────────────
            Text(
              message,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textHint,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
