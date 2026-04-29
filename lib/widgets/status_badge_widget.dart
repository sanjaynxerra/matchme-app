import 'package:flutter/material.dart';

enum BadgeType { match, premium, verified, online, superLike, boost, new_ }

class StatusBadgeWidget extends StatelessWidget {
  final BadgeType type;
  final String? label;
  final double fontSize;

  const StatusBadgeWidget({
    super.key,
    required this.type,
    this.label,
    this.fontSize = 11,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        gradient: _gradient,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: _borderColor, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_icon != null) ...[
            Icon(_icon, size: fontSize + 1, color: _textColor),
            const SizedBox(width: 3),
          ],
          Text(
            label ?? _defaultLabel,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: _textColor,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  LinearGradient? get _gradient {
    switch (type) {
      case BadgeType.match:
        return const LinearGradient(
          colors: [Color(0xFFE8357A), Color(0xFFFF6B35)],
        );
      case BadgeType.premium:
        return const LinearGradient(
          colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
        );
      case BadgeType.superLike:
        return const LinearGradient(
          colors: [Color(0xFF00B4DB), Color(0xFF0083B0)],
        );
      case BadgeType.boost:
        return const LinearGradient(
          colors: [Color(0xFF9B59B6), Color(0xFF6C3483)],
        );
      case BadgeType.verified:
        return const LinearGradient(
          colors: [Color(0xFF2ECC71), Color(0xFF27AE60)],
        );
      default:
        return null;
    }
  }

  Color get _borderColor {
    switch (type) {
      case BadgeType.online:
        return const Color(0xFF2ECC71);
      case BadgeType.new_:
        return const Color(0xFFE8357A);
      default:
        return Colors.transparent;
    }
  }

  Color get _textColor {
    switch (type) {
      case BadgeType.online:
        return const Color(0xFF2ECC71);
      case BadgeType.new_:
        return const Color(0xFFE8357A);
      default:
        return Colors.white;
    }
  }

  IconData? get _icon {
    switch (type) {
      case BadgeType.verified:
        return Icons.verified_rounded;
      case BadgeType.premium:
        return Icons.workspace_premium_rounded;
      case BadgeType.superLike:
        return Icons.star_rounded;
      case BadgeType.boost:
        return Icons.bolt_rounded;
      case BadgeType.online:
        return Icons.circle;
      default:
        return null;
    }
  }

  String get _defaultLabel {
    switch (type) {
      case BadgeType.match:
        return 'Match';
      case BadgeType.premium:
        return 'Gold';
      case BadgeType.verified:
        return 'Verified';
      case BadgeType.online:
        return 'Online';
      case BadgeType.superLike:
        return 'Super Like';
      case BadgeType.boost:
        return 'Boosted';
      case BadgeType.new_:
        return 'New';
    }
  }
}
