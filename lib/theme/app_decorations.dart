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

  // Border Radii (酷安官方风格: 圆角较小)
  static const BorderRadius radiusSm = BorderRadius.all(Radius.circular(4.0));
  static const BorderRadius radiusMd = BorderRadius.all(Radius.circular(6.0)); // buttons, inputs
  static const BorderRadius radiusLg = BorderRadius.all(Radius.circular(8.0)); // cards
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
                color: Color.fromRGBO(0, 0, 0, 0.05),
                blurRadius: 12,
                offset: Offset(0, 3),
              )
            ]
          : null,
    );
  }

  // Button Hover Glow
  static List<BoxShadow> primaryButtonGlow = const [
    BoxShadow(
      color: Color.fromRGBO(80, 153, 255, 0.35),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];
}