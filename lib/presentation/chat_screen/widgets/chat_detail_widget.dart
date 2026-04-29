import 'dart:ui';

import 'package:google_fonts/google_fonts.dart';

import '../../../core/app_export.dart';

class ChatDetailWidget extends StatefulWidget {
  final Map<String, dynamic> conversation;
  final VoidCallback onBack;

  const ChatDetailWidget({
    super.key,
    required this.conversation,
    required this.onBack,
  });

  @override
  State<ChatDetailWidget> createState() => _ChatDetailWidgetState();
}

class _ChatDetailWidgetState extends State<ChatDetailWidget> {
  // TODO: Replace with Riverpod/Bloc + Supabase Realtime for production
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;
  bool _showIcebreakers = true;

  List<Map<String, dynamic>> _messages = [];

  final List<String> _icebreakers = [
    '✨ What\'s your idea of a perfect Sunday?',
    '🎵 What song describes your life right now?',
    '🌍 If you could travel anywhere tomorrow, where?',
    '☕ Coffee or tea person?',
  ];

  @override
  void initState() {
    super.initState();
    // TODO: Replace with Supabase realtime messages subscription
    _messages = List<Map<String, dynamic>>.from(
      widget.conversation['messages'] as List,
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;
    // TODO: Replace with Supabase message insert
    setState(() {
      _messages.add({
        'id': 'new_${DateTime.now().millisecondsSinceEpoch}',
        'text': text.trim(),
        'isMine': true,
        'time': _formatTime(DateTime.now()),
        'type': 'text',
      });
      _messageController.clear();
      _isTyping = false;
      _showIcebreakers = false;
    });
    _scrollToBottom();
  }

  void _sendIcebreaker(String text) {
    _sendMessage(text);
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour > 12 ? dt.hour - 12 : dt.hour;
    final m = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $period';
  }

  @override
  Widget build(BuildContext context) {
    final conv = widget.conversation;
    final isOnline = conv['isOnline'] as bool;

    return Column(
      children: [
        // Chat AppBar
        _buildChatHeader(conv, isOnline),
        // Messages
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            itemCount: _messages.length + (_showIcebreakers ? 1 : 0),
            itemBuilder: (context, index) {
              if (_showIcebreakers && index == _messages.length) {
                return _buildIcebreakers();
              }
              final msg = _messages[index];
              final isMine = msg['isMine'] as bool;
              final isVoice = msg['type'] == 'voice';
              final showAvatar =
                  !isMine &&
                  (index == 0 || (_messages[index - 1]['isMine'] as bool));

              return _MessageBubble(
                message: msg,
                isMine: isMine,
                isVoice: isVoice,
                showAvatar: showAvatar,
                avatarUrl: conv['imageUrl'] as String,
                avatarSemanticLabel: conv['semanticLabel'] as String,
                animationDelay: Duration(milliseconds: index * 30),
              );
            },
          ),
        ),
        // Input area
        _buildInputArea(),
      ],
    );
  }

  Widget _buildChatHeader(Map<String, dynamic> conv, bool isOnline) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          height: 68,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppTheme.background.withAlpha(179),
            border: Border(
              bottom: BorderSide(color: AppTheme.glassBorder, width: 0.5),
            ),
          ),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 18,
                  color: AppTheme.textSecondary,
                ),
                onPressed: widget.onBack,
              ),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipOval(
                    child: CustomImageWidget(
                      imageUrl: conv['imageUrl'] as String,
                      width: 44,
                      height: 44,
                      fit: BoxFit.cover,
                      semanticLabel: conv['semanticLabel'] as String,
                    ),
                  ),
                  if (isOnline)
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: AppTheme.online,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppTheme.background,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      conv['name'] as String,
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    Text(
                      isOnline
                          ? 'Online now'
                          : 'Active ${conv['lastMessageTime']}',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: isOnline ? AppTheme.online : AppTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              // Compatibility badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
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
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.favorite_rounded,
                      size: 11,
                      color: AppTheme.primary,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      '${conv['compatibility']}%',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              IconButton(
                icon: const Icon(
                  Icons.more_vert_rounded,
                  size: 20,
                  color: AppTheme.textSecondary,
                ),
                onPressed: () => _showConversationOptions(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcebreakers() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(height: 1, width: 40, color: const Color(0x1AFFFFFF)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome_rounded,
                      size: 14,
                      color: AppTheme.primary,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'AI Icebreakers',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: AppTheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(height: 1, width: 40, color: const Color(0x1AFFFFFF)),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: _icebreakers.map((ice) {
              return GestureDetector(
                onTap: () => _sendIcebreaker(ice),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.glassOverlay,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppTheme.primary.withAlpha(77),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    ice,
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 24),
          decoration: BoxDecoration(
            color: AppTheme.background.withAlpha(179),
            border: Border(
              top: BorderSide(color: AppTheme.glassBorder, width: 0.5),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Media/attachment button
              GestureDetector(
                onTap: () {},
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppTheme.glassOverlay,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.glassBorder, width: 1),
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    size: 22,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Text input
              Expanded(
                child: Container(
                  constraints: const BoxConstraints(maxHeight: 120),
                  decoration: BoxDecoration(
                    color: AppTheme.glassOverlay,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _isTyping
                          ? AppTheme.primary.withAlpha(128)
                          : AppTheme.glassBorder,
                      width: 1,
                    ),
                  ),
                  child: TextField(
                    controller: _messageController,
                    maxLines: null,
                    onChanged: (val) {
                      setState(() => _isTyping = val.isNotEmpty);
                    },
                    onSubmitted: _sendMessage,
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      color: AppTheme.textPrimary,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Message...',
                      hintStyle: GoogleFonts.outfit(
                        fontSize: 15,
                        color: AppTheme.textMuted,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 11,
                      ),
                      suffixIcon: GestureDetector(
                        onTap: () {},
                        child: const Padding(
                          padding: EdgeInsets.only(right: 4),
                          child: Icon(
                            Icons.emoji_emotions_outlined,
                            size: 20,
                            color: AppTheme.textMuted,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Send / Voice button
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: _isTyping
                    ? GestureDetector(
                        key: const ValueKey('send'),
                        onTap: () => _sendMessage(_messageController.text),
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            gradient: AppTheme.primaryGradient,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.primary.withAlpha(89),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.send_rounded,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      )
                    : GestureDetector(
                        key: const ValueKey('voice'),
                        onTap: () {},
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppTheme.glassOverlay,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppTheme.glassBorder,
                              width: 1,
                            ),
                          ),
                          child: const Icon(
                            Icons.mic_rounded,
                            size: 20,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showConversationOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppTheme.glassBorder, width: 1),
        ),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: AppTheme.textDisabled,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            _OptionTile(
              icon: Icons.person_outline_rounded,
              label: 'View Profile',
              onTap: () => Navigator.pop(context),
            ),
            _OptionTile(
              icon: Icons.volume_off_rounded,
              label: 'Mute Notifications',
              onTap: () => Navigator.pop(context),
            ),
            _OptionTile(
              icon: Icons.block_rounded,
              label: 'Block & Report',
              color: AppTheme.error,
              onTap: () => Navigator.pop(context),
            ),
            _OptionTile(
              icon: Icons.delete_outline_rounded,
              label: 'Delete Conversation',
              color: AppTheme.error,
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  const _OptionTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppTheme.textPrimary;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              Icon(icon, size: 20, color: c),
              const SizedBox(width: 14),
              Text(
                label,
                style: GoogleFonts.outfit(
                  fontSize: 15,
                  color: c,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MessageBubble extends StatefulWidget {
  final Map<String, dynamic> message;
  final bool isMine;
  final bool isVoice;
  final bool showAvatar;
  final String avatarUrl;
  final String avatarSemanticLabel;
  final Duration animationDelay;

  const _MessageBubble({
    required this.message,
    required this.isMine,
    required this.isVoice,
    required this.showAvatar,
    required this.avatarUrl,
    required this.avatarSemanticLabel,
    required this.animationDelay,
  });

  @override
  State<_MessageBubble> createState() => _MessageBubbleState();
}

class _MessageBubbleState extends State<_MessageBubble>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnim = Tween<double>(
      begin: 0.85,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);

    Future.delayed(widget.animationDelay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnim,
      child: ScaleTransition(
        scale: _scaleAnim,
        alignment: widget.isMine ? Alignment.centerRight : Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(
            mainAxisAlignment: widget.isMine
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (!widget.isMine && widget.showAvatar) ...[
                ClipOval(
                  child: CustomImageWidget(
                    imageUrl: widget.avatarUrl,
                    width: 28,
                    height: 28,
                    fit: BoxFit.cover,
                    semanticLabel: widget.avatarSemanticLabel,
                  ),
                ),
                const SizedBox(width: 6),
              ] else if (!widget.isMine) ...[
                const SizedBox(width: 34),
              ],
              Column(
                crossAxisAlignment: widget.isMine
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.65,
                    ),
                    padding: widget.isVoice
                        ? const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          )
                        : const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                    decoration: BoxDecoration(
                      gradient: widget.isMine ? AppTheme.primaryGradient : null,
                      color: widget.isMine ? null : AppTheme.surfaceVariant,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(18),
                        topRight: const Radius.circular(18),
                        bottomLeft: widget.isMine
                            ? const Radius.circular(18)
                            : const Radius.circular(4),
                        bottomRight: widget.isMine
                            ? const Radius.circular(4)
                            : const Radius.circular(18),
                      ),
                      boxShadow: widget.isMine
                          ? [
                              BoxShadow(
                                color: AppTheme.primary.withAlpha(64),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    child: widget.isVoice
                        ? _buildVoiceNote()
                        : Text(
                            widget.message['text'] as String,
                            style: GoogleFonts.outfit(
                              fontSize: 14,
                              color: widget.isMine
                                  ? Colors.white
                                  : AppTheme.textPrimary,
                              height: 1.4,
                            ),
                          ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    widget.message['time'] as String,
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      color: AppTheme.textMuted,
                    ),
                  ),
                ],
              ),
              if (widget.isMine) const SizedBox(width: 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVoiceNote() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(51),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.play_arrow_rounded,
            size: 18,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Waveform visualization
            Row(
              children: List.generate(18, (i) {
                final heights = [
                  3.0,
                  8.0,
                  12.0,
                  6.0,
                  14.0,
                  10.0,
                  4.0,
                  16.0,
                  8.0,
                  12.0,
                  5.0,
                  10.0,
                  14.0,
                  7.0,
                  9.0,
                  4.0,
                  11.0,
                  6.0,
                ];
                return Container(
                  width: 3,
                  height: heights[i],
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(204),
                    borderRadius: BorderRadius.circular(2),
                  ),
                );
              }),
            ),
            const SizedBox(height: 3),
            Text(
              '0:12',
              style: GoogleFonts.outfit(
                fontSize: 11,
                color: Colors.white.withAlpha(179),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
