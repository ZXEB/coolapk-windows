import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../../theme/app_decorations.dart';
import '../../components/avatar/ember_avatar.dart';
import '../../components/chips/ember_chip.dart';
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
    return MouseRegion(
      cursor: widget.onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          margin: const EdgeInsets.only(bottom: AppDecorations.s16),
          padding: const EdgeInsets.all(AppDecorations.s16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppDecorations.radiusLg,
            border: Border.all(
              color: _isHovered ? AppColors.primary.withValues(alpha: 0.5) : AppColors.border,
              width: 1.0,
            ),
            boxShadow: _isHovered
                ? const [
                    BoxShadow(
                      color: Color.fromRGBO(28, 25, 23, 0.06),
                      blurRadius: 16,
                      offset: Offset(0, 4),
                    )
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Avatar, Name, Metadata
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  EmberAvatar(
                    url: widget.feed.userAvatar,
                    fallbackText: widget.feed.username,
                    size: 38,
                  ),
                  const SizedBox(width: AppDecorations.s12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                widget.feed.username ?? '酷友',
                                style: AppTypography.subhead(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (widget.feed.userTags != null && widget.feed.userTags!.isNotEmpty) ...[
                              const SizedBox(width: 6),
                              EmberChip(
                                label: widget.feed.userTags!,
                                variant: EmberChipVariant.accent,
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            if (widget.feed.dateline != null) ...[
                              Text(
                                _formatDateline(widget.feed.dateline),
                                style: AppTypography.caption(
                                  fontSize: 12,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ],
                            if (widget.feed.deviceTitle != null &&
                                widget.feed.deviceTitle!.isNotEmpty) ...[
                              Text(
                                ' · 来自 ${widget.feed.deviceTitle}',
                                style: AppTypography.caption(
                                  fontSize: 12,
                                  color: AppColors.textMuted,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppDecorations.s12),

              // Title (if any)
              if (widget.feed.messageTitle != null && widget.feed.messageTitle!.isNotEmpty) ...[
                Text(
                  widget.feed.messageTitle!,
                  style: AppTypography.sectionHeading(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
              ],

              // Message Body
              if (widget.feed.message != null && widget.feed.message!.isNotEmpty) ...[
                Text(
                  widget.feed.message!,
                  style: AppTypography.body(
                    fontSize: 14,
                    color: AppColors.textPrimary,
                    height: 1.5,
                  ),
                  maxLines: 5,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppDecorations.s12),
              ],

              // Images Grid
              if (widget.feed.picArr.isNotEmpty) ...[
                _buildImageGrid(widget.feed.picArr),
                const SizedBox(height: AppDecorations.s12),
              ],

              // Footer Actions: Likes, Comments, Shares
              Row(
                children: [
                  _buildActionButton(
                    icon: Icons.thumb_up_alt_outlined,
                    count: widget.feed.likenum,
                  ),
                  const SizedBox(width: AppDecorations.s24),
                  _buildActionButton(
                    icon: Icons.chat_bubble_outline_rounded,
                    count: widget.feed.replynum,
                  ),
                  const SizedBox(width: AppDecorations.s24),
                  _buildActionButton(
                    icon: Icons.share_outlined,
                    count: widget.feed.sharenum,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({required IconData icon, dynamic count}) {
    final countStr = (count == null || count == 0 || count == '0') ? '' : count.toString();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.neutral),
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
          constraints: const BoxConstraints(maxHeight: 280, maxWidth: 400),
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
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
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

  String _formatDateline(dynamic dateline) {
    if (dateline == null) return '';
    try {
      int timestamp = 0;
      if (dateline is int) {
        timestamp = dateline;
      } else if (dateline is String) {
        timestamp = int.tryParse(dateline) ?? 0;
      }
      if (timestamp == 0) return dateline.toString();

      final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final diff = now - timestamp;

      if (diff < 60) return '刚刚';
      if (diff < 3600) return '${diff ~/ 60}分钟前';
      if (diff < 86400) return '${diff ~/ 3600}小时前';
      if (diff < 86400 * 30) return '${diff ~/ 86400}天前';

      final date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
      return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    } catch (_) {
      return '';
    }
  }
}
