import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../../theme/app_decorations.dart';
import '../../components/buttons/ember_button.dart';
import '../../components/avatar/ember_avatar.dart';
import '../../components/cards/ember_card.dart';
import '../../logic/models/feed_model.dart';
import '../../logic/network/network_repo.dart';
import 'package:cached_network_image/cached_network_image.dart';

class FeedDetailView extends StatefulWidget {
  final FeedItem initialFeed;
  final VoidCallback? onBack;

  const FeedDetailView({
    super.key,
    required this.initialFeed,
    this.onBack,
  });

  @override
  State<FeedDetailView> createState() => _FeedDetailViewState();
}

class _FeedDetailViewState extends State<FeedDetailView> {
  late FeedItem _feed;
  List<ReplyItem> _replies = [];
  bool _isLoadingReplies = true;
  final TextEditingController _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _feed = widget.initialFeed;
    _loadReplies();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _loadReplies() async {
    setState(() => _isLoadingReplies = true);
    final replies = await NetworkRepo.getFeedReplies(id: _feed.id);
    if (mounted) {
      setState(() {
        _replies = replies;
        _isLoadingReplies = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Top Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: const BoxDecoration(
              color: AppColors.background,
              border: Border(bottom: BorderSide(color: AppColors.border, width: 1.0)),
            ),
            child: Row(
              children: [
                if (widget.onBack != null) ...[
                  IconButton(
                    onPressed: widget.onBack,
                    icon: const Icon(Icons.arrow_back_rounded, size: 20),
                    color: AppColors.textPrimary,
                    tooltip: '返回',
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  '动态详情',
                  style: AppTypography.sectionHeading(
                    fontSize: 20,
                    color: AppColors.textPrimary,
                  ),
                ),
                const Spacer(),
                EmberButton(
                  text: '刷新讨论',
                  icon: const Icon(Icons.refresh_rounded, size: 14),
                  size: EmberButtonSize.small,
                  variant: EmberButtonVariant.secondary,
                  onPressed: _loadReplies,
                ),
              ],
            ),
          ),

          // Scrollable Content: Main Feed + Replies
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
              children: [
                // Author & Meta
                Row(
                  children: [
                    EmberAvatar(
                      url: _feed.userAvatar,
                      fallbackText: _feed.username,
                      size: 44,
                    ),
                    const SizedBox(width: AppDecorations.s12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _feed.username ?? '酷友',
                          style: AppTypography.subhead(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${_feed.dateline ?? ''} · 来自 ${_feed.deviceTitle ?? 'Coolapk'}',
                          style: AppTypography.caption(color: AppColors.textMuted),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: AppDecorations.s16),

                // Title (if any)
                if (_feed.messageTitle != null && _feed.messageTitle!.isNotEmpty) ...[
                  Text(
                    _feed.messageTitle!,
                    style: AppTypography.headline(fontSize: 24),
                  ),
                  const SizedBox(height: AppDecorations.s12),
                ],

                // Body Message
                if (_feed.message != null && _feed.message!.isNotEmpty) ...[
                  Text(
                    _feed.message!,
                    style: AppTypography.body(fontSize: 15, height: 1.6),
                  ),
                  const SizedBox(height: AppDecorations.s16),
                ],

                // Picture Gallery
                if (_feed.picArr.isNotEmpty) ...[
                  ..._feed.picArr.map((pic) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ClipRRect(
                        borderRadius: AppDecorations.radiusMd,
                        child: CachedNetworkImage(
                          imageUrl: pic,
                          fit: BoxFit.contain,
                          placeholder: (context, url) => Container(
                            height: 200,
                            color: AppColors.surfaceRaised,
                          ),
                          errorWidget: (context, url, err) => Container(
                            height: 200,
                            color: AppColors.surfaceRaised,
                            child: const Icon(Icons.broken_image, color: AppColors.neutral),
                          ),
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: AppDecorations.s16),
                ],

                const Divider(height: 32, color: AppColors.border),

                // Replies Section Header
                Row(
                  children: [
                    Text(
                      '全部回复 (${_replies.length})',
                      style: AppTypography.subhead(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),

                const SizedBox(height: AppDecorations.s16),

                // Reply List
                if (_isLoadingReplies) ...[
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: CircularProgressIndicator(color: AppColors.primary, strokeWidth: 2),
                    ),
                  ),
                ] else if (_replies.isEmpty) ...[
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Text('暂无楼层回复，来发表第一条观点吧', style: AppTypography.body(color: AppColors.neutral)),
                    ),
                  ),
                ] else ...[
                  ..._replies.map((reply) => _buildReplyTile(reply)),
                ],
              ],
            ),
          ),

          // Bottom Reply Input Box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border, width: 1.0)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: AppDecorations.radiusMd,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: TextField(
                      controller: _commentController,
                      style: AppTypography.body(fontSize: 14),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: '写下你的想法或讨论...',
                        hintStyle: TextStyle(color: AppColors.neutral, fontSize: 13),
                        isCollapsed: true,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                EmberButton(
                  text: '发布',
                  size: EmberButtonSize.small,
                  onPressed: () {
                    if (_commentController.text.trim().isNotEmpty) {
                      _commentController.clear();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReplyTile(ReplyItem reply) {
    return EmberCard(
      padding: const EdgeInsets.all(14),
      backgroundColor: AppColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              EmberAvatar(
                url: reply.userAvatar,
                fallbackText: reply.username,
                size: 28,
              ),
              const SizedBox(width: 10),
              Text(
                reply.username ?? '酷友',
                style: AppTypography.body(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              const Spacer(),
              if (reply.likenum != null && reply.likenum > 0) ...[
                const Icon(Icons.thumb_up_alt_outlined, size: 13, color: AppColors.neutral),
                const SizedBox(width: 4),
                Text('${reply.likenum}', style: AppTypography.caption(fontSize: 11)),
              ],
            ],
          ),
          const SizedBox(height: 8),
          Text(
            reply.message ?? '',
            style: AppTypography.body(fontSize: 14, color: AppColors.textPrimary),
          ),

          // Sub replies (楼中楼)
          if (reply.replyRows.isNotEmpty) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.surfaceRaised,
                borderRadius: AppDecorations.radiusSm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: reply.replyRows.map((sub) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '${sub.username}: ',
                            style: AppTypography.body(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primary),
                          ),
                          TextSpan(
                            text: sub.message ?? '',
                            style: AppTypography.body(fontSize: 12, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
