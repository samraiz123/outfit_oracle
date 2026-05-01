// helpers.dart
// General-purpose utility / helper functions used across the app.
// Keeps business logic out of UI files and avoids code duplication.

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';

/// [Helpers] contains static utility methods.
class Helpers {
  Helpers._(); // Prevent instantiation

  /// Validates that [value] is a well-formed email address.
  /// Returns an error message string or null if valid.
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required.';
    }
    // Simple regex for email format validation
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Please enter a valid email address.';
    }
    return null; // valid
  }

  /// Validates that [value] is not empty and meets minimum length.
  /// [minLength] defaults to 1 (i.e. just "not empty").
  static String? validateRequired(String? value, {int minLength = 1, String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required.';
    }
    if (value.trim().length < minLength) {
      return '${fieldName ?? 'Field'} must be at least $minLength characters.';
    }
    return null;
  }

  /// Validates a password — must be at least 6 characters.
  static String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required.';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters.';
    }
    return null;
  }

  /// Validates that [confirm] matches [password].
  static String? validateConfirmPassword(String? confirm, String password) {
    if (confirm == null || confirm.trim().isEmpty) {
      return 'This field is required.';
    }
    if (confirm != password) {
      return 'Passwords do not match.';
    }
    return null;
  }

  /// Shows a GetX success snackbar with a [message].
  static void showSuccessSnackbar(String message) {
    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.success.withValues(alpha: 0.9),
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
      icon: const Icon(Icons.check_circle, color: Colors.white),
    );
  }

  /// Shows a GetX error snackbar with a [message].
  static void showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.error.withValues(alpha: 0.9),
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
      icon: const Icon(Icons.error_outline, color: Colors.white),
    );
  }

  /// Shows a GetX info snackbar with a [message].
  static void showInfoSnackbar(String message) {
    Get.snackbar(
      'Info',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.info.withValues(alpha: 0.9),
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
      icon: const Icon(Icons.info_outline, color: Colors.white),
    );
  }

  /// Converts a hex color string (e.g. "#E5C8A6") to a [Color].
  /// Falls back to grey if parsing fails.
  static Color hexToColor(String hex) {
    try {
      // Remove the leading '#' if present
      hex = hex.replaceFirst('#', '');
      // Pad with FF for alpha if only 6 characters
      if (hex.length == 6) {
        hex = 'FF$hex';
      }
      return Color(int.parse(hex, radix: 16));
    } catch (_) {
      return Colors.grey; // fallback colour
    }
  }

  /// Returns a human-readable skin tone name for a given hex string.
  /// Uses broad categories for display purposes.
  static String skinToneLabel(String hex) {
    final color = hexToColor(hex);
    final brightness = color.computeLuminance();
    if (brightness > 0.7) return 'Fair';
    if (brightness > 0.5) return 'Light';
    if (brightness > 0.35) return 'Medium';
    if (brightness > 0.2) return 'Tan';
    return 'Deep';
  }
}
