import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

class SwipeActionButtonsWidget extends StatelessWidget {
  final VoidCallback onRewind;
  final VoidCallback onNope;
  final VoidCallback onSuperLike;
  final VoidCallback onLike;
  final VoidCallback onBoost;
  final bool canRewind;

  const SwipeActionButtonsWidget({
    super.key,
    required this.onRewind,
    required this.onNope,
    required this.onSuperLike,
    required this.onLike,
    required this.onBoost,
    required this.canRewind,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _ActionButton(
            icon: Icons.replay_rounded,
            color: const Color(0xFFF39C12),
            size: 44,
            iconSize: 20,
            onTap: canRewind ? onRewind : null,
            opacity: canRewind ? 1.0 : 0.3,
          ),
          _ActionButton(
            icon: Icons.close_rounded,
            color: const Color(0xFFE74C3C),
            size: 60,
            iconSize: 28,
            onTap: onNope,
          ),
          _ActionButton(
            icon: Icons.star_rounded,
            color: const Color(0xFF00B4DB),
            size: 48,
            iconSize: 22,
            onTap: onSuperLike,
          ),
          _ActionButton(
            icon: Icons.favorite_rounded,
            color: const Color(0xFFE8357A),
            size: 60,
            iconSize: 28,
            onTap: onLike,
            hasGlow: true,
          ),
          _ActionButton(
            icon: Icons.bolt_rounded,
            color: const Color(0xFF9B59B6),
            size: 44,
            iconSize: 20,
            onTap: onBoost,
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatefulWidget {
  final IconData icon;
  final Color color;
  final double size;
  final double iconSize;
  final VoidCallback? onTap;
  final bool hasGlow;
  final double opacity;

  const _ActionButton({
    required this.icon,
    required this.color,
    required this.size,
    required this.iconSize,
    this.onTap,
    this.hasGlow = false,
    this.opacity = 1.0,
  });

  @override
  State<_ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<_ActionButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.88,
    ).animate(CurvedAnimation(parent: _scaleController, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: widget.opacity,
      child: GestureDetector(
        onTapDown: widget.onTap != null
            ? (_) => _scaleController.forward()
            : null,
        onTapUp: widget.onTap != null
            ? (_) {
                _scaleController.reverse();
                widget.onTap?.call();
              }
            : null,
        onTapCancel: () => _scaleController.reverse(),
        child: AnimatedBuilder(
          animation: _scaleAnimation,
          builder: (context, child) {
            return Transform.scale(scale: _scaleAnimation.value, child: child);
          },
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: AppTheme.surface,
              shape: BoxShape.circle,
              border: Border.all(color: widget.color.withAlpha(77), width: 1.5),
              boxShadow: widget.hasGlow
                  ? [
                      BoxShadow(
                        color: widget.color.withAlpha(77),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : [
                      BoxShadow(
                        color: Colors.black.withAlpha(51),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
            ),
            child: Icon(
              widget.icon,
              size: widget.iconSize,
              color: widget.color,
            ),
          ),
        ),
      ),
    );
  }
}
