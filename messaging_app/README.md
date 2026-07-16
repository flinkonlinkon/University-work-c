# Messaging App — Phase 1

Clean-architecture, feature-first Flutter scaffold: theme system,
responsive (mobile/tablet/desktop) shell, routing with auth guards,
and a complete phone-OTP + social-login-ready authentication flow
backed by Supabase.

## What's in this phase

- **`pubspec.yaml`** — full dependency set for the whole app (chat,
  media, calls, notifications, etc.), even though later phases wire
  most of it up. This avoids churn on the manifest later.
- **`lib/core/theme`** — `AppColors`, `AppTextStyles`, `AppTheme`
  (Material 3, light + dark, primary `#4F8CFF` / accent `#7B61FF`,
  16–24px corner radii).
- **`lib/core/widgets/responsive_layout.dart`** — `Breakpoints`,
  `ResponsiveLayout`, and `AdaptiveShell` (the Discord/Telegram-style
  sidebar + content + detail pane layout for tablet/desktop; mobile
  falls back to single-pane navigation via the router).
- **`lib/core/router`** — `go_router` config with auth-state-based
  redirects (`splash → onboarding → login → otp → profile setup →
  chat list`), driven by `authStatusProvider`.
- **`lib/core/services`** — `SecureStorageService` (tokens/sensitive
  flags) and `LocalCacheService` (Hive boxes for chats/messages/outbox,
  ready for Phase 3's offline queue).
- **`lib/features/auth`** — full clean-architecture slice:
  `domain/entities/app_user.dart` (Freezed), `domain/repositories`
  (interface), `data/datasources` + `data/repositories` (Supabase
  Auth + `profiles` table), `presentation/providers` (Riverpod),
  and screens for splash, onboarding, phone login, OTP verification,
  and profile setup.
- **`lib/features/chat`, `settings`** — placeholder screens so the
  router and `AdaptiveShell` are fully navigable end to end; Phase 3
  replaces the chat placeholders with real Realtime data.

## Before this runs

This was written outside of a Flutter environment (no SDK, no network
in this sandbox), so nothing has been `pub get`'d, code-generated, or
compiled yet. To get it running locally:

```bash
flutter pub get

# Generates app_user.freezed.dart, app_user.g.dart, and any other
# @freezed / @JsonSerializable / @riverpod outputs referenced via
# `part '...'` directives.
dart run build_runner build --delete-conflicting-outputs
```

### Configure Supabase

Copy `env.example.json` to `env.json` and fill in your project's URL
and anon key (find these in Supabase dashboard → Project Settings →
API). `env.json` is git-ignored.

```bash
flutter run --dart-define-from-file=env.json
```

Until a `profiles` table exists (Phase 2 ships the SQL schema), the
app will run and let you navigate the onboarding/login UI, but OTP
verification and profile setup calls will fail — that's expected at
this stage.

### Platform notes

- **Google/Apple sign-in**: `AuthRepositoryImpl.signInWithGoogle/Apple`
  are intentionally `UnimplementedError` stubs. Wire `google_sign_in`
  / `sign_in_with_apple` in the presentation layer (button `onPressed`
  in `social_login_button.dart`), then call
  `AuthRemoteDataSource.signInWithGoogleIdToken` /
  `signInWithAppleIdToken` with the resulting token. This is called
  out explicitly rather than guessed at, since it requires your own
  OAuth client IDs.
- **Fonts**: the theme references an `Inter` font family; add the TTFs
  under `assets/fonts/` and uncomment the `fonts:` block in
  `pubspec.yaml`, or swap `AppTextStyles.fontFamily` to a bundled
  system font if you'd rather skip that for now.
- **Firebase**: `firebase_core` / `firebase_messaging` are in
  `pubspec.yaml` for Phase 4 (push notifications) but not initialized
  in `main.dart` yet — that lands with the notifications feature.

## What's next

- **Phase 2**: complete Postgres schema + RLS policies (`profiles`,
  `devices`, `chats`, `chat_members`, `messages`, `message_reads`,
  `attachments`, `groups`, `group_members`, `calls`, `stories`,
  `story_views`, `notifications`, `privacy_settings`,
  `blocked_users`), Supabase Storage buckets, and finishing the auth
  repository's real behavior against that schema.
- **Phase 3**: chat feature (Realtime messaging, media upload,
  offline queueing via `LocalCacheService`).
- **Phase 4**: groups, stories, call UI, push notifications.
- **Phase 5**: web polish, performance passes, tests, deployment
  checklist.

Say the word and I'll continue with Phase 2.
