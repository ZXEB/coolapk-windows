import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../../theme/app_decorations.dart';
import '../../components/buttons/ember_button.dart';
import '../../components/inputs/ember_input.dart';
import '../../components/chips/ember_chip.dart';
import '../../components/cards/feed_card.dart';
import '../../logic/models/feed_model.dart';
import '../../logic/network/network_repo.dart';

class SearchView extends StatefulWidget {
  final Function(FeedItem feed)? onFeedSelected;

  const SearchView({super.key, this.onFeedSelected});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController _controller = TextEditingController();
  List<FeedItem> _results = [];
  bool _isLoading = false;
  String _selectedType = 'feed';

  final List<String> _hotKeywords = [
    '小米15',
    'iPhone 16',
    'Windows 11',
    'Flutter',
    'HyperOS 2',
    '骁龙 8 至尊版',
    '显卡',
    '酷安',
  ];

  void _search(String query) async {
    if (query.trim().isEmpty) return;
    setState(() => _isLoading = true);
    final feeds = await NetworkRepo.search(keyword: query.trim(), type: _selectedType);
    if (mounted) {
      setState(() {
        _results = feeds;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Search Header
          Container(
            padding: const EdgeInsets.fromLTRB(28, 24, 28, 20),
            decoration: const BoxDecoration(
              color: AppColors.background,
              border: Border(bottom: BorderSide(color: AppColors.border, width: 1.0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '探索与发现',
                  style: AppTypography.sectionHeading(fontSize: 26),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: EmberInput(
                        controller: _controller,
                        placeholder: '输入关键词搜索动态、数码机型、讨论...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        onSubmitted: _search,
                      ),
                    ),
                    const SizedBox(width: 12),
                    EmberButton(
                      text: '搜索',
                      size: EmberButtonSize.medium,
                      onPressed: () => _search(_controller.text),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Hot tags
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Text(
                      '热门探索:',
                      style: AppTypography.caption(fontSize: 12, color: AppColors.neutral),
                    ),
                    ..._hotKeywords.map((kw) {
                      return EmberChip(
                        label: kw,
                        variant: EmberChipVariant.category,
                        onTap: () {
                          _controller.text = kw;
                          _search(kw);
                        },
                      );
                    }),
                  ],
                ),
              ],
            ),
          ),

          // Search Results
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator(color: AppColors.primary, strokeWidth: 2))
                : _results.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.search_off_rounded, size: 48, color: AppColors.neutral),
                            const SizedBox(height: 12),
                            Text(
                              '输入关键词探索酷安精彩世界',
                              style: AppTypography.body(color: AppColors.neutral),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                        itemCount: _results.length,
                        itemBuilder: (context, index) {
                          final feed = _results[index];
                          return FeedCard(
                            feed: feed,
                            onTap: () {
                              if (widget.onFeedSelected != null) {
                                widget.onFeedSelected!(feed);
                              }
                            },
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
