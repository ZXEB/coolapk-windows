import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../../theme/app_decorations.dart';
import '../../components/buttons/ember_button.dart';
import '../../components/cards/feed_card.dart';
import '../../logic/models/feed_model.dart';
import '../../logic/network/network_repo.dart';
import '../../logic/network/api.dart';

class HomeFeedView extends StatefulWidget {
  final Function(FeedItem feed)? onFeedSelected;

  const HomeFeedView({super.key, this.onFeedSelected});

  @override
  State<HomeFeedView> createState() => _HomeFeedViewState();
}

class _HomeFeedViewState extends State<HomeFeedView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _tabs = ['推荐', '热榜', '精选', '问答'];
  final List<List<FeedItem>> _tabFeeds = [[], [], [], []];
  final List<bool> _tabLoading = [true, false, false, false];
  final List<int> _tabPages = [1, 1, 1, 1];

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(_handleTabChange);
    _loadFeeds(0);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
        _loadMore(_tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _handleTabChange() {
    if (_tabController.indexIsChanging) return;
    final index = _tabController.index;
    if (_tabFeeds[index].isEmpty && !_tabLoading[index]) {
      _loadFeeds(index);
    }
  }

  Future<void> _loadFeeds(int tabIndex) async {
    setState(() => _tabLoading[tabIndex] = true);
    _tabPages[tabIndex] = 1;

    List<FeedItem> result = [];
    switch (tabIndex) {
      case 0:
        result = await NetworkRepo.getHomeFeeds(page: 1);
        break;
      case 1:
        result = await NetworkRepo.getDataList(url: ApiConstants.feedHotList, page: 1);
        break;
      case 2:
        result = await NetworkRepo.getDataList(url: ApiConstants.feedDigestList, page: 1);
        break;
      case 3:
        result = await NetworkRepo.getQuestionList(page: 1);
        break;
    }

    if (mounted) {
      setState(() {
        _tabFeeds[tabIndex] = result;
        _tabLoading[tabIndex] = false;
      });
    }
  }

  Future<void> _loadMore(int tabIndex) async {
    if (_tabLoading[tabIndex]) return;

    final nextPage = _tabPages[tabIndex] + 1;
    List<FeedItem> result = [];

    dynamic lastItem;
    if (_tabFeeds[tabIndex].isNotEmpty) {
      lastItem = _tabFeeds[tabIndex].last.id;
    }

    switch (tabIndex) {
      case 0:
        result = await NetworkRepo.getHomeFeeds(page: nextPage, lastItem: lastItem);
        break;
      case 1:
        result = await NetworkRepo.getDataList(url: ApiConstants.feedHotList, page: nextPage, lastItem: lastItem);
        break;
      case 2:
        result = await NetworkRepo.getDataList(url: ApiConstants.feedDigestList, page: nextPage, lastItem: lastItem);
        break;
      case 3:
        result = await NetworkRepo.getQuestionList(page: nextPage, lastItem: lastItem);
        break;
    }

    if (mounted && result.isNotEmpty) {
      setState(() {
        _tabPages[tabIndex] = nextPage;
        _tabFeeds[tabIndex].addAll(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Top bar with brand + tabs
          Container(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(bottom: BorderSide(color: AppColors.border, width: 1.0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: AppDecorations.radiusMd,
                          ),
                          child: const Center(
                            child: Text(
                              '酷',
                              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          '首页',
                          style: AppTypography.sectionHeading(fontSize: 20),
                        ),
                      ],
                    ),
                    EmberButton(
                      text: '刷新',
                      icon: const Icon(Icons.refresh_rounded, size: 15),
                      variant: EmberButtonVariant.secondary,
                      size: EmberButtonSize.small,
                      onPressed: () => _loadFeeds(_tabController.index),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TabBar(
                  controller: _tabController,
                  isScrollable: false,
                  dividerColor: Colors.transparent,
                  indicatorColor: AppColors.primary,
                  indicatorWeight: 2.0,
                  labelColor: AppColors.primary,
                  unselectedLabelColor: AppColors.textSecondary,
                  labelStyle: AppTypography.body(fontSize: 14, fontWeight: FontWeight.w600),
                  unselectedLabelStyle: AppTypography.body(fontSize: 14),
                  tabs: _tabs.map((tab) => Tab(text: tab)).toList(),
                ),
              ],
            ),
          ),

          // Main feed list
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: List.generate(_tabs.length, (index) {
                if (_tabLoading[index] && _tabFeeds[index].isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                      strokeWidth: 2,
                    ),
                  );
                }

                if (_tabFeeds[index].isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.inbox_outlined, size: 48, color: AppColors.neutral),
                        const SizedBox(height: 12),
                        Text(
                          '暂无数据',
                          style: AppTypography.body(color: AppColors.neutral),
                        ),
                        const SizedBox(height: 16),
                        EmberButton(
                          text: '重新加载',
                          size: EmberButtonSize.small,
                          variant: EmberButtonVariant.secondary,
                          onPressed: () => _loadFeeds(index),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  controller: index == _tabController.index ? _scrollController : null,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  itemCount: _tabFeeds[index].length + 1,
                  itemBuilder: (context, itemIdx) {
                    if (itemIdx == _tabFeeds[index].length) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Center(
                          child: Text(
                            '— 已经到底了 —',
                            style: AppTypography.caption(color: AppColors.neutralLight),
                          ),
                        ),
                      );
                    }
                    final feed = _tabFeeds[index][itemIdx];
                    return FeedCard(
                      feed: feed,
                      onTap: () {
                        if (widget.onFeedSelected != null) {
                          widget.onFeedSelected!(feed);
                        }
                      },
                    );
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}