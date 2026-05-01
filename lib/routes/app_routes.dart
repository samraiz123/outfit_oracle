// app_routes.dart
// Defines routing configuration for the Outfit Oracle app using GetX.

import 'package:get/get.dart';
import '../presentation/screens/landing_screen.dart';
import '../presentation/screens/login_screen.dart';
import '../presentation/screens/splash_screen.dart';
import '../presentation/screens/signup_screen.dart';
import '../presentation/screens/main_navigation_screen.dart';
import '../presentation/screens/onboarding_screen.dart';
import '../presentation/screens/outfit_detail_screen.dart';
import '../presentation/screens/recommendation_screen.dart';
import '../presentation/screens/upload_screen.dart';
import '../presentation/screens/support_chat_screen.dart';
import '../presentation/screens/admin/admin_panel_screen.dart';
import '../presentation/screens/admin/admin_login_screen.dart';

class AppRoutes {
  AppRoutes._(); // Private constructor to prevent instantiation

  // Route Names
  static const String splash = '/';
  static const String landing = '/landing';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String onboarding = '/onboarding';
  static const String outfitDetail = '/outfitDetail';
  static const String recommendation = '/recommendation';
  static const String upload = '/upload';
  static const String supportChat = '/supportChat';
  static const String adminPanel = '/adminPanel';
  static const String adminLogin = '/adminLogin';

  // Pages List for GetMaterialApp
  static final List<GetPage> pages = [
    GetPage(
      name: splash,
      page: () => const SplashScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: landing,
      page: () => const LandingScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: login,
      page: () => const LoginScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: signup,
      page:
          () =>
              const SignupScreen(), // Keeping old signup for now as it wasn't redesigned in screenshots
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: home,
      page: () => MainNavigationScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: onboarding,
      page: () => const OnboardingScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: outfitDetail,
      page: () => const OutfitDetailScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: recommendation,
      page: () => const RecommendationScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: upload,
      page: () => const UploadScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: supportChat,
      page: () => const SupportChatScreen(),
      transition: Transition.downToUp,
      fullscreenDialog: true,
    ),
    GetPage(
      name: adminPanel,
      page: () => AdminPanelScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: adminLogin,
      page: () => const AdminLoginScreen(),
      transition: Transition.rightToLeftWithFade,
    ),
  ];
}
