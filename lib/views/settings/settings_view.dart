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

  void _save() {
    SmartDialog.showToast('配置已保存');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
        children: [
          Text('设置', style: AppTypography.sectionHeading(fontSize: 20)),
          const SizedBox(height: 4),
          Text(
            '管理设备指纹与网络参数',
            style: AppTypography.small(fontSize: 12, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 20),

          _buildSectionHeader('设备参数'),
          const SizedBox(height: 10),
          EmberCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '设备唯一代码 (X-App-Device)',
                  style: AppTypography.small(fontSize: 13, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                EmberInput(
                  controller: _deviceCodeController,
                  placeholder: '32位 MD5 虚拟设备代码',
                ),
                const SizedBox(height: 16),
                Text(
                  '登录 Cookie (选填)',
                  style: AppTypography.small(fontSize: 13, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                EmberInput(
                  controller: _cookieController,
                  placeholder: '粘贴 Web 端 Cookie 可登录后获取更多内容',
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    EmberButton(
                      text: '保存配置',
                      size: EmberButtonSize.small,
                      onPressed: _save,
                    ),
                    const SizedBox(width: 12),
                    EmberButton(
                      text: '重置设备号',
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

          const SizedBox(height: 20),

          _buildSectionHeader('关于客户端'),
          const SizedBox(height: 10),
          EmberCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: AppDecorations.radiusLg,
                      ),
                      child: const Center(
                        child: Text(
                          '酷',
                          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '酷安 · Coolapk for Windows',
                          style: AppTypography.subhead(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '版本 1.1.0 · 基于 Flutter 非官方开源客户端',
                          style: AppTypography.caption(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  '本客户端通过 Coolapk 公开接口访问数据，仅供学习交流使用。数据版权归酷安（Coolapk）所有。',
                  style: AppTypography.small(fontSize: 12.5, color: AppColors.textSecondary, height: 1.5),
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
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.primary,
      ),
    );
  }
}