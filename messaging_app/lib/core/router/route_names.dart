import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Central place for route paths and typed navigation helpers, so
/// screens never construct route strings by hand and risk typos.
class RouteNames {
  RouteNames._();

  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const phoneLogin = '/login';
  static const otpVerification = '/login/otp';
  static const profileSetup = '/login/profile-setup';

  static const chatList = '/chats';
  static const chatConversation = '/chats/:chatId';
  static const settings = '/settings';

  static String chatConversationPath(String chatId) => '/chats/$chatId';

  static void goToOtpVerification(BuildContext context, {required String phone}) {
    context.push(otpVerification, extra: phone);
  }

  static void goToProfileSetup(BuildContext context) {
    context.go(profileSetup);
  }

  static void goToChatList(BuildContext context) {
    context.go(chatList);
  }

  static void goToChatConversation(BuildContext context, {required String chatId}) {
    context.push(chatConversationPath(chatId));
  }

  static void goToSettings(BuildContext context) {
    context.push(settings);
  }
}
