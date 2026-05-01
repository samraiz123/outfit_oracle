// outfit_model.dart
// Data model representing a single outfit recommendation.
// Each outfit contains topwear, bottomwear, and footwear with images and colors.

/// [OutfitModel] represents one complete outfit suggestion returned by the API.
/// It holds image URLs for each clothing piece and optional color labels.
class OutfitModel {
  /// URL of the topwear image.
  final String topwearImg;

  /// URL of the bottomwear image.
  final String bottomwearImg;

  /// URL of the footwear image.
  final String footwearImg;

  /// Colour label for the topwear (e.g. "Pink"). May be null for eastern outfits.
  final String? topwearColor;

  /// Colour label for the bottomwear (e.g. "White"). May be null for eastern outfits.
  final String? bottomwearColor;

  /// Creates an [OutfitModel] with required image URLs and optional colours.
  const OutfitModel({
    required this.topwearImg,
    required this.bottomwearImg,
    required this.footwearImg,
    this.topwearColor,
    this.bottomwearColor,
  });

  /// Factory constructor to parse a single outfit from a JSON map.
  /// Maps API keys to model fields.
  factory OutfitModel.fromJson(Map<String, dynamic> json) {
    return OutfitModel(
      topwearImg: json['topwear_img'] as String? ?? '', // image URL
      bottomwearImg: json['bottomwear_img'] as String? ?? '', // image URL
      footwearImg: json['footwear_img'] as String? ?? '', // image URL
      topwearColor: json['topwear_color'] as String?, // optional colour name
      bottomwearColor: json['bottomwear_color'] as String?, // optional colour name
    );
  }

  /// Converts this model back to a JSON-compatible map.
  Map<String, dynamic> toJson() {
    return {
      'topwear_img': topwearImg,
      'bottomwear_img': bottomwearImg,
      'footwear_img': footwearImg,
      'topwear_color': topwearColor,
      'bottomwear_color': bottomwearColor,
    };
  }
}
