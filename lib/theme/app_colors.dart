import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Terracotta
  static const Color primary = Color(0xFFC2410C); // Terracotta — CTAs, active states, links
  static const Color primaryHover = Color(0xFF9A3412); // Burnt sienna — hover states
  static const Color primaryLight = Color(0xFFFFF7ED); // Very subtle warm tint
  static const Color primaryRings = Color(0x1FC2410C); // Focus ring (12% opacity)

  // Accent
  static const Color accent = Color(0xFFF59E0B); // Amber — notifications, badges, highlights
  static const Color accentHover = Color(0xFFD97706);
  static const Color accentLight = Color(0xFFFEF3C7);

  // Neutrals
  static const Color neutral = Color(0xFF78716C); // Stone — muted text, placeholders, metadata
  static const Color neutralLight = Color(0xFFA8A29E);
  static const Color neutralDark = Color(0xFF44403C);

  // Surfaces & Backgrounds
  static const Color background = Color(0xFFFAFAF9); // Warm white page background
  static const Color surface = Color(0xFFF5F5F4); // Cards, panels, modals
  static const Color surfaceRaised = Color(0xFFE7E5E4); // Hover states, selected rows, active tabs
  static const Color surfaceElevated = Color(0xFFFFFFFF); // Highest contrast card surface

  // Typography
  static const Color textPrimary = Color(0xFF1C1917); // Warm near-black
  static const Color textSecondary = Color(0xFF57534E); // Warm gray
  static const Color textMuted = Color(0xFF78716C); // Stone

  // Borders & Dividers
  static const Color border = Color(0xFFD6D3D1); // Warm gray borders
  static const Color borderSubtle = Color(0xFFE7E5E4); // Lighter divider

  // Semantics
  static const Color success = Color(0xFF16A34A); // Completed tasks, approved items
  static const Color warning = Color(0xFFD97706); // Due soon, needs attention
  static const Color error = Color(0xFFDC2626); // Overdue, failed, destructive actions
}
