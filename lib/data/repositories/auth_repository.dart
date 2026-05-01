// auth_repository.dart
// Repository layer for authentication.
// Abstracts the auth service so that controllers don't depend on
// the concrete implementation (makes swapping to Supabase easier).

import '../models/user_model.dart';
import '../services/auth_service.dart';

/// [AuthRepository] provides a clean API for authentication operations.
/// Controllers call this repository rather than the service directly.
class AuthRepository {
  /// Reference to the underlying auth service.
  final AuthService _authService;

  /// Creates an [AuthRepository] with the given [AuthService].
  AuthRepository(this._authService);

  /// Attempts to log in with the given [email] and [password].
  ///
  /// Returns a [UserModel] on success.
  /// Throws an [Exception] with an error message on failure.
  Future<UserModel> login(String email, String password) async {
    return await _authService.login(email, password);
  }

  /// Registers a new user with [name], [email], and [password].
  ///
  /// Returns a [UserModel] on success.
  /// Throws an [Exception] on failure.
  Future<UserModel> signup(String name, String email, String password) async {
    return await _authService.signup(name, email, password);
  }

  /// Updates the user's profile information.
  Future<UserModel> updateProfile(String name) async {
    return await _authService.updateProfile(name);
  }

  /// Logs out the current user.
  Future<void> logout() async {
    return await _authService.logout();
  }

  /// Gets the currently authenticated user, or null.
  UserModel? getCurrentUser() {
    return _authService.getCurrentUser();
  }

  /// Initiates Google Sign In via OAuth.
  Future<void> loginWithGoogle() async {
    return await _authService.loginWithGoogle();
  }
}
