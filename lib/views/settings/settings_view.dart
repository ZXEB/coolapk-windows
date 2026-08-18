import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../../theme/app_decorations.dart';
import '../../components/buttons/ember_button.dart';
import '../../components/cards/ember_card.dart';
import '../../components/inputs/ember_input.dart';
import '../../logic/utils/storage_util.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  final TextEditingController _deviceCodeController = TextEditingController();
  final TextEditingController _cookieController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _deviceCodeController.text = StorageUtil.deviceCode;
    _cookieController.text = StorageUtil.cookie;
  }

  @override
  void dispose() {
    _deviceCodeController.dispose();
    _cookieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
        children: [
          Text(
            '偏好与系统设置',
            style: AppTypography.sectionHeading(fontSize: 26),
          ),
          const SizedBox(height: 4),
          Text(
            '管理桌面客户端外观、网络参数与设备特征标识',
            style: AppTypography.small(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 24),

          // Section 1: Ember Studio Design
          _buildSectionHeader('视觉设计体系 (Ember Studio)'),
          const SizedBox(height: 12),
          EmberCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '主色调：赤陶色 (Terracotta #C2410C)',
                      style: AppTypography.body(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '遵循 Design.md 规范：采用 Playfair Display 衬线标题、Source Sans 3 清晰正文以及 Fira Code 代码字体，搭配温暖大地色系打造工匠质感。',
                  style: AppTypography.small(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Section 2: Device & Authentication
          _buildSectionHeader('设备指纹与安全参数'),
          const SizedBox(height: 12),
          EmberCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '设备唯一代码 (X-App-Device)',
                  style: AppTypography.small(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                EmberInput(
                  controller: _deviceCodeController,
                  placeholder: '32位 MD5 虚拟设备代码',
                ),
                const SizedBox(height: 16),
                Text(
                  '用户登录 Cookie (SESSID / Token)',
                  style: AppTypography.small(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                EmberInput(
                  controller: _cookieController,
                  placeholder: '输入酷安 Web/App 登录 Cookie',
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    EmberButton(
                      text: '保存配置',
                      size: EmberButtonSize.small,
                      onPressed: () {
                        SmartDialog.showToast('配置已保存');
                      },
                    ),
                    const SizedBox(width: 12),
                    EmberButton(
                      text: '重置默认设备号',
                      variant: EmberButtonVariant.secondary,
                      size: EmberButtonSize.small,
                      onPressed: () {
                        setState(() {
                          _deviceCodeController.text = StorageUtil.deviceCode;
                        });
                        SmartDialog.showToast('已重置');
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Section 3: About
          _buildSectionHeader('关于客户端'),
          const SizedBox(height: 12),
          EmberCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Coolapk Windows (Ember Studio)',
                  style: AppTypography.subhead(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  '版本 1.0.0 (Release) · 基于 Flutter 3 与开源 API 逆向规范构建',
                  style: AppTypography.caption(color: AppColors.neutral),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: AppTypography.subhead(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }
}
