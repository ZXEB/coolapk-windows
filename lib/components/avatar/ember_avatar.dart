import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_decorations.dart';

class EmberAvatar extends StatelessWidget {
  final String? url;
  final double size;
  final String? fallbackText;
  final VoidCallback? onTap;

  const EmberAvatar({
    super.key,
    this.url,
    this.size = 32.0,
    this.fallbackText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Widget avatarChild;

    if (url != null && url!.isNotEmpty) {
      avatarChild = CachedNetworkImage(
        imageUrl: url!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          color: AppColors.surfaceRaised,
          child: const Center(
            child: SizedBox(
              width: 12,
              height: 12,
              child: CircularProgressIndicator(
                strokeWidth: 1.5,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
        errorWidget: (context, url, error) => _buildFallback(),
      );
    } else {
      avatarChild = _buildFallback();
    }

    Widget avatar = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: AppDecorations.radiusFull,
        border: Border.all(color: AppColors.surface, width: 2.0),
      ),
      child: ClipRRect(
        borderRadius: AppDecorations.radiusFull,
        child: avatarChild,
      ),
    );

    if (onTap != null) {
      return MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: avatar,
        ),
      );
    }
    return avatar;
  }

  Widget _buildFallback() {
    String initial = '酷';
    if (fallbackText != null && fallbackText!.isNotEmpty) {
      initial = fallbackText!.substring(0, 1).toUpperCase();
    }
    return Container(
      color: AppColors.accentLight,
      child: Center(
        child: Text(
          initial,
          style: TextStyle(
            color: const Color(0xFFB45309),
            fontWeight: FontWeight.bold,
            fontSize: size * 0.45,
          ),
        ),
      ),
    );
  }
}
