import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  // Display font: Playfair Display
  static TextStyle display({
    double fontSize = 64,
    FontWeight fontWeight = FontWeight.bold,
    Color color = AppColors.textPrimary,
    double letterSpacing = -0.02,
    double? height,
  }) {
    return GoogleFonts.playfairDisplay(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: fontSize * letterSpacing,
      height: height,
    );
  }

  // Heading font: Playfair Display
  static TextStyle headline({
    double fontSize = 48,
    FontWeight fontWeight = FontWeight.bold,
    Color color = AppColors.textPrimary,
    double letterSpacing = -0.02,
  }) {
    return display(fontSize: fontSize, fontWeight: fontWeight, color: color, letterSpacing: letterSpacing);
  }

  static TextStyle sectionHeading({
    double fontSize = 28,
    FontWeight fontWeight = FontWeight.bold,
    Color color = AppColors.textPrimary,
    double letterSpacing = -0.02,
  }) {
    return display(fontSize: fontSize, fontWeight: fontWeight, color: color, letterSpacing: letterSpacing);
  }

  static TextStyle subhead({
    double fontSize = 20,
    FontWeight fontWeight = FontWeight.w600,
    Color color = AppColors.textPrimary,
  }) {
    return GoogleFonts.sourceSans3(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  // Body font: Source Sans 3 (regular & semibold)
  static TextStyle body({
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textPrimary,
    double height = 1.5,
  }) {
    return GoogleFonts.sourceSans3(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  static TextStyle small({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textSecondary,
    double height = 1.4,
  }) {
    return GoogleFonts.sourceSans3(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  static TextStyle caption({
    double fontSize = 12,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.neutral,
  }) {
    return GoogleFonts.sourceSans3(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle overline({
    double fontSize = 11,
    FontWeight fontWeight = FontWeight.w600,
    Color color = AppColors.neutral,
    double letterSpacing = 1.2,
  }) {
    return GoogleFonts.sourceSans3(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
    );
  }

  // Code font: Fira Code
  static TextStyle code({
    double fontSize = 13,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textPrimary,
  }) {
    return GoogleFonts.firaCode(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }
}
