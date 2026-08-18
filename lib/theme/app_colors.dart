import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // 酷安官方主题色
  static const Color primary = Color(0xFF5099FF); // 酷安蓝
  static const Color primaryDark = Color(0xFF3A7BFD); // 按压态
  static const Color primaryLight = Color(0xFFEBF3FF); // 浅蓝背景/标签
  static const Color primaryRings = Color(0x335099FF); // 聚焦光环

  // 点缀
  static const Color accent = Color(0xFFFF9D00); // 橙色: 高亮、精选
  static const Color accentLight = Color(0xFFFFF4E2);

  // 中性色
  static const Color neutral = Color(0xFF999999); // 次要文字
  static const Color neutralLight = Color(0xFFBBBBBB);
  static const Color neutralDark = Color(0xFF4D4D4D);

  // 背景与表面
  static const Color background = Color(0xFFF6F7F9); // 页面浅灰背景
  static const Color surface = Color(0xFFFFFFFF); // 卡片/面板 白色
  static const Color surfaceRaised = Color(0xFFF2F3F5); // 悬停/选中
  static const Color surfaceElevated = Color(0xFFFFFFFF);

  // 文字
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textMuted = Color(0xFF999999);

  // 边框
  static const Color border = Color(0xFFE8E9EB);
  static const Color borderSubtle = Color(0xFFF2F3F5);

  // 语义色
  static const Color success = Color(0xFF00AA4A);
  static const Color warning = Color(0xFFFF9500);
  static const Color error = Color(0xFFF44336);
}