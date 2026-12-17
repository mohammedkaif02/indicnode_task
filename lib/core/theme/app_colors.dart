import 'package:flutter/material.dart';

/// Semantic color tokens for the Unified Service Dashboard.
///
/// Separates surface, ink, and service-category accents so light and dark
/// themes maintain consistent contrast and visual hierarchy.
@immutable
class AppColors {
  const AppColors._();

  // Brand & Primary Accents
  static const Color primaryLight = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF60A5FA);

  // Canvas & Surfaces
  static const Color backgroundLight = Color(0xFFF5F7FB);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceElevatedLight = Color(0xFFF0F4FA);
  static const Color borderLight = Color(0xFFE2E8F0);

  static const Color backgroundDark = Color(0xFF0B101B);
  static const Color surfaceDark = Color(0xFF131B2B);
  static const Color surfaceElevatedDark = Color(0xFF1B2538);
  static const Color borderDark = Color(0xFF243047);

  // Typography Ink
  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF475569);
  static const Color textMutedLight = Color(0xFF64748B);

  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFFCBD5E1);
  static const Color textMutedDark = Color(0xFF94A3B8);

  // Semantic Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color urgent = Color(0xFFEF4444);
  static const Color info = Color(0xFF0284C7);

  // Service Category Accents
  static const Color communicationAccent = Color(0xFF4F46E5);
  static const Color transportationAccent = Color(0xFF0D9488);
  static const Color weatherAccent = Color(0xFFD97706);
  static const Color musicAccent = Color(0xFFDB2777);
}
