# AI Breathing App

<div align="center">

## App Screenshots

<img src="assets/images/app/Simulator%20Screenshot%20-%20iPhone%2016%20Pro%20-%202025-10-28%20at%2015.55.34.png" width="240" />
<img src="assets/images/app/Simulator%20Screenshot%20-%20iPhone%2016%20Pro%20-%202025-10-28%20at%2015.55.41.png" width="240" />
<img src="assets/images/app/Simulator%20Screenshot%20-%20iPhone%2016%20Pro%20-%202025-10-28%20at%2015.55.46.png" width="240" />
<img src="assets/images/app/Simulator%20Screenshot%20-%20iPhone%2016%20Pro%20-%202025-10-28%20at%2015.55.49.png" width="240" />
<img src="assets/images/app/Simulator%20Screenshot%20-%20iPhone%2016%20Pro%20-%202025-10-28%20at%2015.55.57.png" width="240" />
<img src="assets/images/app/Simulator%20Screenshot%20-%20iPhone%2016%20Pro%20-%202025-10-28%20at%2015.57.25.png" width="240" />
<img src="assets/images/app/Simulator%20Screenshot%20-%20iPhone%2016%20Pro%20-%202025-10-28%20at%2015.57.42.png" width="240" />
<img src="assets/images/app/Simulator%20Screenshot%20-%20iPhone%2016%20Pro%20-%202025-10-28%20at%2015.57.48.png" width="240" />

</div>

Medium-scale Flutter app scaffold for a breathing exercises application.

## Tech Stack

- **Routing**: `go_router`
- **State management**: `flutter_riverpod`
- **Backend**: `supabase_flutter`
- **Persistence**: `shared_preferences` (onboarding flag)
- **UI**: Material 3, reusable widgets

## Project Structure (lib/)

```
lib/
  app/
    app.dart                 # Root app widget (MaterialApp.router)
    router/app_router.dart   # GoRouter routes and configuration
    theme/app_theme.dart     # Material 3 light/dark themes
  core/
    services/supabase_service.dart  # Supabase init and client
    providers/app_providers.dart    # Global providers
    storage/onboarding_storage.dart # Onboarding seen flag
  features/
    onboarding/presentation/onboarding_screen.dart
    auth/presentation/login_screen.dart
    home/presentation/home_screen.dart
  common/
    widgets/app_button.dart
    widgets/app_text_field.dart
    widgets/gap.dart
  main.dart                  # Entry point: initializes Supabase + ProviderScope
```

## Setup

1. Install dependencies
   ```bash
   flutter pub get
   ```
2. Configure Supabase

   - Provide your credentials via Dart defines (recommended for dev):
     ```bash
     flutter run \
       --dart-define=SUPABASE_URL=https://YOUR-PROJECT.supabase.co \
       --dart-define=SUPABASE_ANON_KEY=YOUR-ANON-KEY
     ```
   - Or edit `lib/core/services/supabase_service.dart` placeholders.

3. Run the app
   ```bash
   flutter run
   ```

## Theming

- Material 3 via `ThemeData(useMaterial3: true)` and `ColorScheme.fromSeed` in `app/theme/app_theme.dart`.
- Adjust the seed color or add component themes as needed.

## Routing

- See `app/router/app_router.dart` for routes: `/onboarding`, `/login`, `/home`.
- Use `context.go('/path')` for navigation.

## Riverpod

- Wraps the app with `ProviderScope` in `main.dart`.
- Add new providers under `core/providers/`.

## Onboarding

- `OnboardingStorage` persists a boolean flag in `SharedPreferences`.
- Flow currently starts at `/onboarding`. You can enhance with guards to skip when already seen.

## Auth

- `LoginScreen` demonstrates email/password with Supabase.
- Replace with your own UI/flows (magic link, OAuth, etc.).

## Testing

- `test/widget_test.dart` pumps `BreathingApp` inside `ProviderScope` as a smoke test.

## riverpod code generation

- `riverpod_generator`
  dart run build_runner watch -d

## text styles

Display (very large)
• displayLarge → 57 → weight 400, letterSpacing: -0.25
• displayMedium → 45 → weight 400, letterSpacing: 0.0
• displaySmall → 36 → weight 400, letterSpacing: 0.0

Headline (large, but smaller than display)
• headlineLarge → 32 → weight 400, letterSpacing: 0.0
• headlineMedium → 28 → weight 400, letterSpacing: 0.0
• headlineSmall → 24 → weight 400, letterSpacing: 0.0

Title (section headers, emphasis text)
• titleLarge → 22 → weight 400, letterSpacing: 0.0
• titleMedium → 16 → weight 500, letterSpacing: +0.15
• titleSmall → 14 → weight 500, letterSpacing: +0.10

Body (paragraph text)
• bodyLarge → 16 → weight 400, letterSpacing: +0.50
• bodyMedium → 14 → weight 400, letterSpacing: +0.25
• bodySmall → 12 → weight 400, letterSpacing: +0.40

Label (buttons, chips, metadata)
• labelLarge → 14 → weight 500, letterSpacing: +0.10
• labelMedium → 12 → weight 500, letterSpacing: +0.50
• labelSmall → 11 → weight 500, letterSpacing: +0.50

video bases:
https://www.youtube.com/watch?v=W8d-2acPXKA


sql for create data base:
CREATE TABLE breathwork_session_records (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  breathwork_ids TEXT[] NOT NULL,
  start_time TIMESTAMPTZ NOT NULL,
  end_time TIMESTAMPTZ NOT NULL,
  total_duration_ms INTEGER NOT NULL,
  actual_duration_ms INTEGER NOT NULL,
  total_breathworks INTEGER NOT NULL,
  completed_breathworks INTEGER NOT NULL,
  was_completed BOOLEAN NOT NULL DEFAULT false,
  metadata JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Indexes for better query performance
CREATE INDEX idx_session_records_user_id ON breathwork_session_records(user_id);
CREATE INDEX idx_session_records_start_time ON breathwork_session_records(start_time DESC);
CREATE INDEX idx_session_records_user_start ON breathwork_session_records(user_id, start_time DESC);

-- Row Level Security
ALTER TABLE breathwork_session_records ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own session records"
  ON breathwork_session_records FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own session records"
  ON breathwork_session_records FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete their own session records"
  ON breathwork_session_records FOR DELETE
  USING (auth.uid() = user_id);