import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppDecorations {
  AppDecorations._();

  // Spacing constants (4px base grid)
  static const double s4 = 4.0;
  static const double s8 = 8.0;
  static const double s12 = 12.0;
  static const double s16 = 16.0;
  static const double s20 = 20.0;
  static const double s24 = 24.0;
  static const double s32 = 32.0;
  static const double s40 = 40.0;
  static const double s48 = 48.0;
  static const double s64 = 64.0;

  // Border Radii
  static const BorderRadius radiusSm = BorderRadius.all(Radius.circular(4.0));
  static const BorderRadius radiusMd = BorderRadius.all(Radius.circular(8.0)); // buttons, inputs
  static const BorderRadius radiusLg = BorderRadius.all(Radius.circular(12.0)); // cards, panels, modals
  static const BorderRadius radiusFull = BorderRadius.all(Radius.circular(9999.0)); // pills, avatars

  // Card Decoration
  static BoxDecoration cardDecoration({
    Color backgroundColor = AppColors.surface,
    bool isHovered = false,
    bool isSelected = false,
    Color? leftStripeColor,
  }) {
    return BoxDecoration(
      color: backgroundColor,
      borderRadius: radiusLg,
      border: Border.all(
        color: isSelected ? AppColors.primary : AppColors.border,
        width: isSelected ? 1.5 : 1.0,
      ),
      boxShadow: isHovered
          ? const [
              BoxShadow(
                color: Color.fromRGBO(28, 25, 23, 0.06),
                blurRadius: 16,
                offset: Offset(0, 4),
              )
            ]
          : null,
    );
  }

  // Button Hover Glow
  static List<BoxShadow> primaryButtonGlow = const [
    BoxShadow(
      color: Color.fromRGBO(194, 65, 12, 0.25),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];
}
