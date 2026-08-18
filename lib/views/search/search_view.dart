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

  static const String _typeFeed = 'feed';
  static const String _typeApp = 'app';
  static const String _typeUser = 'user';
  static const String _typeTopic = 'topic';
  static const String _typeDyh = 'dyh';

  String _selectedType = _typeFeed;

  final List<String> _hotKeywords = [
    '小米手机',
    'iPhone',
    '国产系统',
    '数码评测',
    '装机配置',
    '拍照',
    '酷安',
  ];

  void _search(String query) async {
    if (query.trim().isEmpty) return;
    setState(() => _isLoading = true);
    final feeds = await NetworkRepo.search(keyword: query.trim(), type: _selectedType, page: 1);
    if (mounted) {
      setState(() {
        _results = feeds;
        _isLoading = false;
      });
    }
  }

  void _switchType(String type) {
    if (_selectedType == type) return;
    setState(() => _selectedType = type);
    if (_controller.text.trim().isNotEmpty) {
      _search(_controller.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Search header
          Container(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 14),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(bottom: BorderSide(color: AppColors.border, width: 1.0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '搜索',
                  style: AppTypography.sectionHeading(fontSize: 20),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: EmberInput(
                        controller: _controller,
                        placeholder: '搜索动态、应用、用户、话题...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        onSubmitted: _search,
                      ),
                    ),
                    const SizedBox(width: 10),
                    EmberButton(
                      text: '搜索',
                      size: EmberButtonSize.medium,
                      onPressed: () => _search(_controller.text),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildTypeChip('动态', _typeFeed),
                    const SizedBox(width: 8),
                    _buildTypeChip('应用', _typeApp),
                    const SizedBox(width: 8),
                    _buildTypeChip('用户', _typeUser),
                    const SizedBox(width: 8),
                    _buildTypeChip('话题', _typeTopic),
                    const SizedBox(width: 8),
                    _buildTypeChip('看看号', _typeDyh),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Text(
                      '热门:',
                      style: AppTypography.caption(fontSize: 12),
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

          // Results
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator(color: AppColors.primary, strokeWidth: 2))
                : _results.isEmpty
                    ? _buildEmpty()
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                        itemCount: _results.length,
                        itemBuilder: (context, index) {
                          final feed = _results[index];
                          if (_selectedType == _typeUser || _selectedType == _typeTopic || _selectedType == _typeDyh) {
                            return _buildEntityResult(feed);
                          }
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

  Widget _buildTypeChip(String label, String type) {
    final selected = _selectedType == type;
    return GestureDetector(
      onTap: () => _switchType(type),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surfaceRaised,
          borderRadius: AppDecorations.radiusFull,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: selected ? Colors.white : AppColors.textSecondary,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off_rounded, size: 48, color: AppColors.neutral),
          const SizedBox(height: 12),
          Text(
            '输入关键词，探索酷安世界',
            style: AppTypography.body(color: AppColors.neutral),
          ),
        ],
      ),
    );
  }

  Widget _buildEntityResult(FeedItem item) {
    IconData icon = Icons.person_outline;
    switch (_selectedType) {
      case _typeTopic:
        icon = Icons.tag;
        break;
      case _typeDyh:
        icon = Icons.campaign_outlined;
        break;
      default:
        break;
    }
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppDecorations.radiusLg,
        border: Border.all(color: AppColors.borderSubtle, width: 1),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title ?? item.username ?? '未知',
                  style: AppTypography.subhead(fontSize: 15, fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (item.message != null && item.message!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    item.message!,
                    style: AppTypography.caption(fontSize: 12.5),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: AppColors.neutralLight),
        ],
      ),
    );
  }
}