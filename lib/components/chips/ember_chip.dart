import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../../theme/app_decorations.dart';

enum EmberChipVariant { category, active, accent, priority }

class EmberChip extends StatelessWidget {
  final String label;
  final Widget? icon;
  final EmberChipVariant variant;
  final VoidCallback? onTap;

  const EmberChip({
    super.key,
    required this.label,
    this.icon,
    this.variant = EmberChipVariant.category,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color textColor;
    Border? border;

    switch (variant) {
      case EmberChipVariant.category:
        bg = AppColors.surfaceRaised;
        textColor = AppColors.textSecondary;
        break;
      case EmberChipVariant.active:
        bg = AppColors.primary;
        textColor = Colors.white;
        break;
      case EmberChipVariant.accent:
        bg = AppColors.accentLight;
        textColor = const Color(0xFFB45309);
        border = Border.all(color: AppColors.accent.withValues(alpha: 0.3));
        break;
      case EmberChipVariant.priority:
        bg = const Color(0xFFFEE2E2);
        textColor = AppColors.error;
        break;
    }

    Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          IconTheme(
            data: IconThemeData(color: textColor, size: 14),
            child: icon!,
          ),
          const SizedBox(width: 4),
        ],
        Text(
          label,
          style: AppTypography.caption(
            fontSize: 12,
            color: textColor,
          ).copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );

    Widget chip = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppDecorations.radiusFull,
        border: border,
      ),
      child: content,
    );

    if (onTap != null) {
      return MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: chip,
        ),
      );
    }
    return chip;
  }
}
