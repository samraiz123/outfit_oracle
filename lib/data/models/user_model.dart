// user_model.dart
// Data model representing an authenticated user in the Outfit Oracle app.
// Stores basic profile information needed across the app.

/// [UserModel] holds the current user's identity information.
/// Used by the auth system and displayed on the profile & home screens.
class UserModel {
  /// Unique identifier for the user (will be Supabase UID later).
  final String id;

  /// User's display name.
  final String name;

  /// User's email address.
  final String email;

  /// URL to the user's profile avatar (optional).
  final String? avatarUrl;

  /// Creates a [UserModel] with required [id], [name], and [email].
  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
  });

  /// Factory constructor to create a [UserModel] from a JSON map.
  /// Typically used when parsing auth responses.
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '', // user ID
      name: json['name'] as String? ?? '', // display name
      email: json['email'] as String? ?? '', // email address
      avatarUrl: json['avatar_url'] as String?, // optional avatar URL
    );
  }

  /// Converts this model to a JSON-compatible map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatar_url': avatarUrl,
    };
  }
}
