/// Non-secret, compile-time app configuration.
///
/// Secrets (Supabase anon key, Firebase keys, etc.) are injected via
/// --dart-define / --dart-define-from-file at build time so they never
/// live in source control. See README for the exact flags.
class AppConfig {
  AppConfig._();

  static const String appName = 'Messaging App';

  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: '',
  );

  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: '',
  );

  /// Breakpoints used by [ResponsiveLayout] to decide between
  /// mobile / tablet / desktop shells.
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;

  /// Pagination defaults.
  static const int messagePageSize = 30;
  static const int chatListPageSize = 25;

  static bool get isSupabaseConfigured =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
}
