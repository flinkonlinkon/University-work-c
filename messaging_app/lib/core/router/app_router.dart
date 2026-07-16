import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/otp_verification_screen.dart';
import '../../features/auth/presentation/screens/phone_login_screen.dart';
import '../../features/auth/presentation/screens/profile_setup_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/chat/presentation/screens/chat_conversation_screen.dart';
import '../../features/chat/presentation/screens/chat_list_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import 'route_names.dart';

/// [appRouterProvider] bridges Riverpod's [authStatusProvider] into a
/// [ValueNotifier] so GoRouter's `refreshListenable` re-evaluates
/// `redirect` whenever auth state changes — e.g. a session expiring
/// mid-use immediately kicks the user back to the login flow.
final appRouterProvider = Provider<GoRouter>((ref) {
  final authStatusListenable = ValueNotifier<AuthStatus>(AuthStatus.loading);

  ref.listen(authStatusProvider, (previous, next) {
    authStatusListenable.value = next;
  }, fireImmediately: true);

  ref.onDispose(authStatusListenable.dispose);

  return GoRouter(
    initialLocation: RouteNames.splash,
    refreshListenable: authStatusListenable,
    redirect: (context, state) {
      final status = authStatusListenable.value;
      final path = state.matchedLocation;

      final onAuthFlow = path.startsWith(RouteNames.phoneLogin) ||
          path == RouteNames.onboarding ||
          path == RouteNames.splash;

      switch (status) {
        case AuthStatus.loading:
          return path == RouteNames.splash ? null : RouteNames.splash;
        case AuthStatus.signedOut:
          return onAuthFlow ? null : RouteNames.onboarding;
        case AuthStatus.needsProfile:
          return path == RouteNames.profileSetup ? null : RouteNames.profileSetup;
        case AuthStatus.signedIn:
          return onAuthFlow || path == RouteNames.profileSetup ? RouteNames.chatList : null;
      }
    },
    routes: [
      GoRoute(
        path: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.onboarding,
        builder: (context, state) => OnboardingScreen(
          onFinished: () => context.go(RouteNames.phoneLogin),
        ),
      ),
      GoRoute(
        path: RouteNames.phoneLogin,
        builder: (context, state) => const PhoneLoginScreen(),
      ),
      GoRoute(
        path: RouteNames.otpVerification,
        builder: (context, state) => OtpVerificationScreen(
          phoneNumber: state.extra as String? ?? '',
        ),
      ),
      GoRoute(
        path: RouteNames.profileSetup,
        builder: (context, state) => const ProfileSetupScreen(),
      ),
      GoRoute(
        path: RouteNames.chatList,
        builder: (context, state) => const ChatListScreen(),
      ),
      GoRoute(
        path: RouteNames.chatConversation,
        builder: (context, state) => ChatConversationScreen(
          chatId: state.pathParameters['chatId']!,
        ),
      ),
      GoRoute(
        path: RouteNames.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});
