# outfit_oracle

A new Flutter project.

## Supabase Setup (Phase 1)

The app expects Supabase values through compile-time defines.

Run with:

```bash
flutter run \
	--dart-define=SUPABASE_URL=https://YOUR_PROJECT_REF.supabase.co \
	--dart-define=SUPABASE_PUBLISHABLE_KEY=YOUR_SUPABASE_PUBLISHABLE_KEY
```

Notes:

- Use only the publishable/anon key in client apps.
- Never put the service role key in Flutter code.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
