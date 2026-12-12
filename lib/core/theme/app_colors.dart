import 'package:flutter/material.dart';

/// Brand palette from the assessment brief.
abstract final class AppColors {
  static const Color brand = Color(0xFF0891B2);
  static const Color brandTint = Color(0xFFE6F6FA);
  static const Color ink = Color(0xFF0F2530);
  static const Color danger = Color(0xFFE5484D);

  static const ColorScheme light = ColorScheme(
    brightness: Brightness.light,
    primary: brand,
    onPrimary: Colors.white,
    primaryContainer: brandTint,
    onPrimaryContainer: ink,
    secondary: Color(0xFF3D6577),
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFDCEEF3),
    onSecondaryContainer: ink,
    error: danger,
    onError: Colors.white,
    errorContainer: Color(0xFFFDECEC),
    onErrorContainer: danger,
    surface: Color(0xFFFFFFFF),
    onSurface: ink,
    surfaceContainerHighest: Color(0xFFF3F9FB),
    onSurfaceVariant: Color(0xFF5C7480),
    outline: Color(0xFFB9CFD8),
    outlineVariant: Color(0xFFDCE9ED),
    shadow: Color(0x140F2530),
  );

  static const ColorScheme dark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF4FC8DE),
    onPrimary: Color(0xFF04212A),
    primaryContainer: Color(0xFF123A46),
    onPrimaryContainer: Color(0xFFDDF4FA),
    secondary: Color(0xFF9FC6D3),
    onSecondary: Color(0xFF08202A),
    secondaryContainer: Color(0xFF1B3A46),
    onSecondaryContainer: Color(0xFFDDF4FA),
    error: Color(0xFFFF7B7E),
    onError: Color(0xFF2A0708),
    errorContainer: Color(0xFF43201F),
    onErrorContainer: Color(0xFFFFD9D9),
    surface: Color(0xFF0E2530),
    onSurface: Color(0xFFE6F6FA),
    surfaceContainerHighest: Color(0xFF163440),
    onSurfaceVariant: Color(0xFFA6C2CC),
    outline: Color(0xFF375A66),
    outlineVariant: Color(0xFF1F3E49),
    shadow: Color(0x66000000),
  );

  static Color readFade(ColorScheme scheme) => scheme.onSurface.withValues(
    alpha: scheme.brightness == Brightness.dark ? 0.45 : 0.55,
  );
}
