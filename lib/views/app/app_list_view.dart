import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../components/avatar/ember_avatar.dart';
import '../../logic/models/apk_model.dart';
import '../../logic/models/feed_model.dart';
import '../../logic/network/network_repo.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_decorations.dart';
import '../../theme/app_typography.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

class AppListView extends StatefulWidget {
  const AppListView({super.key});

  @override
  State<AppListView> createState() => _AppListViewState();
}

class _AppListViewState extends State<AppListView> {
  List<ApkItem> _apps = [];
  bool _isLoading = true;
  int _page = 1;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadApps();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
        _loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadApps() async {
    setState(() => _isLoading = true);
    _page = 1;
    final list = await NetworkRepo.getAppList(page: 1);
    if (mounted) {
      setState(() {
        _apps = list;
        _isLoading = false;
      });
    }
  }

  Future<void> _loadMore() async {
    if (_isLoading) return;
    final nextPage = _page + 1;
    dynamic lastItem;
    if (_apps.isNotEmpty) {
      lastItem = _apps.last.id;
    }
    final list = await NetworkRepo.getAppList(page: nextPage, lastItem: lastItem);
    if (mounted && list.isNotEmpty) {
      setState(() {
        _page = nextPage;
        _apps.addAll(list);
      });
    }
  }

  Future<void> _showAppDetail(ApkItem app) async {
    final detail = await NetworkRepo.getApkDetail(app.id);
    if (!mounted) return;
    SmartDialog.show(
      alignment: Alignment.center,
      builder: (context) => _AppDetailDialog(app: detail ?? app),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: _isLoading && _apps.isEmpty
                ? const Center(child: CircularProgressIndicator(color: AppColors.primary, strokeWidth: 2))
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    itemCount: _apps.length + 1,
                    itemBuilder: (context, index) {
                      if (index == _apps.length) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Center(
                            child: Text(
                              '— 已加载全部 —',
                              style: AppTypography.caption(color: AppColors.neutralLight),
                            ),
                          ),
                        );
                      }
                      final app = _apps[index];
                      return MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: () => _showAppDetail(app),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: AppDecorations.radiusLg,
                              border: Border.all(color: AppColors.borderSubtle, width: 1),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: AppDecorations.radiusMd,
                                  child: app.logo != null && app.logo!.isNotEmpty
                                      ? CachedNetworkImage(
                                          imageUrl: app.logo!,
                                          width: 56,
                                          height: 56,
                                          fit: BoxFit.cover,
                                          errorWidget: (_, __, ___) => Container(
                                            width: 56,
                                            height: 56,
                                            color: AppColors.surfaceRaised,
                                            child: const Icon(Icons.apps, color: AppColors.neutralLight),
                                          ),
                                        )
                                      : Container(
                                          width: 56,
                                          height: 56,
                                          color: AppColors.surfaceRaised,
                                          child: const Icon(Icons.apps, color: AppColors.neutralLight),
                                        ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Flexible(
                                            child: Text(
                                              app.title ?? app.shortTitle ?? app.packageName ?? '未知应用',
                                              style: AppTypography.subhead(fontSize: 15, fontWeight: FontWeight.w600),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          if (app.isHot) ...[
                                            const SizedBox(width: 6),
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                                              decoration: BoxDecoration(
                                                color: AppColors.accent.withValues(alpha: 0.12),
                                                borderRadius: AppDecorations.radiusSm,
                                              ),
                                              child: Text(
                                                '热门',
                                                style: TextStyle(fontSize: 10, color: AppColors.accent, fontWeight: FontWeight.w600),
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          if (app.score != null && app.score!.isNotEmpty)
                                            Text(
                                              '${app.score} 分',
                                              style: TextStyle(fontSize: 13, color: AppColors.accent, fontWeight: FontWeight.w600),
                                            ),
                                          if (app.apksize != null && app.apksize!.isNotEmpty) ...[
                                            const SizedBox(width: 8),
                                            Text('${app.apksize}', style: AppTypography.caption(fontSize: 12)),
                                          ],
                                          const SizedBox(width: 8),
                                          if (app.catName != null && app.catName!.isNotEmpty)
                                            Text(app.catName!, style: AppTypography.caption(fontSize: 12)),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${app.downCount?.isNotEmpty == true ? app.downCount : '${app.downnum ?? 0} 次下载'} · 更新于 ${FeedItem.formatDateline(app.dateline)}',
                                        style: AppTypography.caption(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: AppDecorations.radiusFull,
                                  ),
                                  child: Text(
                                    '安装',
                                    style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1.0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('应用', style: AppTypography.sectionHeading(fontSize: 20)),
              const SizedBox(height: 2),
              Text(
                '酷安应用市场热榜',
                style: AppTypography.small(fontSize: 12, color: AppColors.textSecondary),
              ),
            ],
          ),
          Row(
            children: [
              _buildHeaderTag('热门', withIcon: true),
              const SizedBox(width: 10),
              _buildHeaderTag('精选'),
              const SizedBox(width: 10),
              _buildHeaderTag('新应用'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderTag(String text, {bool withIcon = false}) {
    return GestureDetector(
      onTap: () => SmartDialog.showToast('敬请期待'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.primaryLight,
          borderRadius: AppDecorations.radiusFull,
        ),
        child: Row(
          children: [
            if (withIcon) ...[
              const Icon(Icons.local_fire_department, size: 14, color: AppColors.primary),
              const SizedBox(width: 4),
            ],
            Text(
              text,
              style: TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppDetailDialog extends StatelessWidget {
  final ApkItem app;

  const _AppDetailDialog({required this.app});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 420,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppDecorations.radiusLg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: AppDecorations.radiusMd,
                child: EmberAvatar(url: app.logo, fallbackText: app.title, size: 48),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      app.title ?? app.shortTitle ?? app.packageName ?? '',
                      style: AppTypography.subhead(fontSize: 17, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${app.packageName ?? ''} v${app.apkversionname ?? ''}',
                      style: AppTypography.caption(fontSize: 12),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => SmartDialog.dismiss(),
                icon: const Icon(Icons.close, size: 20, color: AppColors.neutral),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (app.score != null && app.score!.isNotEmpty)
            _infoRow(Icons.star_rounded, '评分', '${app.score} 分 (热门指数 ${app.hotNum ?? 0})'),
          if (app.downCount != null && app.downCount!.isNotEmpty)
            _infoRow(Icons.download_outlined, '下载', app.downCount!),
          if (app.apksize != null && app.apksize!.isNotEmpty)
            _infoRow(Icons.sd_storage_outlined, '大小', app.apksize!),
          if (app.developername != null && app.developername!.isNotEmpty)
            _infoRow(Icons.person_outline, '开发者', app.developername!),
          const SizedBox(height: 14),
          if (app.description != null && app.description!.isNotEmpty) ...[
            Text('简介', style: AppTypography.small(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
            const SizedBox(height: 6),
            Text(
              app.description!,
              style: AppTypography.body(fontSize: 13.5, color: AppColors.textPrimary, height: 1.5),
            ),
          ],
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: AppDecorations.radiusMd),
              ),
              onPressed: () => SmartDialog.showToast('桌面客户端暂不支持安装 APK'),
              child: const Text('安装 (仅移动端支持)', style: TextStyle(fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 15, color: AppColors.neutral),
          const SizedBox(width: 8),
          Text('$label：', style: AppTypography.small(fontSize: 13, color: AppColors.textSecondary)),
          Text(value, style: AppTypography.small(fontSize: 13, color: AppColors.textPrimary, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}