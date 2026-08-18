import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../../theme/app_decorations.dart';
import '../../components/buttons/ember_button.dart';
import '../../components/cards/ember_card.dart';
import '../../logic/models/feed_model.dart';
import '../../logic/network/network_repo.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CoolpicView extends StatefulWidget {
  const CoolpicView({super.key});

  @override
  State<CoolpicView> createState() => _CoolpicViewState();
}

class _CoolpicViewState extends State<CoolpicView> {
  List<FeedItem> _pics = [];
  bool _isLoading = true;
  int _page = 1;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadCoolpics();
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

  Future<void> _loadCoolpics() async {
    setState(() => _isLoading = true);
    _page = 1;
    final list = await NetworkRepo.getCoolPicList(page: 1);
    if (mounted) {
      setState(() {
        _pics = list;
        _isLoading = false;
      });
    }
  }

  Future<void> _loadMore() async {
    if (_isLoading) return;
    final nextPage = _page + 1;
    dynamic lastItem;
    if (_pics.isNotEmpty) {
      lastItem = _pics.last.id;
    }
    final list = await NetworkRepo.getCoolPicList(page: nextPage, lastItem: lastItem);
    if (mounted && list.isNotEmpty) {
      setState(() {
        _page = nextPage;
        _pics.addAll(list);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
            decoration: const BoxDecoration(
              color: AppColors.background,
              border: Border(bottom: BorderSide(color: AppColors.border, width: 1.0)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '酷图画廊',
                      style: AppTypography.sectionHeading(fontSize: 26),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '高清壁纸、摄影精选与视觉灵感画廊',
                      style: AppTypography.small(fontSize: 13, color: AppColors.textSecondary),
                    ),
                  ],
                ),
                EmberButton(
                  text: '刷新酷图',
                  icon: const Icon(Icons.refresh_rounded, size: 14),
                  size: EmberButtonSize.small,
                  variant: EmberButtonVariant.secondary,
                  onPressed: _loadCoolpics,
                ),
              ],
            ),
          ),

          // Grid View
          Expanded(
            child: _isLoading && _pics.isEmpty
                ? const Center(child: CircularProgressIndicator(color: AppColors.primary, strokeWidth: 2))
                : GridView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(24),
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 320,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: _pics.length,
                    itemBuilder: (context, index) {
                      final item = _pics[index];
                      final picUrl = item.picArr.isNotEmpty ? item.picArr.first : '';
                      return EmberCard(
                        padding: EdgeInsets.zero,
                        backgroundColor: AppColors.surface,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                child: picUrl.isNotEmpty
                                    ? CachedNetworkImage(
                                        imageUrl: picUrl,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) => Container(color: AppColors.surfaceRaised),
                                        errorWidget: (context, url, err) => Container(
                                          color: AppColors.surfaceRaised,
                                          child: const Icon(Icons.broken_image, color: AppColors.neutral),
                                        ),
                                      )
                                    : Container(color: AppColors.surfaceRaised),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.message ?? item.messageTitle ?? '酷图分享',
                                    style: AppTypography.body(fontSize: 13, fontWeight: FontWeight.w600),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Text(
                                        item.username ?? '酷友',
                                        style: AppTypography.caption(fontSize: 11, color: AppColors.neutral),
                                      ),
                                      const Spacer(),
                                      const Icon(Icons.thumb_up_alt_outlined, size: 12, color: AppColors.neutral),
                                      const SizedBox(width: 4),
                                      Text('${item.likenum ?? 0}', style: AppTypography.caption(fontSize: 11)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
