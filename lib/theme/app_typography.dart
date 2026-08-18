import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  static const String _fontFamily = 'Microsoft YaHei';

  static const double _letterSpacing = 0.0;

  static TextStyle _base({
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textPrimary,
    double height = 1.4,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: _letterSpacing,
    );
  }

  static TextStyle display({
    double fontSize = 32,
    FontWeight fontWeight = FontWeight.bold,
    Color color = AppColors.textPrimary,
    double? height,
  }) {
    return _base(fontSize: fontSize, fontWeight: fontWeight, color: color, height: height ?? 1.2);
  }

  static TextStyle headline({
    double fontSize = 24,
    FontWeight fontWeight = FontWeight.bold,
    Color color = AppColors.textPrimary,
  }) {
    return _base(fontSize: fontSize, fontWeight: fontWeight, color: color, height: 1.3);
  }

  static TextStyle sectionHeading({
    double fontSize = 20,
    FontWeight fontWeight = FontWeight.w700,
    Color color = AppColors.textPrimary,
  }) {
    return _base(fontSize: fontSize, fontWeight: fontWeight, color: color, height: 1.3);
  }

  static TextStyle subhead({
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w600,
    Color color = AppColors.textPrimary,
  }) {
    return _base(fontSize: fontSize, fontWeight: fontWeight, color: color);
  }

  static TextStyle body({
    double fontSize = 15,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textPrimary,
    double height = 1.5,
  }) {
    return _base(fontSize: fontSize, fontWeight: fontWeight, color: color, height: height);
  }

  static TextStyle small({
    double fontSize = 13,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textSecondary,
    double height = 1.4,
  }) {
    return _base(fontSize: fontSize, fontWeight: fontWeight, color: color, height: height);
  }

  static TextStyle caption({
    double fontSize = 12,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.neutral,
  }) {
    return _base(fontSize: fontSize, fontWeight: fontWeight, color: color, height: 1.3);
  }

  static TextStyle overline({
    double fontSize = 11,
    FontWeight fontWeight = FontWeight.w500,
    Color color = AppColors.neutral,
    double letterSpacing = 0.5,
  }) {
    return _base(fontSize: fontSize, fontWeight: fontWeight, color: color).copyWith(letterSpacing: letterSpacing);
  }

  static TextStyle code({
    double fontSize = 13,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textPrimary,
  }) {
    return TextStyle(
      fontFamily: 'Consolas',
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }
}