import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../../theme/app_decorations.dart';
import '../../components/buttons/ember_button.dart';
import '../../components/cards/feed_card.dart';
import '../../logic/models/feed_model.dart';
import '../../logic/network/network_repo.dart';

class HomeFeedView extends StatefulWidget {
  final Function(FeedItem feed)? onFeedSelected;

  const HomeFeedView({super.key, this.onFeedSelected});

  @override
  State<HomeFeedView> createState() => _HomeFeedViewState();
}

class _HomeFeedViewState extends State<HomeFeedView> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _tabs = ['头条推荐', '热门动态', '数码新讯', '好物体验'];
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
    if (tabIndex == 0) {
      result = await NetworkRepo.getHomeFeeds(page: 1);
    } else if (tabIndex == 1) {
      result = await NetworkRepo.getDataList(url: '/feed/hotList', page: 1);
    } else if (tabIndex == 2) {
      result = await NetworkRepo.getDataList(url: '/topic/tagDetail?tag=数码', page: 1);
    } else {
      result = await NetworkRepo.getDataList(url: '/feed/digestList', page: 1);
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

    if (tabIndex == 0) {
      result = await NetworkRepo.getHomeFeeds(page: nextPage, lastItem: lastItem);
    } else if (tabIndex == 1) {
      result = await NetworkRepo.getDataList(url: '/feed/hotList', page: nextPage, lastItem: lastItem);
    } else if (tabIndex == 2) {
      result = await NetworkRepo.getDataList(url: '/topic/tagDetail?tag=数码', page: nextPage, lastItem: lastItem);
    } else {
      result = await NetworkRepo.getDataList(url: '/feed/digestList', page: nextPage, lastItem: lastItem);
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
          // Top Bar with Serifs & Tab Filter
          Container(
            padding: const EdgeInsets.fromLTRB(28, 20, 28, 0),
            decoration: const BoxDecoration(
              color: AppColors.background,
              border: Border(bottom: BorderSide(color: AppColors.border, width: 1.0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '社区动态',
                          style: AppTypography.sectionHeading(
                            fontSize: 26,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '发现前沿科技与优质数码创作者的精选内容',
                          style: AppTypography.small(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        EmberButton(
                          text: '刷新动态',
                          icon: const Icon(Icons.refresh_rounded, size: 16),
                          variant: EmberButtonVariant.secondary,
                          size: EmberButtonSize.small,
                          onPressed: () => _loadFeeds(_tabController.index),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Horizontal Tabs (Underline style)
                TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  dividerColor: Colors.transparent,
                  indicatorColor: AppColors.primary,
                  indicatorWeight: 2.0,
                  labelColor: AppColors.primary,
                  unselectedLabelColor: AppColors.neutral,
                  labelStyle: AppTypography.body(fontSize: 14, fontWeight: FontWeight.w600),
                  unselectedLabelStyle: AppTypography.body(fontSize: 14, fontWeight: FontWeight.w400),
                  tabs: _tabs.map((tab) => Tab(text: tab)).toList(),
                ),
              ],
            ),
          ),

          // Main Feed List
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
                          '暂无动态数据',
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
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                  itemCount: _tabFeeds[index].length + 1,
                  itemBuilder: (context, itemIdx) {
                    if (itemIdx == _tabFeeds[index].length) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Center(
                          child: Text(
                            '— 已加载全部精彩内容 —',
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
