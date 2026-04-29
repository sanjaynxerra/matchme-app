
import '../../core/app_export.dart';
import '../../widgets/app_navigation.dart';
import './widgets/chat_app_bar_widget.dart';
import './widgets/chat_detail_widget.dart';
import './widgets/conversations_list_widget.dart';
import './widgets/new_matches_row_widget.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen>
    with SingleTickerProviderStateMixin {
  // TODO: Replace with Riverpod/Bloc for production
  int _navIndex = 2;
  Map<String, dynamic>? _selectedConversation;
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  late TabController _tabController;

  final List<Map<String, dynamic>> _newMatchMaps = [
    {
      'id': 'm1',
      'name': 'Sofia',
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_129249b07-1772098151028.png',
      'semanticLabel':
          'Young Latina woman with long dark hair smiling outdoors',
      'compatibility': 94,
      'isOnline': true,
      'matchedAt': '2h ago',
    },
    {
      'id': 'm2',
      'name': 'Priya',
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1066fc88e-1772384049632.png',
      'semanticLabel': 'South Asian woman with dark hair in colorful outfit',
      'compatibility': 87,
      'isOnline': false,
      'matchedAt': '5h ago',
    },
    {
      'id': 'm3',
      'name': 'Yuki',
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_13a87048b-1772827297136.png',
      'semanticLabel': 'Japanese woman with short hair in casual attire',
      'compatibility': 79,
      'isOnline': true,
      'matchedAt': '1d ago',
    },
    {
      'id': 'm4',
      'name': 'Amara',
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1da308395-1773104284439.png',
      'semanticLabel':
          'West African woman with natural hair in artistic clothing',
      'compatibility': 82,
      'isOnline': false,
      'matchedAt': '2d ago',
    },
    {
      'id': 'm5',
      'name': 'Isabela',
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_155dfb06d-1763301888493.png',
      'semanticLabel': 'Brazilian woman with wavy hair and warm smile',
      'compatibility': 91,
      'isOnline': true,
      'matchedAt': '3d ago',
    },
  ];

  final List<Map<String, dynamic>> _conversationMaps = [
    {
      'id': 'c1',
      'name': 'Sofia Reyes',
      'imageUrl':
          'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=300&q=80',
      'semanticLabel':
          'Young Latina woman with long dark hair smiling outdoors',
      'lastMessage': 'Haha yes! The coffee there is incredible 😍',
      'lastMessageTime': '2m ago',
      'unreadCount': 2,
      'isOnline': true,
      'compatibility': 94,
      'isTyping': false,
      'hasVoiceNote': false,
      'messages': [
        {
          'id': 'msg1',
          'text': 'Hey! I saw you like hiking too 🏔️',
          'isMine': false,
          'time': '10:30 AM',
          'type': 'text',
        },
        {
          'id': 'msg2',
          'text': 'Yes! I go every weekend. Have you been to Mt. Tam?',
          'isMine': true,
          'time': '10:32 AM',
          'type': 'text',
        },
        {
          'id': 'msg3',
          'text': 'Oh my god that\'s my favorite trail! 😱',
          'isMine': false,
          'time': '10:33 AM',
          'type': 'text',
        },
        {
          'id': 'msg4',
          'text':
              'We should go together sometime! There\'s a great café at the trailhead',
          'isMine': true,
          'time': '10:35 AM',
          'type': 'text',
        },
        {
          'id': 'msg5',
          'text': 'Haha yes! The coffee there is incredible 😍',
          'isMine': false,
          'time': '10:36 AM',
          'type': 'text',
        },
      ],
    },
    {
      'id': 'c2',
      'name': 'Priya Sharma',
      'imageUrl':
          'https://images.pexels.com/photos/3586798/pexels-photo-3586798.jpeg?w=300',
      'semanticLabel':
          'South Asian woman with dark hair in colorful outfit smiling confidently',
      'lastMessage': '🎤 Voice message · 0:12',
      'lastMessageTime': '1h ago',
      'unreadCount': 0,
      'isOnline': false,
      'compatibility': 87,
      'isTyping': false,
      'hasVoiceNote': true,
      'messages': [
        {
          'id': 'msg1',
          'text': 'I love that you\'re into salsa too!',
          'isMine': true,
          'time': '9:00 AM',
          'type': 'text',
        },
        {
          'id': 'msg2',
          'text': 'We should hit a salsa night sometime 💃',
          'isMine': false,
          'time': '9:05 AM',
          'type': 'text',
        },
        {
          'id': 'msg3',
          'text': '🎤 Voice message · 0:12',
          'isMine': false,
          'time': '9:08 AM',
          'type': 'voice',
        },
      ],
    },
    {
      'id': 'c3',
      'name': 'Amara Diallo',
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_11117c36e-1772711935309.png',
      'semanticLabel':
          'West African woman with natural hair wearing artistic clothing in urban setting',
      'lastMessage': 'Are you free this Saturday? 🎨',
      'lastMessageTime': '3h ago',
      'unreadCount': 1,
      'isOnline': true,
      'compatibility': 82,
      'isTyping': true,
      'hasVoiceNote': false,
      'messages': [
        {
          'id': 'msg1',
          'text': 'Your gallery photos are stunning!',
          'isMine': true,
          'time': '8:00 AM',
          'type': 'text',
        },
        {
          'id': 'msg2',
          'text': 'Thank you! I curated that exhibition myself 🙏',
          'isMine': false,
          'time': '8:10 AM',
          'type': 'text',
        },
        {
          'id': 'msg3',
          'text': 'Are you free this Saturday? 🎨',
          'isMine': false,
          'time': '8:45 AM',
          'type': 'text',
        },
      ],
    },
    {
      'id': 'c4',
      'name': 'Yuki Tanaka',
      'imageUrl':
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300&q=80',
      'semanticLabel':
          'Japanese woman with short hair in casual attire near a waterfront',
      'lastMessage': 'The ocean is calling us both 🌊',
      'lastMessageTime': 'Yesterday',
      'unreadCount': 0,
      'isOnline': true,
      'compatibility': 79,
      'isTyping': false,
      'hasVoiceNote': false,
      'messages': [
        {
          'id': 'msg1',
          'text': 'Fellow ocean lover! What\'s your favorite dive spot?',
          'isMine': true,
          'time': 'Yesterday',
          'type': 'text',
        },
        {
          'id': 'msg2',
          'text': 'The ocean is calling us both 🌊',
          'isMine': false,
          'time': 'Yesterday',
          'type': 'text',
        },
      ],
    },
    {
      'id': 'c5',
      'name': 'Isabela Costa',
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_18ad3186b-1773081267842.png',
      'semanticLabel':
          'Brazilian woman with wavy hair and warm smile in outdoor cafe setting',
      'lastMessage': 'You: That espresso place sounds perfect!',
      'lastMessageTime': '2d ago',
      'unreadCount': 0,
      'isOnline': false,
      'compatibility': 91,
      'isTyping': false,
      'hasVoiceNote': false,
      'messages': [
        {
          'id': 'msg1',
          'text': 'I know the best espresso spots in the city',
          'isMine': false,
          'time': '2d ago',
          'type': 'text',
        },
        {
          'id': 'msg2',
          'text': 'That espresso place sounds perfect!',
          'isMine': true,
          'time': '2d ago',
          'type': 'text',
        },
      ],
    },
  ];

  List<Map<String, dynamic>> _newMatches = [];
  List<Map<String, dynamic>> _conversations = [];

  @override
  void initState() {
    super.initState();
    // TODO: Replace with Riverpod/Bloc for production
    _newMatches = List.from(_newMatchMaps);
    _conversations = List.from(_conversationMaps);
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredConversations {
    if (_searchQuery.isEmpty) return _conversations;
    return _conversations
        .where(
          (c) => (c['name'] as String).toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ),
        )
        .toList();
  }

  void _onNavTap(int index) {
    // TODO: Replace with Riverpod/Bloc for production
    setState(() => _navIndex = index);
    if (index == 0) {
      Navigator.pushNamed(context, AppRoutes.discoveryScreen);
    }
  }

  void _openConversation(Map<String, dynamic> conversation) {
    final isTablet = MediaQuery.of(context).size.width >= 600;
    if (isTablet) {
      setState(() => _selectedConversation = conversation);
    } else {
      Navigator.push(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 280),
          pageBuilder: (_, __, ___) =>
              ChatDetailFullScreen(conversation: conversation),
          transitionsBuilder: (_, animation, __, child) {
            return SlideTransition(
              position:
                  Tween<Offset>(
                    begin: const Offset(1.0, 0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
              child: child,
            );
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      backgroundColor: AppTheme.background,
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: isTablet ? _buildTabletLayout() : _buildPhoneLayout(),
      ),
      bottomNavigationBar: AppNavigation(
        currentIndex: _navIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildPhoneLayout() {
    return Column(
      children: [
        ChatAppBarWidget(
          isSearching: _isSearching,
          searchController: _searchController,
          onSearchToggle: () {
            setState(() {
              _isSearching = !_isSearching;
              if (!_isSearching) {
                _searchQuery = '';
                _searchController.clear();
              }
            });
          },
          onSearchChanged: (val) => setState(() => _searchQuery = val),
          matchCount: _conversations
              .where((c) => (c['unreadCount'] as int) > 0)
              .length,
        ),
        // New matches row
        NewMatchesRowWidget(
          matches: _newMatches,
          onMatchTap: (match) => _openConversation(
            _conversations.firstWhere(
              (c) => c['name'].toString().contains(match['name']),
              orElse: () => _conversations.first,
            ),
          ),
        ),
        const SizedBox(height: 4),
        // Divider with label
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            children: [
              Text(
                'Messages',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              const Spacer(),
              Text(
                '${_conversations.where((c) => (c['unreadCount'] as int) > 0).length} unread',
                style: TextStyle(
                  fontSize: 13,
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: _conversations.isEmpty
              ? _buildEmptyChats()
              : ConversationsListWidget(
                  conversations: _filteredConversations,
                  onConversationTap: _openConversation,
                ),
        ),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return Row(
      children: [
        // Left panel: matches + conversations list (38%)
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.38,
          child: Column(
            children: [
              ChatAppBarWidget(
                isSearching: _isSearching,
                searchController: _searchController,
                onSearchToggle: () {
                  setState(() {
                    _isSearching = !_isSearching;
                    if (!_isSearching) {
                      _searchQuery = '';
                      _searchController.clear();
                    }
                  });
                },
                onSearchChanged: (val) => setState(() => _searchQuery = val),
                matchCount: _conversations
                    .where((c) => (c['unreadCount'] as int) > 0)
                    .length,
              ),
              NewMatchesRowWidget(
                matches: _newMatches,
                onMatchTap: (match) {
                  final conv = _conversations.firstWhere(
                    (c) => c['name'].toString().contains(match['name']),
                    orElse: () => _conversations.first,
                  );
                  setState(() => _selectedConversation = conv);
                },
              ),
              Expanded(
                child: ConversationsListWidget(
                  conversations: _filteredConversations,
                  selectedId: _selectedConversation?['id'] as String?,
                  onConversationTap: (conv) =>
                      setState(() => _selectedConversation = conv),
                ),
              ),
            ],
          ),
        ),
        // Vertical divider
        Container(width: 1, color: AppTheme.glassBorder),
        // Right panel: chat detail (62%)
        Expanded(
          child: _selectedConversation != null
              ? ChatDetailWidget(
                  conversation: _selectedConversation!,
                  onBack: () => setState(() => _selectedConversation = null),
                )
              : _buildNoChatSelected(),
        ),
      ],
    );
  }

  Widget _buildEmptyChats() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: const Color(0x14E8357A),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.chat_bubble_outline_rounded,
                size: 40,
                color: AppTheme.primary,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'No conversations yet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Start swiping to find your matches and send your first message',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.textMuted,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.discoveryScreen),
              icon: const Icon(Icons.explore_rounded, size: 18),
              label: const Text('Start Discovering'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoChatSelected() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0x14E8357A),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.chat_bubble_outline_rounded,
              size: 36,
              color: AppTheme.primary,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Select a conversation',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Choose a match to start chatting',
            style: TextStyle(fontSize: 14, color: AppTheme.textMuted),
          ),
        ],
      ),
    );
  }
}

// Full-screen chat detail for phone navigation
class ChatDetailFullScreen extends StatelessWidget {
  final Map<String, dynamic> conversation;

  const ChatDetailFullScreen({super.key, required this.conversation});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: ChatDetailWidget(
          conversation: conversation,
          onBack: () => Navigator.pop(context),
        ),
      ),
    );
  }
}
