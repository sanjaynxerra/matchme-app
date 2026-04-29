import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class SocialLoginWidget extends StatelessWidget {
  final void Function(String provider) onSocialLogin;
  final bool isLoading;

  const SocialLoginWidget({
    super.key,
    required this.onSocialLogin,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildSocialButton(
          label: 'Continue with Google',
          iconWidget: _googleIcon(),
          onTap: () => onSocialLogin('google'),
        ),
        const SizedBox(height: 12),
        _buildSocialButton(
          label: 'Continue with Apple',
          iconWidget: const Icon(
            Icons.apple_rounded,
            size: 22,
            color: Colors.white,
          ),
          onTap: () => onSocialLogin('apple'),
        ),
        const SizedBox(height: 12),
        _buildSocialButton(
          label: 'Continue with Phone',
          iconWidget: const Icon(
            Icons.phone_iphone_rounded,
            size: 20,
            color: Colors.white,
          ),
          onTap: () => onSocialLogin('phone'),
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required String label,
    required Widget iconWidget,
    required VoidCallback onTap,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: isLoading ? null : onTap,
            splashColor: Colors.white.withAlpha(15),
            highlightColor: Colors.white.withAlpha(10),
            child: Container(
              height: 52,
              decoration: BoxDecoration(
                color: AppTheme.glassOverlay,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.glassBorder, width: 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  iconWidget,
                  const SizedBox(width: 10),
                  Text(
                    label,
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _googleIcon() {
    return SizedBox(
      width: 22,
      height: 22,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Center(
              child: Text(
                'G',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF4285F4),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
