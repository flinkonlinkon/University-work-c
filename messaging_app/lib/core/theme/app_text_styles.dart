import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Typography scale for the app.
///
/// Swap [fontFamily] for a custom font (e.g. Inter) once the font
/// assets are added under assets/fonts and declared in pubspec.yaml.
class AppTextStyles {
  AppTextStyles._();

  static const String fontFamily = 'Inter';

  static TextStyle _base({
    required double size,
    required FontWeight weight,
    required Color color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  // Display / headers
  static TextStyle displayLarge(Color color) =>
      _base(size: 32, weight: FontWeight.w700, color: color, height: 1.2);

  static TextStyle headlineMedium(Color color) =>
      _base(size: 24, weight: FontWeight.w700, color: color, height: 1.25);

  static TextStyle headlineSmall(Color color) =>
      _base(size: 20, weight: FontWeight.w600, color: color, height: 1.3);

  static TextStyle titleMedium(Color color) =>
      _base(size: 17, weight: FontWeight.w600, color: color, height: 1.3);

  // Body
  static TextStyle bodyLarge(Color color) =>
      _base(size: 16, weight: FontWeight.w400, color: color, height: 1.4);

  static TextStyle bodyMedium(Color color) =>
      _base(size: 14, weight: FontWeight.w400, color: color, height: 1.4);

  static TextStyle bodySmall(Color color) =>
      _base(size: 12, weight: FontWeight.w400, color: color, height: 1.3);

  // Chat-specific
  static TextStyle messageBubble(Color color) =>
      _base(size: 15.5, weight: FontWeight.w400, color: color, height: 1.35);

  static TextStyle messageTimestamp(Color color) =>
      _base(size: 11, weight: FontWeight.w400, color: color);

  static TextStyle chatListName(Color color) =>
      _base(size: 16, weight: FontWeight.w600, color: color);

  static TextStyle chatListPreview(Color color) =>
      _base(size: 13.5, weight: FontWeight.w400, color: color);

  // Buttons / labels
  static TextStyle button(Color color) =>
      _base(size: 15, weight: FontWeight.w600, color: color, letterSpacing: 0.2);

  static TextStyle caption(Color color) =>
      _base(size: 11, weight: FontWeight.w500, color: color, letterSpacing: 0.3);

  // Convenience presets bound to semantic colors (light mode defaults)
  static final TextStyle errorText = bodySmall(AppColors.error);
}
