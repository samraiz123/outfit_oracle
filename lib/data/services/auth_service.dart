// auth_service.dart
// Handles Supabase authentication for the Outfit Oracle app.

import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/user_model.dart';

/// [AuthService] manages user authentication with Supabase.
class AuthService {
  final SupabaseClient _client = Supabase.instance.client;

  UserModel _mapUser(User user) {
    return UserModel(
      id: user.id,
      name:
          (user.userMetadata?['name'] as String?)?.trim().isNotEmpty == true
              ? user.userMetadata!['name'] as String
              : (user.email?.split('@').first ?? 'User'),
      email: user.email ?? '',
      avatarUrl: user.userMetadata?['avatar_url'] as String?,
    );
  }

  /// Attempts to log in with [email] and [password].
  Future<UserModel> login(String email, String password) async {
    try {
      final AuthResponse response = await _client.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );

      final user = response.user;
      if (user == null) {
        throw Exception('Login failed. Please try again.');
      }

      if (user.emailConfirmedAt == null) {
        await _client.auth.signOut();
        throw Exception(
          'Please verify your email before signing in. Check your inbox.',
        );
      }

      return _mapUser(user);
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Unable to sign in right now. Please try again.');
    }
  }

  /// Registers a new user with [name], [email], and [password].
  ///
  Future<UserModel> signup(String name, String email, String password) async {
    try {
      final AuthResponse response = await _client.auth.signUp(
        email: email.trim(),
        password: password,
        data: {'name': name.trim()},
      );

      final user = response.user;
      if (user == null) {
        return UserModel(id: '', name: name.trim(), email: email.trim());
      }

      return _mapUser(user);
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception('Unable to create account right now. Please try again.');
    }
  }

  /// Updates the user's profile information (name).
  Future<UserModel> updateProfile(String name) async {
    try {
      final UserResponse response = await _client.auth.updateUser(
        UserAttributes(data: {'name': name.trim()}),
      );

      final user = response.user;
      if (user == null) {
        throw Exception('Failed to update profile. Please try again.');
      }

      return _mapUser(user);
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception('Unable to update profile right now. Please try again.');
    }
  }

  /// Logs out the current user.
  ///
  Future<void> logout() async {
    try {
      await _client.auth.signOut();
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception('Unable to logout right now. Please try again.');
    }
  }

  /// Returns the currently authenticated user, or null if not logged in.
  ///
  UserModel? getCurrentUser() {
    final user = _client.auth.currentUser;
    if (user == null) return null;
    return _mapUser(user);
  }

  /// Initiates Google Sign In via OAuth.
  Future<void> loginWithGoogle() async {
    try {
      await _client.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: 'outfitoracle://callback-auth',
      );
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception('Unable to sign in with Google right now.');
    }
  }
}
