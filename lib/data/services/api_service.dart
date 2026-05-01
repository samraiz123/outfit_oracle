// api_service.dart
// Handles all HTTP communication with the outfit recommendation API.
// Uses Dio for HTTP requests and includes error handling.

import 'dart:io';
import 'package:dio/dio.dart';
import '../../core/constants/app_strings.dart';

/// [ApiService] is the single point of contact for the recommendation API.
/// It configures Dio, sends the photo, and returns the parsed response.
class ApiService {
  /// Dio instance configured with base URL and timeouts.
  late final Dio _dio;

  /// Initialises the [ApiService] and configures the Dio client.
  ApiService() {
    _dio = Dio(
      BaseOptions(
        // TODO: Replace with your actual API base URL
        baseUrl: AppStrings.apiBaseUrl,
        connectTimeout: const Duration(seconds: 30), // connection timeout
        receiveTimeout: const Duration(seconds: 60), // response timeout
        headers: {
          'Accept': 'application/json', // expect JSON responses
        },
      ),
    );

    // Add logging interceptor for debugging (only in debug mode)
    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true, // log request body
        responseBody: true, // log response body
        error: true, // log errors
      ),
    );
  }

  /// Sends the user's photo to the recommendation API.
  ///
  /// [imageFile] — the photo file selected from camera / gallery.
  ///
  /// Returns a [Map<String, dynamic>] containing gender, skin_tone,
  /// western and eastern outfit arrays on success.
  ///
  /// Throws a [DioException] or general [Exception] on failure.
  Future<Map<String, dynamic>> getRecommendations(File imageFile) async {
    try {
      // Build the multipart form data with the image file
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(
          imageFile.path, // path to the image on device
          filename: imageFile.path.split('/').last, // original filename
        ),
      });

      // POST the image to the /recommend endpoint
      final response = await _dio.post(
        AppStrings.recommendEndpoint,
        data: formData,
      );

      // Check for successful status code
      if (response.statusCode == 200 && response.data != null) {
        return response.data as Map<String, dynamic>; // parsed JSON
      } else {
        throw Exception('Unexpected response: ${response.statusCode}');
      }
    } on DioException catch (e) {
      // Handle Dio-specific errors with descriptive messages
      throw _handleDioError(e);
    } catch (e) {
      // Re-throw any other exceptions
      throw Exception('Failed to get recommendations: $e');
    }
  }

  /// Maps [DioException] types to user-friendly error messages.
  Exception _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception(AppStrings.noInternet); // timeout → likely no internet
      case DioExceptionType.badResponse:
        return Exception(
          'Server returned ${e.response?.statusCode}: ${e.response?.statusMessage}',
        );
      case DioExceptionType.cancel:
        return Exception('Request was cancelled.');
      default:
        return Exception(AppStrings.serverError); // generic server error
    }
  }
}
