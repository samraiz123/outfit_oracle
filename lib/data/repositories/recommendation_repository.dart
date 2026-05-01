// recommendation_repository.dart
// Repository layer for outfit recommendations.
// Acts as the single source of truth between the API service and controllers.
// Parses raw API responses into typed model objects.

import 'dart:io';
import '../models/outfit_model.dart';
import '../services/api_service.dart';

/// [RecommendationRepository] abstracts the data source for outfit
/// recommendations, making it easy to swap implementations later.
class RecommendationRepository {
  /// Reference to the API service that handles HTTP calls.
  final ApiService _apiService;

  /// Creates a [RecommendationRepository] with the given [ApiService].
  RecommendationRepository(this._apiService);

  /// Sends the user's [imageFile] to the API and returns parsed results.
  ///
  /// Returns a [RecommendationResult] containing gender, skin tone,
  /// and lists of western & eastern [OutfitModel]s.
  ///
  /// Throws an [Exception] if the API call fails.
  Future<RecommendationResult> getRecommendations(File imageFile) async {
    // Call the API service with the image
    final responseData = await _apiService.getRecommendations(imageFile);

    // Extract gender string from the response
    final gender = responseData['gender'] as String? ?? 'Unknown';

    // Extract skin tone hex string from the response
    final skinTone = responseData['skin_tone'] as String? ?? '#CCCCCC';

    // Parse the western outfits array into a list of OutfitModel
    final westernList = (responseData['western'] as List<dynamic>?)
            ?.map((item) => OutfitModel.fromJson(item as Map<String, dynamic>))
            .toList() ??
        []; // empty list if null

    // Parse the eastern outfits array into a list of OutfitModel
    final easternList = (responseData['eastern'] as List<dynamic>?)
            ?.map((item) => OutfitModel.fromJson(item as Map<String, dynamic>))
            .toList() ??
        []; // empty list if null

    // Return a structured result
    return RecommendationResult(
      gender: gender,
      skinTone: skinTone,
      westernOutfits: westernList,
      easternOutfits: easternList,
    );
  }
}

/// [RecommendationResult] bundles the full API response into a single object.
/// Contains detected gender, skin tone, and outfit lists for both categories.
class RecommendationResult {
  /// Detected gender (e.g. "Women", "Men").
  final String gender;

  /// Detected skin tone as a hex colour string (e.g. "#E5C8A6").
  final String skinTone;

  /// List of recommended western outfits.
  final List<OutfitModel> westernOutfits;

  /// List of recommended eastern outfits.
  final List<OutfitModel> easternOutfits;

  /// Creates a [RecommendationResult] with all fields required.
  const RecommendationResult({
    required this.gender,
    required this.skinTone,
    required this.westernOutfits,
    required this.easternOutfits,
  });
}
