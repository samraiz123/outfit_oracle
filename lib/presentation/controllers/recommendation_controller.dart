// recommendation_controller.dart
// GetX controller for managing the outfit recommendation flow.
// Handles image picking and AI-powered fashion analysis via Gemini.

import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/utils/helpers.dart';
import '../../routes/app_routes.dart';

/// [RecommendationController] handles the image upload and recommendation flow.
/// Reactive variables allow the UI to automatically update when state changes.
class RecommendationController extends GetxController {
  /// Image picker instance for camera / gallery access.
  final ImagePicker _picker = ImagePicker();

  // Gemini service removed from recommendation flow as per user request.
  // This controller is now ready for a new custom recommendation model.

  // ─── Reactive State Variables ──────────────────────────────────────

  /// The selected image as bytes (works on both web and mobile).
  final Rx<Uint8List?> selectedImageBytes = Rx<Uint8List?>(null);

  /// The selected image file name for display.
  final RxString selectedImageName = ''.obs;

  /// Loading flag — true while the AI analysis is in progress.
  final RxBool isLoading = false.obs;

  /// Error message — empty string means no error.
  final RxString errorMessage = ''.obs;

  /// AI analysis result text (Markdown formatted).
  final RxString analysisResult = ''.obs;

  /// Whether results have been loaded at least once.
  final RxBool hasResults = false.obs;

  // ─── Image Picking ─────────────────────────────────────────────────

  /// Opens the device camera to capture a photo.
  Future<void> pickFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
        maxWidth: 1024,
      );

      if (image != null) {
        selectedImageBytes.value = await image.readAsBytes();
        selectedImageName.value = image.name;
        errorMessage.value = '';
      }
    } catch (e) {
      Helpers.showErrorSnackbar('Failed to open camera. Please try again.');
    }
  }

  /// Opens the device gallery to select a photo.
  Future<void> pickFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1024,
      );

      if (image != null) {
        selectedImageBytes.value = await image.readAsBytes();
        selectedImageName.value = image.name;
        errorMessage.value = '';
      }
    } catch (e) {
      Helpers.showErrorSnackbar('Failed to open gallery. Please try again.');
    }
  }

  /// Clears the currently selected image so the user can pick a new one.
  void clearSelectedImage() {
    selectedImageBytes.value = null;
    selectedImageName.value = '';
    errorMessage.value = '';
  }

  // ─── AI Analysis ──────────────────────────────────────────────────

  /// Analyzes the selected image using the upcoming custom model.
  /// Currently decoupled from Gemini and ready for new model integration.
  Future<void> analyzeImage() async {
    if (selectedImageBytes.value == null) {
      Helpers.showErrorSnackbar('Please select an image first.');
      return;
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';
      analysisResult.value = '';

      // SIMULATION: This is where your custom model integration will go.
      // For now, we simulate a professional analysis process.
      await Future.delayed(const Duration(seconds: 3));
      
      analysisResult.value = '''
# Style Analysis Result
*Custom model integration pending...*

### **Next Steps**
The AI Fashion Oracle is currently being upgraded with a specialized recommendation engine. 

**What's coming:**
- Deep fabric and texture detection
- Advanced silhouettes mapping
- Personalized wardrobe syncing

Please check back soon for the full experience!
''';

      hasResults.value = true;
      Get.toNamed(AppRoutes.recommendation);
      
    } catch (e) {
      errorMessage.value = 'Analysis failed. Please try again.';
      Helpers.showErrorSnackbar(errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  /// Resets all recommendation state so the user can start fresh.
  void resetState() {
    selectedImageBytes.value = null;
    selectedImageName.value = '';
    analysisResult.value = '';
    hasResults.value = false;
    errorMessage.value = '';
  }
}
