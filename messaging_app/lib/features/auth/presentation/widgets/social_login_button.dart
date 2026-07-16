import 'package:flutter/material.dart';
import '../../../../core/widgets/app_button.dart';

class GoogleLoginButton extends StatelessWidget {
  const GoogleLoginButton({super.key, required this.onPressed, this.isLoading = false});

  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return AppSocialButton(
      label: 'Continue with Google',
      onPressed: onPressed,
      isLoading: isLoading,
      icon: const Icon(Icons.g_mobiledata_rounded, size: 26),
    );
  }
}

class AppleLoginButton extends StatelessWidget {
  const AppleLoginButton({super.key, required this.onPressed, this.isLoading = false});

  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return AppSocialButton(
      label: 'Continue with Apple',
      onPressed: onPressed,
      isLoading: isLoading,
      icon: const Icon(Icons.apple_rounded, size: 24),
    );
  }
}
