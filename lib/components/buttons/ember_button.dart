import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../../theme/app_decorations.dart';

enum EmberButtonVariant { primary, secondary, ghost, destructive }
enum EmberButtonSize { small, medium, large }

class EmberButton extends StatefulWidget {
  final String text;
  final Widget? icon;
  final VoidCallback? onPressed;
  final EmberButtonVariant variant;
  final EmberButtonSize size;
  final bool isFullWidth;

  const EmberButton({
    super.key,
    required this.text,
    this.icon,
    this.onPressed,
    this.variant = EmberButtonVariant.primary,
    this.size = EmberButtonSize.medium,
    this.isFullWidth = false,
  });

  @override
  State<EmberButton> createState() => _EmberButtonState();
}

class _EmberButtonState extends State<EmberButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = widget.onPressed != null;

    double height;
    EdgeInsets padding;
    double fontSize;

    switch (widget.size) {
      case EmberButtonSize.small:
        height = 32.0;
        padding = const EdgeInsets.symmetric(horizontal: 12.0);
        fontSize = 13.0;
        break;
      case EmberButtonSize.large:
        height = 48.0;
        padding = const EdgeInsets.symmetric(horizontal: 24.0);
        fontSize = 16.0;
        break;
      case EmberButtonSize.medium:
      default:
        height = 40.0;
        padding = const EdgeInsets.symmetric(horizontal: 16.0);
        fontSize = 14.0;
        break;
    }

    Color bgColor;
    Color textColor;
    Border? border;
    List<BoxShadow>? shadows;

    switch (widget.variant) {
      case EmberButtonVariant.primary:
        bgColor = _isHovered ? AppColors.primaryHover : AppColors.primary;
        textColor = Colors.white;
        border = null;
        if (_isHovered && isEnabled) {
          shadows = AppDecorations.primaryButtonGlow;
        }
        break;
      case EmberButtonVariant.secondary:
        bgColor = _isHovered ? AppColors.surfaceRaised : Colors.transparent;
        textColor = AppColors.textPrimary;
        border = Border.all(color: AppColors.border, width: 1.0);
        break;
      case EmberButtonVariant.ghost:
        bgColor = _isHovered ? AppColors.surfaceRaised : Colors.transparent;
        textColor = _isHovered ? AppColors.primary : AppColors.textSecondary;
        border = null;
        break;
      case EmberButtonVariant.destructive:
        bgColor = _isHovered ? const Color(0xFFB91C1C) : AppColors.error;
        textColor = Colors.white;
        border = null;
        break;
    }

    if (!isEnabled) {
      bgColor = AppColors.surfaceRaised;
      textColor = AppColors.neutralLight;
      border = null;
      shadows = null;
    }

    Widget content = Row(
      mainAxisSize: widget.isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.icon != null) ...[
          IconTheme(
            data: IconThemeData(color: textColor, size: fontSize + 2),
            child: widget.icon!,
          ),
          const SizedBox(width: 6.0),
        ],
        Text(
          widget.text,
          style: AppTypography.body(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
      ],
    );

    return MouseRegion(
      cursor: isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          height: height,
          padding: padding,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: AppDecorations.radiusMd,
            border: border,
            boxShadow: shadows,
          ),
          child: content,
        ),
      ),
    );
  }
}
