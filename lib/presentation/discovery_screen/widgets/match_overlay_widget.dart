import 'dart:ui';

import 'package:google_fonts/google_fonts.dart';

import '../../../core/app_export.dart';

class MatchOverlayWidget extends StatelessWidget {
  final Map<String, dynamic> profile;
  final Animation<double> animation;
  final VoidCallback onKeepSwiping;
  final VoidCallback onSendMessage;

  const MatchOverlayWidget({
    super.key,
    required this.profile,
    required this.animation,
    required this.onKeepSwiping,
    required this.onSendMessage,
  });

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
      child: Container(
        color: Colors.black.withAlpha(191),
        child: ScaleTransition(
          scale: animation,
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Match title
                    ShaderMask(
                      shaderCallback: (bounds) =>
                          AppTheme.primaryGradient.createShader(bounds),
                      child: Text(
                        "It's a Match! 💕",
                        style: GoogleFonts.outfit(
                          fontSize: 38,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'You and ${profile['name']} liked each other',
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        color: AppTheme.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),
                    // Avatars with hearts
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Your avatar placeholder
                        _MatchAvatar(
                          imageUrl:
                              'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?w=300',
                          semanticLabel:
                              'Your profile photo - young man with short hair smiling',
                          isYou: true,
                        ),
                        // Heart icon
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              gradient: AppTheme.primaryGradient,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.primary.withAlpha(128),
                                  blurRadius: 16,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.favorite_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ),
                        // Match avatar
                        _MatchAvatar(
                          imageUrl: profile['imageUrl'] as String,
                          semanticLabel: profile['semanticLabel'] as String,
                          isYou: false,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Compatibility score
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppTheme.primary.withAlpha(51),
                            AppTheme.secondary.withAlpha(38),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: AppTheme.primary.withAlpha(77),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        '${profile['compatibility']}% Compatibility',
                        style: GoogleFonts.outfit(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    // Send Message button
                    Container(
                      height: 54,
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primary.withAlpha(102),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: onSendMessage,
                          borderRadius: BorderRadius.circular(16),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.chat_bubble_rounded,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Send a Message',
                                  style: GoogleFonts.outfit(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Keep swiping
                    TextButton(
                      onPressed: onKeepSwiping,
                      child: Text(
                        'Keep Swiping',
                        style: GoogleFonts.outfit(
                          fontSize: 15,
                          color: AppTheme.textMuted,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MatchAvatar extends StatelessWidget {
  final String imageUrl;
  final String semanticLabel;
  final bool isYou;

  const _MatchAvatar({
    required this.imageUrl,
    required this.semanticLabel,
    required this.isYou,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppTheme.primaryGradient,
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withAlpha(77),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(2.5),
      child: ClipOval(
        child: CustomImageWidget(
          imageUrl: imageUrl,
          width: 91,
          height: 91,
          fit: BoxFit.cover,
          semanticLabel: semanticLabel,
        ),
      ),
    );
  }
}
