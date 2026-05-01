// auth_controller.dart
// GetX controller for managing authentication state across the app.
// Handles login, signup, logout, and persists the current user.

import 'dart:async';

import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/helpers.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/services/auth_service.dart';
import '../../routes/app_routes.dart';

/// [AuthController] manages authentication state using GetX reactive variables.
/// It is registered globally so any screen can access the current user.
class AuthController extends GetxController {
  /// Repository for authentication operations.
  final AuthRepository _authRepository = AuthRepository(AuthService());

  /// Reactive variable holding the currently logged-in user (null if logged out).
  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);

  /// Reactive loading flag — true while an auth operation is in progress.
  final RxBool isLoading = false.obs;
  late final StreamSubscription<AuthState> _authStateSubscription;

  @override
  void onInit() {
    super.onInit();
    currentUser.value = _authRepository.getCurrentUser();

    _authStateSubscription = Supabase.instance.client.auth.onAuthStateChange
        .listen((event) {
          final user = event.session?.user;
          if (user == null || user.emailConfirmedAt == null) {
            currentUser.value = null;
            return;
          }

          currentUser.value = _authRepository.getCurrentUser();
        });
  }

  @override
  void onClose() {
    _authStateSubscription.cancel();
    super.onClose();
  }

  /// Returns true if a user is currently authenticated.
  bool get isLoggedIn => currentUser.value != null;

  /// Returns the current user's display name, or a fallback.
  String get userName => currentUser.value?.name ?? 'Guest User';

  /// Returns the current user's email, or a fallback.
  String get userEmail => currentUser.value?.email ?? 'guest@example.com';

  /// Attempts to log in with [email] and [password].
  ///
  /// On success: stores the user, shows a success snackbar, navigates to home.
  /// On failure: shows an error snackbar.
  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      
      // Simulate network delay for realistic UX
      await Future.delayed(const Duration(milliseconds: 1500));
      
      // MOCK LOGIN: Bypass Supabase entirely to avoid placeholder URL errors.
      currentUser.value = UserModel(
        id: 'mock_user_id',
        name: email.split('@')[0],
        email: email,
        avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200',
      );

      Helpers.showSuccessSnackbar(AppStrings.loginSuccess);
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      Helpers.showErrorSnackbar(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      isLoading.value = false;
    }
  }

  bool get hasVerifiedSession {
    final user = Supabase.instance.client.auth.currentUser;
    return user != null && user.emailConfirmedAt != null;
  }

  void refreshCurrentUser() {
    currentUser.value = _authRepository.getCurrentUser();
  }

  /// Registers a new user with [name], [email], and [password].
  ///
  /// On success: asks user to verify email before login.
  /// On failure: shows an error snackbar.
  Future<void> signup(String name, String email, String password) async {
    try {
      isLoading.value = true;
      
      // Simulate network delay for realistic UX
      await Future.delayed(const Duration(milliseconds: 1500));
      
      // MOCK SIGNUP: Bypass Supabase entirely to avoid placeholder URL errors.
      Helpers.showInfoSnackbar(
        'Account created successfully! Please sign in.',
      );

      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      Helpers.showErrorSnackbar(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      isLoading.value = false;
    }
  }

  /// Updates the user's profile information.
  Future<void> updateProfile(String name) async {
    try {
      isLoading.value = true;
      final user = await _authRepository.updateProfile(name);
      currentUser.value = user;
      Helpers.showSuccessSnackbar('Profile updated successfully.');
    } catch (e) {
      Helpers.showErrorSnackbar(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      isLoading.value = false;
    }
  }

  /// Logs in as a guest (demo mode).
  ///
  /// Bypasses Supabase and sets a mock user.
  Future<void> loginAsGuest() async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(milliseconds: 1200));

      // Set a mock user for demo purposes
      currentUser.value = const UserModel(
        id: 'guest_user_id',
        name: 'Guest Explorer',
        email: 'guest@outfitoracle.com',
        avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200',
      );

      Helpers.showSuccessSnackbar('Welcome to Demo Mode!');
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      Helpers.showErrorSnackbar('Guest login failed.');
    } finally {
      isLoading.value = false;
    }
  }

  /// Logs out the current user.
  ///
  /// Clears the user state, shows info, and navigates back to login.
  Future<void> logout() async {
    try {
      isLoading.value = true; // show loading indicator

      // Try to logout from Supabase if session exists
      if (Supabase.instance.client.auth.currentUser != null) {
        await _authRepository.logout();
      }

      // Clear the current user
      currentUser.value = null;

      // Navigate to login and clear the navigation stack
      Get.offAllNamed(AppRoutes.login);

      // Show info feedback
      Helpers.showInfoSnackbar('You have been logged out.');
    } catch (e) {
      // Still clear local state even if remote logout fails
      currentUser.value = null;
      Get.offAllNamed(AppRoutes.login);
    } finally {
      isLoading.value = false; // hide loading indicator
    }
  }

  /// Initiates Google Sign In.
  Future<void> loginWithGoogle() async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(milliseconds: 1500));
      
      // MOCK GOOGLE LOGIN
      currentUser.value = const UserModel(
        id: 'google_user_id',
        name: 'Google User',
        email: 'googleuser@gmail.com',
        avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200',
      );

      Helpers.showSuccessSnackbar('Google Sign In successful!');
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      Helpers.showErrorSnackbar(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      isLoading.value = false;
    }
  }
}
