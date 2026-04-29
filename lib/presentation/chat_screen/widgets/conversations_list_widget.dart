import 'package:google_fonts/google_fonts.dart';

import '../../../core/app_export.dart';

class ConversationsListWidget extends StatefulWidget {
  final List<Map<String, dynamic>> conversations;
  final void Function(Map<String, dynamic>) onConversationTap;
  final String? selectedId;

  const ConversationsListWidget({
    super.key,
    required this.conversations,
    required this.onConversationTap,
    this.selectedId,
  });

  @override
  State<ConversationsListWidget> createState() =>
      _ConversationsListWidgetState();
}

class _ConversationsListWidgetState extends State<ConversationsListWidget> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 100),
      itemCount: widget.conversations.length,
      itemBuilder: (context, index) {
        final conv = widget.conversations[index];
        final isSelected = widget.selectedId == conv['id'];
        return _ConversationItem(
          conversation: conv,
          isSelected: isSelected,
          onTap: () => widget.onConversationTap(conv),
          animationDelay: Duration(milliseconds: index * 50),
        );
      },
    );
  }
}

class _ConversationItem extends StatefulWidget {
  final Map<String, dynamic> conversation;
  final bool isSelected;
  final VoidCallback onTap;
  final Duration animationDelay;

  const _ConversationItem({
    required this.conversation,
    required this.isSelected,
    required this.onTap,
    required this.animationDelay,
  });

  @override
  State<_ConversationItem> createState() => _ConversationItemState();
}

class _ConversationItemState extends State<_ConversationItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _entranceController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _fadeAnim = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOut,
    );
    _slideAnim = Tween<Offset>(begin: const Offset(0.05, 0), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _entranceController,
            curve: Curves.easeOutCubic,
          ),
        );

    Future.delayed(widget.animationDelay, () {
      if (mounted) _entranceController.forward();
    });
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final conv = widget.conversation;
    final unreadCount = conv['unreadCount'] as int;
    final isOnline = conv['isOnline'] as bool;
    final isTyping = conv['isTyping'] as bool;
    final hasVoiceNote = conv['hasVoiceNote'] as bool;
    final hasUnread = unreadCount > 0;

    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: Dismissible(
          key: Key(conv['id'] as String),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 24),
            color: AppTheme.error.withAlpha(38),
            child: const Icon(
              Icons.delete_outline_rounded,
              color: AppTheme.error,
              size: 24,
            ),
          ),
          confirmDismiss: (_) async {
            return await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                backgroundColor: AppTheme.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                title: Text(
                  'Delete Conversation',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                content: Text(
                  'Remove your conversation with ${conv['name']}?',
                  style: GoogleFonts.outfit(color: AppTheme.textSecondary),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx, false),
                    child: Text(
                      'Cancel',
                      style: TextStyle(color: AppTheme.textMuted),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(ctx, true),
                    child: const Text(
                      'Delete',
                      style: TextStyle(color: AppTheme.error),
                    ),
                  ),
                ],
              ),
            );
          },
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onTap,
              splashColor: AppTheme.primary.withAlpha(13),
              highlightColor: AppTheme.primary.withAlpha(8),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: widget.isSelected
                      ? AppTheme.primary.withAlpha(20)
                      : Colors.transparent,
                  border: widget.isSelected
                      ? Border(
                          left: BorderSide(color: AppTheme.primary, width: 3),
                        )
                      : null,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    // Avatar
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: hasUnread
                                ? Border.all(color: AppTheme.primary, width: 2)
                                : Border.all(
                                    color: AppTheme.glassBorder,
                                    width: 1,
                                  ),
                          ),
                          child: ClipOval(
                            child: CustomImageWidget(
                              imageUrl: conv['imageUrl'] as String,
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                              semanticLabel: conv['semanticLabel'] as String,
                            ),
                          ),
                        ),
                        if (isOnline)
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 14,
                              height: 14,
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
                    const SizedBox(width: 14),
                    // Content
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  conv['name'] as String,
                                  style: GoogleFonts.outfit(
                                    fontSize: 15,
                                    fontWeight: hasUnread
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: AppTheme.textPrimary,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                conv['lastMessageTime'] as String,
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  color: hasUnread
                                      ? AppTheme.primary
                                      : AppTheme.textMuted,
                                  fontWeight: hasUnread
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Expanded(
                                child: isTyping
                                    ? _TypingIndicator()
                                    : Row(
                                        children: [
                                          if (hasVoiceNote)
                                            const Padding(
                                              padding: EdgeInsets.only(
                                                right: 4,
                                              ),
                                              child: Icon(
                                                Icons.mic_rounded,
                                                size: 14,
                                                color: AppTheme.primary,
                                              ),
                                            ),
                                          Expanded(
                                            child: Text(
                                              conv['lastMessage'] as String,
                                              style: GoogleFonts.outfit(
                                                fontSize: 13,
                                                color: hasUnread
                                                    ? AppTheme.textSecondary
                                                    : AppTheme.textMuted,
                                                fontWeight: hasUnread
                                                    ? FontWeight.w500
                                                    : FontWeight.w400,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                            ),
                                          ),
                                        ],
                                      ),
                              ),
                              if (unreadCount > 0)
                                Container(
                                  margin: const EdgeInsets.only(left: 8),
                                  width: 22,
                                  height: 22,
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        AppTheme.gradientStart,
                                        AppTheme.gradientEnd,
                                      ],
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      '$unreadCount',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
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

class _TypingIndicator extends StatefulWidget {
  @override
  State<_TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'typing',
          style: TextStyle(
            fontSize: 13,
            color: AppTheme.primary,
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(width: 4),
        ...List.generate(3, (i) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (_, __) {
              final delay = i * 0.3;
              final val = ((_controller.value - delay) % 1.0).clamp(0.0, 1.0);
              final opacity = val < 0.5 ? val * 2 : (1 - val) * 2;
              return Padding(
                padding: const EdgeInsets.only(right: 2),
                child: Opacity(
                  opacity: opacity.clamp(0.2, 1.0),
                  child: const CircleAvatar(
                    radius: 3,
                    backgroundColor: AppTheme.primary,
                  ),
                ),
              );
            },
          );
        }),
      ],
    );
  }
}
