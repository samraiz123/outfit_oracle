class SupabaseConfig {
  SupabaseConfig._();

  static const String url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://placeholder.supabase.co',
  );
  static const String publishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
    defaultValue: 'placeholder_key',
  );

  static void validate() {
    // Only warn instead of throwing an error for local development/demonstration
    if (url == 'https://placeholder.supabase.co' ||
        publishableKey == 'placeholder_key') {
      print(
        'WARNING: Using placeholder Supabase configuration. Authentication will not work.',
      );
    }
  }
}
