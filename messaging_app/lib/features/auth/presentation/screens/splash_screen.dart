import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Shown immediately on cold start while [authStateProvider] resolves
/// the current session. The router redirects away from here as soon
/// as a definitive auth status is known — this screen never contains
/// navigation logic itself.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: const BoxDecoration(
                gradient: AppColors.brandGradient,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 44),
            ),
            const SizedBox(height: 24),
            Text(
              'Messaging App',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 32),
            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            ),
          ],
        ),
      ),
    );
  }
}
