import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../../theme/app_decorations.dart';
import '../../components/avatar/ember_avatar.dart';
import '../../logic/models/feed_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

class FeedCard extends StatefulWidget {
  final FeedItem feed;
  final VoidCallback? onTap;
  final Function(String imageUrl, int index)? onImageTap;

  const FeedCard({
    super.key,
    required this.feed,
    this.onTap,
    this.onImageTap,
  });

  @override
  State<FeedCard> createState() => _FeedCardState();
}

class _FeedCardState extends State<FeedCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final feed = widget.feed;
    return MouseRegion(
      cursor: widget.onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppDecorations.radiusLg,
            border: Border.all(
              color: _isHovered ? AppColors.border : AppColors.borderSubtle,
              width: 1.0,
            ),
            boxShadow: _isHovered
                ? const [
                    BoxShadow(
                      color: Color.fromRGBO(0, 0, 0, 0.06),
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    )
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(feed),
              if (feed.messageTitle != null && feed.messageTitle!.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  feed.messageTitle!,
                  style: AppTypography.subhead(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
              if (feed.message != null && feed.message!.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  feed.message!,
                  style: AppTypography.body(
                    fontSize: 14.5,
                    color: AppColors.textPrimary,
                    height: 1.55,
                  ),
                  maxLines: 6,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              if (feed.ttitle != null && feed.ttitle!.isNotEmpty) ...[
                const SizedBox(height: 8),
                _buildLinkCard(feed),
              ],
              if (feed.picArr.isNotEmpty) ...[
                const SizedBox(height: 10),
                _buildImageGrid(feed.picArr),
              ],
              const SizedBox(height: 8),
              _buildFooter(feed),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(FeedItem feed) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        EmberAvatar(
          url: feed.userAvatar,
          fallbackText: feed.username,
          size: 38,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      feed.username ?? '酷友',
                      style: AppTypography.subhead(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (feed.dyhName != null && feed.dyhName!.isNotEmpty) ...[
                    const SizedBox(width: 6),
                    _tinyTag(feed.dyhName!, color: AppColors.primary),
                  ],
                  if (feed.userTags != null && feed.userTags!.isNotEmpty) ...[
                    const SizedBox(width: 6),
                    _tinyTag(feed.userTags!),
                  ],
                ],
              ),
              const SizedBox(height: 3),
              Row(
                children: [
                  if (feed.dateline != null)
                    Text(
                      FeedItem.formatDateline(feed.dateline),
                      style: AppTypography.caption(fontSize: 12),
                    ),
                  if (feed.deviceTitle != null && feed.deviceTitle!.isNotEmpty) ...[
                    Text(
                      ' · 来自 ${feed.deviceTitle}',
                      style: AppTypography.caption(fontSize: 12),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        if (feed.feedTypeName != null && feed.feedTypeName!.isNotEmpty &&
            feed.feedTypeName != '动态' && feed.feedTypeName != '文章')
          _tinyTag(feed.feedTypeName!, color: AppColors.accent),
      ],
    );
  }

  Widget _tinyTag(String text, {Color color = AppColors.neutral}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: AppDecorations.radiusSm,
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildLinkCard(FeedItem feed) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surfaceRaised,
        borderRadius: AppDecorations.radiusMd,
      ),
      child: Row(
        children: [
          if (feed.ttpic != null && feed.ttpic!.isNotEmpty) ...[
            ClipRRect(
              borderRadius: AppDecorations.radiusSm,
              child: CachedNetworkImage(
                imageUrl: feed.ttpic!,
                width: 44,
                height: 44,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => Container(
                  width: 44,
                  height: 44,
                  color: AppColors.border,
                ),
              ),
            ),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Text(
              feed.ttitle ?? '',
              style: AppTypography.small(
                fontSize: 13,
                color: AppColors.textSecondary,
                height: 1.3,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.neutralLight),
        ],
      ),
    );
  }

  Widget _buildFooter(FeedItem feed) {
    return Row(
      children: [
        _buildAction(Icons.thumb_up_alt_outlined, feed.likenum),
        const SizedBox(width: 28),
        _buildAction(Icons.chat_bubble_outline_rounded, feed.replynum),
        const SizedBox(width: 28),
        if ((feed.sharenum ?? 0).toString() != '0')
          _buildAction(Icons.share_outlined, feed.sharenum),
        if ((feed.favnum ?? 0).toString() != '0') ...[
          const SizedBox(width: 28),
          _buildAction(Icons.star_outline_rounded, feed.favnum),
        ],
        const Spacer(),
        const Icon(Icons.more_horiz_rounded, size: 16, color: AppColors.neutralLight),
      ],
    );
  }

  Widget _buildAction(IconData icon, dynamic count) {
    final countStr = (count == null || count == 0 || count == '0') ? '' : count.toString();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: AppColors.neutral),
        if (countStr.isNotEmpty) ...[
          const SizedBox(width: 4),
          Text(
            countStr,
            style: AppTypography.caption(
              fontSize: 12,
              color: AppColors.neutral,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildImageGrid(List<String> pics) {
    if (pics.length == 1) {
      return ClipRRect(
        borderRadius: AppDecorations.radiusMd,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 260, maxWidth: 420),
          child: CachedNetworkImage(
            imageUrl: pics[0],
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              height: 180,
              color: AppColors.surfaceRaised,
            ),
            errorWidget: (context, url, err) => Container(
              height: 180,
              color: AppColors.surfaceRaised,
              child: const Icon(Icons.broken_image, color: AppColors.neutral),
            ),
          ),
        ),
      );
    }

    final displayCount = pics.length > 9 ? 9 : pics.length;
    int crossAxisCount = displayCount == 4 ? 2 : (displayCount >= 3 ? 3 : 2);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
        childAspectRatio: 1.0,
      ),
      itemCount: displayCount,
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: AppDecorations.radiusSm,
          child: CachedNetworkImage(
            imageUrl: pics[index],
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(color: AppColors.surfaceRaised),
            errorWidget: (context, url, err) => Container(
              color: AppColors.surfaceRaised,
              child: const Icon(Icons.broken_image, size: 20, color: AppColors.neutral),
            ),
          ),
        );
      },
    );
  }
}