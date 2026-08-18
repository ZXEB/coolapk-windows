import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_decorations.dart';

class EmberCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final bool isSelected;
  final Color? leftStripeColor;
  final Color backgroundColor;

  const EmberCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.isSelected = false,
    this.leftStripeColor,
    this.backgroundColor = AppColors.surface,
  });

  @override
  State<EmberCard> createState() => _EmberCardState();
}

class _EmberCardState extends State<EmberCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    Widget cardBody = AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      transform: _isHovered && widget.onTap != null
          ? Matrix4.translationValues(0, -2, 0)
          : Matrix4.identity(),
      padding: widget.padding ?? const EdgeInsets.all(AppDecorations.s16),
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: AppDecorations.radiusLg,
        border: Border.all(
          color: widget.isSelected ? AppColors.primary : AppColors.border,
          width: widget.isSelected ? 1.5 : 1.0,
        ),
        boxShadow: _isHovered && widget.onTap != null
            ? const [
                BoxShadow(
                  color: Color.fromRGBO(28, 25, 23, 0.06),
                  blurRadius: 16,
                  offset: Offset(0, 4),
                )
              ]
            : null,
      ),
      child: widget.child,
    );

    if (widget.leftStripeColor != null || widget.isSelected) {
      final stripeColor = widget.isSelected ? AppColors.primary : widget.leftStripeColor!;
      cardBody = ClipRRect(
        borderRadius: AppDecorations.radiusLg,
        child: Stack(
          children: [
            cardBody,
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: widget.isSelected ? 3 : 4,
              child: Container(color: stripeColor),
            ),
          ],
        ),
      );
    }

    if (widget.onTap == null) {
      return cardBody;
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: cardBody,
      ),
    );
  }
}
