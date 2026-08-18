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
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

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
    _loadDetail();
    _loadReplies();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _loadDetail() async {
    final detail = await NetworkRepo.getFeedDetail(_feed.id);
    if (detail != null && mounted) {
      setState(() {
        if (detail.messageTitle?.isNotEmpty == true) _feed = _feedWith(_feed, messageTitle: detail.messageTitle);
        if (detail.message?.isNotEmpty == true) _feed = _feedWith(_feed, message: detail.message);
        if (detail.picArr.isNotEmpty) _feed = _feedWith(_feed, picArr: detail.picArr);
      });
    }
  }

  FeedItem _feedWith(FeedItem base, {String? messageTitle, String? message, List<String>? picArr}) {
    return FeedItem(
      id: base.id,
      fid: base.fid,
      entityType: base.entityType,
      feedType: base.feedType,
      feedTypeName: base.feedTypeName,
      messageTitle: messageTitle ?? base.messageTitle,
      message: message ?? base.message,
      messageHtml: base.messageHtml,
      username: base.username,
      userAvatar: base.userAvatar,
      uid: base.uid,
      deviceTitle: base.deviceTitle,
      dateline: base.dateline,
      likenum: base.likenum,
      replynum: base.replynum,
      sharenum: base.sharenum,
      favnum: base.favnum,
      picArr: picArr ?? base.picArr,
      userTags: base.userTags,
      infoHtml: base.infoHtml,
      title: base.title,
      dyhName: base.dyhName,
      sourceId: base.sourceId,
      shareUrl: base.shareUrl,
      ttitle: base.ttitle,
      ttpic: base.ttpic,
      tgurl: base.tgurl,
      tsubtitle: base.tsubtitle,
      extraTitle: base.extraTitle,
      extraPic: base.extraPic,
      extraUrl: base.extraUrl,
      tags: base.tags,
    );
  }

  Future<void> _loadReplies() async {
    setState(() => _isLoadingReplies = true);
    final replies = await NetworkRepo.getFeedReplies(id: _feed.fid ?? _feed.id);
    if (mounted) {
      setState(() {
        _replies = replies;
        _isLoadingReplies = false;
      });
    }
  }

  void _publishComment() {
    final text = _commentController.text.trim();
    if (text.isEmpty) {
      SmartDialog.showToast('请输入内容');
      return;
    }
    SmartDialog.showToast('桌面客户端暂不支持发布评论');
    _commentController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Top Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: const BoxDecoration(
              color: AppColors.surface,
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
                  const SizedBox(width: 4),
                ],
                Text(
                  '动态详情',
                  style: AppTypography.sectionHeading(fontSize: 17),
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

          // Scrollable content
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              children: [
                // Author & meta
                Row(
                  children: [
                    EmberAvatar(
                      url: _feed.userAvatar,
                      fallbackText: _feed.username,
                      size: 44,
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
                                  _feed.username ?? '酷友',
                                  style: AppTypography.subhead(fontSize: 16, fontWeight: FontWeight.w600),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (_feed.dyhName != null && _feed.dyhName!.isNotEmpty) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryLight,
                                    borderRadius: AppDecorations.radiusSm,
                                  ),
                                  child: Text(
                                    _feed.dyhName!,
                                    style: TextStyle(fontSize: 10, color: AppColors.primary),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${FeedItem.formatDateline(_feed.dateline)} · 来自 ${_feed.deviceTitle?.isNotEmpty == true ? _feed.deviceTitle : 'Coolapk'}',
                            style: AppTypography.caption(fontSize: 12.5),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                if (_feed.messageTitle != null && _feed.messageTitle!.isNotEmpty) ...[
                  Text(
                    _feed.messageTitle!,
                    style: AppTypography.headline(fontSize: 22),
                  ),
                  const SizedBox(height: 10),
                ],

                if (_feed.message != null && _feed.message!.isNotEmpty) ...[
                  Text(
                    _feed.message!,
                    style: AppTypography.body(fontSize: 15, color: AppColors.textPrimary, height: 1.6),
                  ),
                  const SizedBox(height: 14),
                ],

                if (_feed.picArr.isNotEmpty) ...[
                  ..._feed.picArr.map((pic) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: AppDecorations.radiusMd,
                        border: Border.all(color: AppColors.borderSubtle, width: 1),
                      ),
                      child: ClipRRect(
                        borderRadius: AppDecorations.radiusSm,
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
                  const SizedBox(height: 8),
                ],

                const Divider(height: 28, color: AppColors.borderSubtle),

                // Replies section header
                Row(
                  children: [
                    Text(
                      '全部回复 (${_replies.length})',
                      style: AppTypography.subhead(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        const Icon(Icons.thumb_up_alt_outlined, size: 14, color: AppColors.neutral),
                        const SizedBox(width: 4),
                        Text('${_feed.likenum ?? 0}', style: AppTypography.caption(fontSize: 12)),
                        const SizedBox(width: 14),
                        const Icon(Icons.chat_bubble_outline_rounded, size: 14, color: AppColors.neutral),
                        const SizedBox(width: 4),
                        Text('${_feed.replynum ?? 0}', style: AppTypography.caption(fontSize: 12)),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 12),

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
                      child: Text('暂无回复，来发表第一条观点吧', style: AppTypography.body(color: AppColors.neutral)),
                    ),
                  ),
                ] else ...[
                  ..._replies.map((reply) => _buildReplyTile(reply)),
                ],
              ],
            ),
          ),

          // Bottom reply input
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border, width: 1.0)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceRaised,
                      borderRadius: AppDecorations.radiusFull,
                    ),
                    child: TextField(
                      controller: _commentController,
                      style: AppTypography.body(fontSize: 14),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: '友善评论，理性发言...',
                        hintStyle: TextStyle(color: AppColors.neutral, fontSize: 13),
                        isCollapsed: true,
                      ),
                      onSubmitted: (_) => _publishComment(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                EmberButton(
                  text: '发送',
                  size: EmberButtonSize.small,
                  onPressed: _publishComment,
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
      padding: const EdgeInsets.all(12),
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
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reply.username ?? '酷友',
                      style: AppTypography.body(fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    if (reply.dateline != null)
                      Text(
                        FeedItem.formatDateline(reply.dateline),
                        style: AppTypography.caption(fontSize: 11),
                      ),
                  ],
                ),
              ),
              if (reply.likenum != null && reply.likenum.toString() != '0') ...[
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

          if (reply.pic != null && reply.pic!.isNotEmpty) ...[
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: AppDecorations.radiusMd,
              child: CachedNetworkImage(
                imageUrl: reply.pic!,
                height: 120,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => Container(
                  height: 120,
                  width: 120,
                  color: AppColors.surfaceRaised,
                ),
              ),
            ),
          ],

          if (reply.replyRows.isNotEmpty) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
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
                            text: '${sub.rusername?.isNotEmpty == true ? sub.rusername : sub.username}: ',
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