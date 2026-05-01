// main.dart
// Entry point for the Outfit Oracle app.
// Initialises Flutter bindings, ScreenUtil, GetX, and SharedPreferences.
// Sets up the root MaterialApp with GetX routing.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/constants/app_strings.dart';
import 'core/constants/supabase_config.dart';
import 'core/theme/app_theme.dart';
import 'presentation/bindings/app_bindings.dart';
import 'presentation/widgets/global_talk_with_us_button.dart';
import 'routes/app_routes.dart';

/// App entry point — initialises services and launches the widget tree.
void main() async {
  // Ensure Flutter bindings are ready before async calls
  WidgetsFlutterBinding.ensureInitialized();

  // Lock orientation to portrait mode only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set status bar style for a clean look
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  SupabaseConfig.validate();
  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.publishableKey,
  );

  // Run the app
  runApp(const OutfitOracleApp());
}

/// [OutfitOracleApp] is the root widget that configures ScreenUtil,
/// GetMaterialApp, theming, and route management.
class OutfitOracleApp extends StatelessWidget {
  const OutfitOracleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      // Design size based on standard mobile viewport
      designSize: const Size(375, 812),
      minTextAdapt: true, // adapt text size to screen
      splitScreenMode: true, // support split-screen
      builder: (context, child) {
        return GetMaterialApp(
          title: AppStrings.appName, // app title
          debugShowCheckedModeBanner: false, // hide debug banner
          initialBinding: AppBindings(),

          // Apply the custom light theme
          theme: AppTheme.lightTheme,

          // Initial route — splash screen
          initialRoute: AppRoutes.splash,

          // Registered routes from app_routes.dart
          getPages: AppRoutes.pages,

          builder: (context, child) {
            return child ?? const SizedBox.shrink();
          },

          // Default transition for navigation
          defaultTransition: Transition.fadeIn,
          transitionDuration: const Duration(milliseconds: 300),
        );
      },
    );
  }
}
