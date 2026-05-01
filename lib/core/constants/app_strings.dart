// app_strings.dart
// Contains every user-facing string literal in the Outfit Oracle app.
// No string should be hardcoded elsewhere — always reference this file.

/// [AppStrings] provides a single source of truth for all static text.
class AppStrings {
  AppStrings._(); // Prevent instantiation

  // ─── App Info ──────────────────────────────────────────────────────
  /// Application display name.
  static const String appName = 'Outfit Oracle';

  /// Application slogan displayed on splash, onboarding, and login.
  static const String slogan = 'Elegance Meets Confidence';

  // ─── Splash ────────────────────────────────────────────────────────
  static const String splashLoading = 'Loading...';

  // ─── Onboarding ────────────────────────────────────────────────────
  static const String onboardingTitle1 = 'Discover Your Style';
  static const String onboardingDesc1 =
      'Upload your photo and let our AI analyze your unique features to find styles that truly complement you.';

  static const String onboardingTitle2 = 'Smart Skin Tone Detection';
  static const String onboardingDesc2 =
      'Our intelligent algorithm detects your skin tone and gender to curate outfit recommendations tailored just for you.';

  static const String onboardingTitle3 = 'Outfits Made For You';
  static const String onboardingDesc3 =
      'Get personalized western and eastern outfit recommendations that match your skin tone perfectly.';

  static const String getStarted = 'Get Started';
  static const String next = 'Next';
  static const String skip = 'Skip';

  // ─── Auth ──────────────────────────────────────────────────────────
  static const String login = 'Sign In';
  static const String loginSubtitle = 'Your wardrobe awaits you';
  static const String signup = 'Create Account';
  static const String signupSubtitle = 'Join the style revolution';
  static const String email = 'Email';
  static const String emailHint = 'Enter your email';
  static const String password = 'Password';
  static const String passwordHint = 'Enter your password';
  static const String confirmPassword = 'Confirm Password';
  static const String confirmPasswordHint = 'Re-enter your password';
  static const String fullName = 'Full Name';
  static const String fullNameHint = 'Enter your full name';
  static const String forgotPassword = 'Forgot?';
  static const String noAccount = "Don't have an account? ";
  static const String haveAccount = 'Already have an account? ';
  static const String signUpLink = 'Create one';
  static const String signInLink = 'Sign in';
  static const String loginSuccess = 'Welcome back!';
  static const String loginError = 'Invalid email or password. Please try again.';
  static const String signupSuccess = 'Account created successfully!';
  static const String passwordMismatch = 'Passwords do not match.';
  static const String fieldRequired = 'This field is required.';
  static const String invalidEmail = 'Please enter a valid email address.';
  static const String passwordTooShort = 'Password must be at least 6 characters.';
  static const String logout = 'Logout';
  static const String logoutConfirm = 'Are you sure you want to logout?';
  static const String yes = 'Yes';
  static const String no = 'No';
  static const String cancel = 'Cancel';

  // ─── Home ──────────────────────────────────────────────────────────
  static const String welcomePrefix = 'Welcome,';
  static const String homeSubtitle = 'What would you like to try today?';
  static const String uploadPhoto = 'Upload Your Photo';
  static const String uploadPhotoDesc =
      'Take or select a photo to get personalized outfit recommendations.';
  static const String recentRecommendations = 'Recent Recommendations';
  static const String noRecommendations = 'No recommendations yet. Upload a photo to get started!';

  // ─── Bottom Navigation ─────────────────────────────────────────────
  static const String navHome = 'Home';
  static const String navHistory = 'History';
  static const String navProfile = 'Profile';

  // ─── Upload ────────────────────────────────────────────────────────
  static const String uploadTitle = 'Upload Photo';
  static const String chooseFromCamera = 'Take a Photo';
  static const String chooseFromGallery = 'Choose from Gallery';
  static const String imagePreview = 'Image Preview';
  static const String confirmAndAnalyze = 'Analyze My Style';
  static const String retakePhoto = 'Choose Another';
  static const String uploadInstructions =
      'For best results, use a well-lit photo showing your face and upper body clearly.';

  // ─── Recommendation ────────────────────────────────────────────────
  static const String recommendationTitle = 'Your Recommendations';
  static const String westernTab = 'Western';
  static const String easternTab = 'Eastern';
  static const String detectedGender = 'Detected Gender';
  static const String detectedSkinTone = 'Skin Tone';
  static const String viewDetails = 'View Details';
  static const String noOutfits = 'No outfits found for this category.';

  // ─── Outfit Detail ─────────────────────────────────────────────────
  static const String outfitDetail = 'Outfit Details';
  static const String topwear = 'Topwear';
  static const String bottomwear = 'Bottomwear';
  static const String footwear = 'Footwear';
  static const String color = 'Color';

  // ─── Profile ───────────────────────────────────────────────────────
  static const String profileTitle = 'My Profile';
  static const String editProfile = 'Edit Profile';
  static const String accountInfo = 'Account Information';

  // ─── Loading & Error ───────────────────────────────────────────────
  static const String loading = 'Loading...';
  static const String analyzing = 'Analyzing your photo...';
  static const String error = 'Something went wrong';
  static const String retry = 'Retry';
  static const String noInternet = 'Please check your internet connection.';
  static const String serverError = 'Server error. Please try again later.';
  static const String emptyState = 'Nothing to show here yet.';

  // ─── Static Auth Credentials ───────────────────────────────────────
  // TODO: Replace with Supabase authentication later
  static const String testEmail = 'admin@outfitoracle.com';
  static const String testPassword = 'oracle123';
  static const String testUserName = 'Outfit Oracle User';

  // ─── API ───────────────────────────────────────────────────────────
  // TODO: Replace with your actual API URL
  static const String apiBaseUrl = 'https://your-api-url.com';
  static const String recommendEndpoint = '/recommend';
}
