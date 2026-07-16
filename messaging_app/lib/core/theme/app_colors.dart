import 'package:flutter/material.dart';

/// Centralized color palette for the app.
///
/// Primary: Blue #4F8CFF
/// Accent:  Purple #7B61FF
///
/// Do NOT reference raw color values anywhere else in the app —
/// always go through [AppColors] or the current [ColorScheme]
/// so theming stays consistent and easy to evolve.
class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFF4F8CFF);
  static const Color primaryDark = Color(0xFF3D6FE0);
  static const Color primaryLight = Color(0xFF7FACFF);

  static const Color accent = Color(0xFF7B61FF);
  static const Color accentDark = Color(0xFF6347E0);

  // Semantic
  static const Color success = Color(0xFF34C759);
  static const Color warning = Color(0xFFFFB020);
  static const Color error = Color(0xFFFF4D4F);
  static const Color info = Color(0xFF4F8CFF);

  // Message bubble status ticks
  static const Color sent = Color(0xFF9AA5B1);
  static const Color delivered = Color(0xFF9AA5B1);
  static const Color seen = Color(0xFF4F8CFF);

  // Light theme surfaces
  static const Color lightBackground = Color(0xFFF7F8FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFEFF2F6);
  static const Color lightBorder = Color(0xFFE3E7EC);
  static const Color lightTextPrimary = Color(0xFF14171F);
  static const Color lightTextSecondary = Color(0xFF6B7280);
  static const Color lightBubbleMine = Color(0xFF4F8CFF);
  static const Color lightBubbleOther = Color(0xFFFFFFFF);

  // Dark theme surfaces
  static const Color darkBackground = Color(0xFF15171C);
  static const Color darkSurface = Color(0xFF1D2027);
  static const Color darkSurfaceVariant = Color(0xFF262A33);
  static const Color darkBorder = Color(0xFF32363F);
  static const Color darkTextPrimary = Color(0xFFF5F6F8);
  static const Color darkTextSecondary = Color(0xFF9AA3B2);
  static const Color darkBubbleMine = Color(0xFF4F8CFF);
  static const Color darkBubbleOther = Color(0xFF262A33);

  // Glass effect overlays (used sparingly, e.g. call sheets, story overlays)
  static const Color glassLight = Color(0x99FFFFFF);
  static const Color glassDark = Color(0x991D2027);

  // Gradients
  static const LinearGradient brandGradient = LinearGradient(
    colors: [primary, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
